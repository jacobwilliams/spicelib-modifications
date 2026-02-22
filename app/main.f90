program main
  !! Runs tests for the spice_test module.
  use spice_programmatic_interface
  use spicelib_module
  use iso_fortran_env, only: wp =>real64

  implicit none

  real(wp),dimension(6) :: state
  real(wp),dimension(6,6) :: xform
  real(wp) :: lt
  integer :: frame_out

  ! load kernels:
  call furnsh('kernels/pck00011.tpc')
  call furnsh('kernels/de405.bsp')
  call furnsh('kernels/gm_de440.tpc')
  call furnsh('kernels/naif0012.tls')
  call furnsh('kernels/dynamic_frames.tf')
  if (failed()) error stop 'Error loading SPICE kernels.'

  write(*,*) 'Kernels loaded successfully'

  ! Check if frame is recognized
  call NAMFRM('DYNAMIC_TEST', frame_out)
  write(*,*) 'Frame ID lookup for DYNAMIC_TEST:', frame_out

  write(*,*) '================================================'
  write(*,*) 'Testing Programmatic Ephemeris'
  write(*,*) '================================================'

  ! set up the custom ephemeris function
  call assign_spkusr(custom_ephemeris)
  call register_body(99999, 399, 'J2000', -1.0e20_wp, 1.0e20_wp)
  if (failed()) error stop 'Error calling register_body.'

  ! test getting state vectors for the custom body
  call SPKGEO(99999, 0.0_wp, 'J2000', 399, state, lt)
  write(*,*) 'State of body 99999 relative to Earth in J2000:', state

  call SPKGEO(99999, 0.0_wp, 'GALACTIC', 399, state, lt)
  write(*,*) 'State of body 99999 relative to Earth in GALACTIC:', state

  write(*,*)
  write(*,*) '================================================'
  write(*,*) 'Testing Time-Dependent Frame (Dynamic Frame)'
  write(*,*) '================================================'

  ! Register the dynamic frame and set up callback
  call register_frame(2999999)
  if (failed()) error stop 'Error calling register_frame.'

  call assign_fkusr(custom_frame)

  ! Test the time-dependent frame by getting state transformation matrices
  ! at different times to show the rotation changes
  write(*,*) 'Dynamic frame 2999999 registered'
  write(*,*) 'Time-dependent frame callback has been assigned'
  write(*,*) 'Testing dynamic frame 2999999 (rotates 1 deg/day about Z)'
  write(*,*)

  ! Get state transformation at t=0 (J2000)
  call SXFORM('J2000', 'DYNAMIC_TEST', 0.0_wp, xform)
  if (failed()) then
    write(*,*) 'ERROR: Failed to get transformation for dynamic frame at t=0'
  else
    write(*,*) 'State transformation J2000 -> Frame 2999999 at ET=0:'
    write(*,*) 'Position rotation (3x3 upper-left):'
    write(*,'(3F12.6)') xform(1,1:3)
    write(*,'(3F12.6)') xform(2,1:3)
    write(*,'(3F12.6)') xform(3,1:3)
  end if

  write(*,*)

  ! Get state transformation at t=86400 sec (1 day later, should rotate 1 degree)
  call SXFORM('J2000', 'DYNAMIC_TEST', 86400.0_wp, xform)
  if (failed()) then
    write(*,*) 'ERROR: Failed to get transformation for dynamic frame at t=86400'
  else
    write(*,*) 'State transformation J2000 -> Frame 2999999 at ET=86400 sec (1 day):'
    write(*,*) 'Position rotation (3x3 upper-left):'
    write(*,'(3F12.6)') xform(1,1:3)
    write(*,'(3F12.6)') xform(2,1:3)
    write(*,'(3F12.6)') xform(3,1:3)
    write(*,*)
    write(*,*) 'Delta rotation from t=0:'
    write(*,'(A,F12.6,A)') ' Expected: 1 degree =', 1.0_wp * pi()/180.0_wp, ' radians'
  end if

  write(*,*)

contains

  subroutine custom_frame(frcode, et, xform, relative, found)
    !! User-defined time-dependent frame function
    !! Creates a frame that rotates slowly about the Z axis
    integer, intent(in) :: frcode
    real(wp), intent(in) :: et
    real(wp), intent(out) :: xform(6,6)
    integer, intent(out) :: relative
    logical, intent(out) :: found

    real(wp) :: matrix(3,3)
    real(wp) :: matrixdot(3,3)
    real(wp) :: angle, omega, c, s
    integer :: i, j

    real(wp), parameter :: pi = 3.141592653589793_wp

    xform = 0.0_wp

    if (frcode == 2999999) then
      ! Angular velocity: 1 degree per day
      omega = pi / 180.0_wp / 86400.0_wp  ! rad/s

      ! Rotation angle increases with time
      angle = et * omega
      c = cos(angle)
      s = sin(angle)

      ! Rotation matrix about Z axis: R
      matrix(1,1) = c
      matrix(1,2) = -s
      matrix(1,3) = 0.0_wp
      matrix(2,1) = s
      matrix(2,2) = c
      matrix(2,3) = 0.0_wp
      matrix(3,1) = 0.0_wp
      matrix(3,2) = 0.0_wp
      matrix(3,3) = 1.0_wp

      ! Time derivative: dR/dt = omega * dR/dtheta
      matrixdot(1,1) = -s * omega
      matrixdot(1,2) = -c * omega
      matrixdot(1,3) = 0.0_wp
      matrixdot(2,1) = c * omega
      matrixdot(2,2) = -s * omega
      matrixdot(2,3) = 0.0_wp
      matrixdot(3,1) = 0.0_wp
      matrixdot(3,2) = 0.0_wp
      matrixdot(3,3) = 0.0_wp

      ! pack into state transformation matrix:
      !   XFORM = [ R       0   ]
      !           [ RDOT    R   ]

      do i = 1, 3
        do j = 1, 3
          xform(i,j)     = matrix(i,j)
          xform(i,j+3)   = 0.0_wp
          xform(i+3,j)   = matrixdot(i,j)
          xform(i+3,j+3) = matrix(i,j)
        end do
      end do

      relative = 1  ! J2000
      found = .true.
    else
      found = .false.
    end if
  end subroutine custom_frame

  subroutine custom_ephemeris(body, et, state, found)
    !! User-defined ephemeris function for testing
    integer, intent(in) :: body
    real(wp), intent(in) :: et
    real(wp), intent(out) :: state(6)
    logical, intent(out) :: found

    if (body == 99999) then
      ! Simple circular orbit around Earth
      state = [7000.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, 7.5_wp, 0.0_wp]
      found = .true.
    else
      found = .false.
    end if
  end subroutine custom_ephemeris

end program main
