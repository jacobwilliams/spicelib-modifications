module spice_programmatic_interface
    !! Module for managing user-defined programmatic ephemeris and frames.
    !!
    !! This is an extension to the SPICE toolkit that allows users to
    !! register custom ephemeris functions for celestial bodies and
    !! custom frame definitions. Users can assign their own functions to
    !! compute state vectors and frame transformations programmatically.

use iso_fortran_env, only: wp => real64
use spicelib_module

implicit none (type, external)

private

integer, parameter :: initcap = 10 !! initial capacity for registry
integer, parameter :: growfac = 2 !! growth factor when resizing (2.0, doubles capacity).

type :: spkbody
   !! derived type for body registration data
   integer  :: body   = 0  !! SPICE body ID code
   integer  :: center = 0  !! SPICE center of motion ID code
   integer  :: ref    = 0  !! SPICE reference frame ID code
   real(wp) :: begin  = 0.0_wp !! coverage begin time (tdb seconds past j2000)
   real(wp) :: end    = 0.0_wp !! coverage end time (tdb seconds past j2000)
end type spkbody

type :: spkbody_registry_t
   !! Registry for managing programmatic ephemeris bodies
   type(spkbody),dimension(:),allocatable :: registry !! dynamic array of registered bodies
   integer :: nreg = 0 !! size of the registry
   integer :: capacity = 0 !! current capacity of the registry
   logical :: first = .true. !! first-time initialization flag
   procedure(user_f),pointer,nopass :: user_function => null()  !! user-defined ephemeris function
end type spkbody_registry_t

type :: dynamic_frame_registry_t
   !! Registry for managing programmatic DYNAMIC frames (time-dependent via callback)
   integer, dimension(:), allocatable :: frame_ids  !! array of registered frame IDs
   integer :: nreg = 0 !! number of registered frames
   integer :: capacity = 0 !! current capacity of the array
   logical :: first = .true. !! first-time initialization flag
   procedure(user_frame_f),pointer,nopass :: user_function => null() !! user-defined frame callback
end type dynamic_frame_registry_t

!--------------------------------------------------
type(spkbody_registry_t) :: spkbody_registry  !! global variable for the registry of bodies
type(dynamic_frame_registry_t) :: dynamic_frame_registry  !! global variable for DYNAMIC frame registry
!--------------------------------------------------

abstract interface
    subroutine user_f(body, et, state, found)
        !! User-defined ephemeris function interface.
        import
        implicit none
        integer, intent(in) :: body !! ID of the celestial body
        real(wp), intent(in) :: et !! Ephemeris time (seconds past J2000)
        real(wp), intent(out) :: state(6) !! State vector [x, y, z, vx, vy, vz] in km and km/s
        logical, intent(out) :: found !! True if state is found, false otherwise
    end subroutine user_f

    subroutine user_frame_f(frcode, et, xform, relative, found)
        !! User-defined dynamic frame function interface (time-dependent).
        !!
        !! Callback to compute state transformation matrix for
        !! transforming from the relative frame to the requested frame.
        import
        implicit none
        integer, intent(in) :: frcode !! Frame ID code
        real(wp), intent(in) :: et !! Ephemeris time (seconds past J2000)
        real(wp), intent(out) :: xform(6,6) !! State transformation matrix from relative frame to this frame
        integer, intent(out) :: relative !! Relative frame ID code (base frame)
        logical, intent(out) :: found !! True if frame is found, false otherwise
    end subroutine user_frame_f
end interface

! Ephemeris API
public :: assign_spkusr
public :: clear_spkusr
public :: register_body
public :: unregister_body
public :: clear_all_registrations

! Frame API
public :: assign_fkusr
public :: clear_fkusr
public :: register_frame
public :: unregister_frame
public :: clear_all_frame_registrations

! Internal routines called by SPICE
public :: spke100, spkr100, zzspkfc  ! ephemeris
public :: dynamic_frame  ! dynamic (time-dependent) frames

contains

subroutine assign_spkusr(proc)
    !! Assigns the user-defined ephemeris function to the global pointer.
    !!
    !! This subroutine must be called to register your callback function
    !! before programmatic ephemeris can be used.
    procedure(user_f) :: proc
    spkbody_registry%user_function => proc
end subroutine assign_spkusr

subroutine clear_spkusr()
    !! Clears the user-defined ephemeris function, disabling programmatic ephemeris.
    spkbody_registry%user_function => null()
end subroutine clear_spkusr

subroutine register_body(body, center, ref, begin, end)
   !! Register a body for programmatic ephemeris generation via
   !! user callback, bypassing the need for SPK kernel files.
   !!
   !! This routine allows you to register bodies for programmatic
   !! ephemeris generation. Once registered, any SPK query for the
   !! body will invoke your callback routine (assigned via assign_spkusr)
   !! instead of reading from an SPK file.
   !!
   !! You must call assign_spkusr() to register your callback function
   !! that computes the ephemeris state for registered bodies.
   !!
   !! Programmatic bodies take priority over file-based ephemeris,
   !! so you can use this to override loaded SPK data.

   integer          , intent(in) :: body   !! naif body id code
   integer          , intent(in) :: center !! naif code for center of motion
   character(len=*) , intent(in) :: ref    !! reference frame name (e.g., 'j2000')
   real(wp)         , intent(in) :: begin  !! coverage begin time (tdb seconds past j2000)
   real(wp)         , intent(in) :: end    !! coverage end time (tdb seconds past j2000)

   integer :: refid !! reference frame id
   logical :: found !! .true. if registration successful
   integer :: i, j
   type(spkbody), allocatable  :: temp(:)
   integer                     :: newcap
   integer                     :: allocstat

   ! get frame id from name
   call namfrm ( ref, refid )
   if ( refid ==  0 ) then
      call setmsg ( 'Reference frame ''#'' is not recognized.' )
      call errch  ( '#', ref                                   )
      call sigerr ( 'SPICE(UNKNOWNFRAME)'                      )
      return
   end if

   ! initialize on first call - allocate initial capacity
   if ( spkbody_registry%first ) then
      spkbody_registry%nreg     = 0
      spkbody_registry%capacity = initcap
      allocate ( spkbody_registry%registry(spkbody_registry%capacity), stat=allocstat )
      if ( allocstat /= 0 ) then
         spkbody_registry%capacity = 0
      end if
      spkbody_registry%first = .false.
   end if

   ! Register the body
   i = get_body_index_in_registry(body)
   if ( i > 0 ) then
      ! update existing registration
      spkbody_registry%registry(i)%center = center
      spkbody_registry%registry(i)%ref    = refid
      spkbody_registry%registry(i)%begin  = begin
      spkbody_registry%registry(i)%end    = end
      found = .true.
   else
      ! need to add new registration - check if resize needed
      if ( spkbody_registry%nreg >= spkbody_registry%capacity ) then
         ! grow the registry
         newcap = max( spkbody_registry%capacity * growfac, initcap )
         allocate ( temp(newcap), stat=allocstat )

         if ( allocstat /= 0 ) then
            ! allocation failed
            found = .false.
            return
         end if

         ! Copy existing data
         do j = 1, spkbody_registry%nreg
            temp(j) = spkbody_registry%registry(j)
         end do

         ! replace old registry
         deallocate ( spkbody_registry%registry )
         allocate ( spkbody_registry%registry(newcap) )
         do j = 1, spkbody_registry%nreg
            spkbody_registry%registry(j) = temp(j)
         end do
         deallocate ( temp )
         spkbody_registry%capacity = newcap

      end if

      ! add new registration
      spkbody_registry%nreg = spkbody_registry%nreg + 1
      spkbody_registry%registry(spkbody_registry%nreg)%body   = body
      spkbody_registry%registry(spkbody_registry%nreg)%center = center
      spkbody_registry%registry(spkbody_registry%nreg)%ref    = refid
      spkbody_registry%registry(spkbody_registry%nreg)%begin  = begin
      spkbody_registry%registry(spkbody_registry%nreg)%end    = end
      found = .true.

   end if

   if ( .not. found ) then
      call setmsg ( 'Unable to register body #.')
      call errint ( '#', body                   )
      call sigerr ( 'SPICE(REGISTRATIONFAILED)' )
      return
   end if

end subroutine register_body

subroutine unregister_body ( body )
   !!  Unregister a body from programmatic ephemeris generation.
   !!
   !!  This routine removes a body from the programmatic ephemeris
   !!  registration table. After calling this, SPK queries will
   !!  search kernel files normally.

   integer, intent(in) :: body !! NAIF body ID code to unregister

   logical :: found
   integer :: i, j

   ! find and remove body
   i = get_body_index_in_registry(body)

   if ( i > 0 ) then
      ! shift entries down
      do j = i, spkbody_registry%nreg - 1
         spkbody_registry%registry(j) = spkbody_registry%registry(j+1)
      end do
      spkbody_registry%nreg = spkbody_registry%nreg - 1
      found = .true.
   else
      found = .false.
   end if

end subroutine unregister_body

function is_body_registered(body) result (found)
   !!  Check if a body is registered for programmatic ephemeris generation.
   !!
   !!  This routine checks if a body is currently registered for
   !!  programmatic ephemeris generation via user callback.

   integer, intent(in) :: body !! NAIF body ID code to check
   logical :: found

   found = get_body_index_in_registry(body) > 0

end function is_body_registered

function get_body_index_in_registry(body) result(i)
   !!  Get the index of a registered body in the registry.
   !!
   !!  This routine returns the index of a body in the
   !!  programmatic ephemeris registry. If the body is not
   !!  registered, it returns 0.

   integer, intent(in) :: body !! NAIF body ID code to look up
   integer :: i !! index in registry, or 0 if not found

   integer :: j

   i = 0
   do j = 1, spkbody_registry%nreg
      if ( spkbody_registry%registry(j)%body == body ) then
         i = j
         exit
      end if
   end do

end function get_body_index_in_registry

subroutine clear_all_registrations()
   !! Clears all registered bodies from the programmatic ephemeris registry.
   if (allocated(spkbody_registry%registry)) deallocate(spkbody_registry%registry)
   spkbody_registry%nreg     = 0
   spkbody_registry%capacity = 0
   spkbody_registry%first    = .true.
end subroutine clear_all_registrations

subroutine spke100 ( et, record, state )
   !! Evaluate a type 100 SPK record (programmatic ephemeris).
   !!
   !! Type 100 records are already in final state form from the
   !! user callback, so this routine just copies the data.
   real(wp),intent(in) :: et !! ephemeris time (not used for type 100).
   real(wp),intent(in) :: record ( * ) !! state record from spkr100.
   real(wp),intent(out) :: state  ( 6 ) !! state vector (position, velocity).
   state = record(1:6) ! just copy the record to output (it's already in state form)
end subroutine spke100

subroutine spkr100 ( handle, descr, et, record )

   !!  Read a type 100 SPK record (programmatic/callback ephemeris).
   !!
   !!  Type 100 segments retrieve data from user-provided callbacks
   !!  rather than from file data. This allows programmatic ephemeris
   !!  generation.

   integer,intent(in)   ::  handle      !! file handle (ignored for type 100).
   real(wp),intent(in)  ::  descr( 5 )  !! segment descriptor containing body id.
   real(wp),intent(in)  ::  et          !! ephemeris time at which state is requested.
   real(wp)             ::  record( * ) !! state record (6 elements: position, velocity) returned by user callback.

   real(wp) ::  dc ( 2 )
   integer  ::  ic ( 6 )
   integer  ::  body
   logical  ::  found

   if ( return() ) return ! standard spice error handling

   call chkin ( 'SPKR100' )

   ! Extract body ID from descriptor
   call dafus ( descr, 2, 6, dc, ic )
   body = ic(1)

   ! Call user-provided callback
   if (associated(spkbody_registry%user_function)) then
      call spkbody_registry%user_function ( body, et, record(1:6), found )
   else
      found = .false.
   end if

   if ( .not. found ) then
      call setmsg ( 'User callback function did not provide '  // &
                     'ephemeris data for body # at time #. ' // &
                     'Ensure your callback is properly implemented.' )
      call errint ( '#', body                                     )
      call errdp  ( '#', et                                       )
      call sigerr ( 'SPICE(NOEPHEMERISDATA)'                      )
      call chkout ( 'SPKR100'                                     )
      return
   end if

   call chkout ( 'SPKR100' )

end subroutine spkr100

subroutine zzspkfc ( body, et, handle, descr, ident, found )

   !!  Check if body is registered for programmatic ephemeris and
   !!  create a virtual segment descriptor if found.
   !!
   !!  This routine checks if a body is registered for programmatic
   !!  ephemeris. If so, it creates a "virtual" segment descriptor
   !!  that SPKPVN can use to dispatch to type 100 handlers.

   integer, intent(in)           :: body         !! naif body id
   real(wp), intent(in)          :: et           !! ephemeris time in seconds past j2000 tdb
   integer, intent(out)          :: handle       !! virtual handle (always -100 for type 100)
   real(wp), intent(out)         :: descr  ( 5 ) !! virtual segment descriptor
   character(len=*), intent(out) :: ident        !! segment identifier string
   logical, intent(out)          :: found        !! .true. if body is registered and et is
                                                 !! within coverage, .false. otherwise.

   integer :: i
   integer :: center
   integer :: ref
   real(wp) :: et_begin
   real(wp) :: et_end
   real(wp) :: dc ( 2 )
   integer :: ic ( 6 )

   ! get metadata for body
   i = get_body_index_in_registry(body)
   if ( i > 0 ) then
      center    = spkbody_registry%registry(i)%center
      ref       = spkbody_registry%registry(i)%ref
      et_begin  = spkbody_registry%registry(i)%begin
      et_end    = spkbody_registry%registry(i)%end
      found     = .true.
   else
      found  = .false.
   end if
   if ( .not. found ) return

   ! Check if ET is within coverage
   if ( et < et_begin .or. et > et_end ) then
      found = .false.
      return
   end if

   ! Create virtual descriptor
   ! real(wp) portion: coverage interval
   dc(1) = et_begin
   dc(2) = et_end

   ! Integer portion: body, center, frame, type, etc.
   ic(1) = body
   ic(2) = center
   ic(3) = ref
   ic(4) = 100
   ic(5) = 0
   ic(6) = 0

   ! Pack descriptor
   call dafps ( 2, 6, dc, ic, descr )

   handle = -100  ! Set virtual handle to -100 (indicates programmatic type 100)
   ident = 'PROGRAMMATIC_EPHEMERIS'  ! Set identifier
   found = .true.

end subroutine zzspkfc

!===============================================================================
! FRAME REGISTRATION API
!===============================================================================

subroutine assign_fkusr(proc)
    !! Assigns the user-defined dynamic frame callback function.
    !!
    !! This subroutine must be called to register your callback function
    !! before programmatic time-dependent frames can be used.
    procedure(user_frame_f) :: proc
    dynamic_frame_registry%user_function => proc
end subroutine assign_fkusr

subroutine clear_fkusr()
    !! Clears the user-defined dynamic frame function, disabling programmatic frames.
    dynamic_frame_registry%user_function => null()
end subroutine clear_fkusr

subroutine register_frame(frcode)
   !! Register a dynamic (time-dependent) frame for programmatic definition.
   !!
   !! This routine allows you to register dynamic frames for programmatic
   !! computation via user callback, bypassing the need for frame kernel files.
   !! Once registered, any frame transformation query for this frame will
   !! invoke your callback routine (assigned via assign_fkusr) to compute
   !! the rotation matrix and its time derivative at the requested time.
   !!
   !! Programmatic frames take priority over file-based frame definitions.
   !! Note: A minimal frame kernel is still required to define CLASS=5 metadata.

   integer , intent(in) :: frcode      !! frame id code

   integer :: i
   integer, allocatable :: temp(:)
   integer :: newcap

   ! Initialize on first use
   if (dynamic_frame_registry%first) then
      allocate(dynamic_frame_registry%frame_ids(initcap))
      dynamic_frame_registry%capacity = initcap
      dynamic_frame_registry%nreg = 0
      dynamic_frame_registry%first = .false.
   end if

   ! Check if frame is already registered
   do i = 1, dynamic_frame_registry%nreg
      if (dynamic_frame_registry%frame_ids(i) == frcode) then
         ! Already registered, nothing to do
         return
      end if
   end do

   ! Need to add new entry - grow array if necessary
   if (dynamic_frame_registry%nreg >= dynamic_frame_registry%capacity) then
      newcap = dynamic_frame_registry%capacity * growfac
      allocate(temp(newcap))
      temp(1:dynamic_frame_registry%nreg) = dynamic_frame_registry%frame_ids(1:dynamic_frame_registry%nreg)
      call move_alloc(temp, dynamic_frame_registry%frame_ids)
      dynamic_frame_registry%capacity = newcap
   end if

   ! Add the frame to the registry
   dynamic_frame_registry%nreg = dynamic_frame_registry%nreg + 1
   dynamic_frame_registry%frame_ids(dynamic_frame_registry%nreg) = frcode

end subroutine register_frame

subroutine unregister_frame ( frcode )

   !!  Unregister a frame from programmatic frame definition.
   !!
   !!  This routine removes a frame from the programmatic frame
   !!  registration table. After calling this, frame queries will
   !!  search kernel files normally.

   integer, intent(in) :: frcode !! frame id code to unregister

   integer :: i, j

   if (.not. allocated(dynamic_frame_registry%frame_ids)) return

   do i = 1, dynamic_frame_registry%nreg
      if (dynamic_frame_registry%frame_ids(i) == frcode) then
         ! Shift remaining entries down
         do j = i, dynamic_frame_registry%nreg - 1
            dynamic_frame_registry%frame_ids(j) = dynamic_frame_registry%frame_ids(j+1)
         end do
         dynamic_frame_registry%nreg = dynamic_frame_registry%nreg - 1
         return
      end if
   end do

end subroutine unregister_frame

subroutine clear_all_frame_registrations()
   !! Clear all registered dynamic frames.
   if (allocated(dynamic_frame_registry%frame_ids)) then
      deallocate(dynamic_frame_registry%frame_ids)
   end if
   dynamic_frame_registry%nreg = 0
   dynamic_frame_registry%capacity = 0
   dynamic_frame_registry%first = .true.
end subroutine clear_all_frame_registrations

subroutine dynamic_frame(frcode, et, xform, relative, found)

   !! Called by ZZDYNFRM to compute time-dependent frame transformations.
   !!
   !! First checks if the frame is registered. If so, calls the user callback
   !! function (assigned via assign_fkusr) to compute the state transformation
   !! matrix at the specified ephemeris time.

   integer, intent(in)   :: frcode     !! frame id code
   real(wp), intent(in)  :: et         !! ephemeris time (seconds past J2000)
   real(wp), intent(out) :: xform(6,6) !! state transformation matrix at time et
   integer, intent(out)  :: relative   !! relative frame id
   logical, intent(out)  :: found      !! .true. if frame is registered

   integer :: i
   logical :: is_registered

   found = .false.
   is_registered = .false.

   ! Check if frame is in registry
   if (allocated(dynamic_frame_registry%frame_ids)) then
      do i = 1, dynamic_frame_registry%nreg
         if (dynamic_frame_registry%frame_ids(i) == frcode) then
            is_registered = .true.
            exit
         end if
      end do
   end if

   ! If not registered, return immediately
   if (.not. is_registered) return

   ! Call user function if registered (time-dependent frames)
   if (associated(dynamic_frame_registry%user_function)) then
      call dynamic_frame_registry%user_function(frcode, et, xform, relative, found)
      if (found) return
   end if

end subroutine dynamic_frame

end module spice_programmatic_interface
