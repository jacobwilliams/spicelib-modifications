    module spicelib_module

    implicit none

    public

    interface

    subroutine chkin(module)
    import
    implicit none
    character(len=*) :: module
    end subroutine chkin

    subroutine chkout(module)
    import
    implicit none
    character(len=*) :: module
    end subroutine chkout

    !> Accept New Long Error Message
    function accept(ok)
    import
    implicit none
    logical,intent(in) :: ok
    logical :: accept
    end function accept

    !> Are Changes of Long Error Message Allowed?
    function allowd()
    import
    implicit none
    logical :: allowd
    end function allowd

    !> All entries true?
    function alltru(logcls,n)
    import
    implicit none
    logical,dimension(*),intent(in) :: logcls
    integer,intent(in) :: n
    logical :: alltru
    end function alltru

    !> Append an item to a character cell
    subroutine appndc(item,cell)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),dimension(-5:*),intent(inout) :: cell
    end subroutine appndc

    !> Append an item to a double precision cell
    subroutine appndd(item,cell)
    import
    implicit none
    double precision,intent(in) :: item
    double precision,dimension(-5:*),intent(inout) :: cell
    end subroutine appndd

    !> Append an item to an integer cell
    subroutine appndi(item,cell)
    import
    implicit none
    integer,intent(in) :: item
    integer,dimension(-5:*),intent(inout) :: cell
    end subroutine appndi

    !> Approximate equality
    function approx(x,y,tol)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: tol
    logical :: approx
    end function approx

    !> STRIP Ascii characters from a string
    subroutine astrip(instr,asciib,asciie,outstr)
    import
    implicit none
    character(len=*),intent(in) :: instr
    character(len=1),intent(in) :: asciib
    character(len=1),intent(in) :: asciie
    character(len=*),intent(out) :: outstr
    end subroutine astrip

    !> Axis and angle to rotation
    subroutine axisar(axis,angle,r)
    import
    implicit none
    double precision,dimension(3),intent(in) :: axis
    double precision,intent(in) :: angle
    double precision,dimension(3,3),intent(out) :: r
    end subroutine axisar

    !> Besselian Date 1900.0
    function b1900()
    import
    implicit none
    double precision :: b1900
    end function b1900

    !> Besselian Date 1950.0
    function b1950()
    import
    implicit none
    double precision :: b1950
    end function b1950

    !> Bad Kernel Pool Variable
    function badkpv(caller,name,comp,size,divby,type)
    import
    implicit none
    character(len=*),intent(in) :: caller
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: comp
    integer,intent(in) :: size
    integer,intent(in) :: divby
    character(len=*),intent(in) :: type
    logical :: badkpv
    end function badkpv

    !> Be a decimal number?
    function bedec(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    logical :: bedec
    end function bedec

    !> Be an Integer?
    function beint(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    logical :: beint
    end function beint

    !> Be a number?
    function benum(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    logical :: benum
    end function benum

    !> Be an unsigned integer?
    function beuns(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    logical :: beuns
    end function beuns

    !> Built-in frame IDs
    subroutine bltfrm(frmcls,idset)
    import
    implicit none
    integer,intent(in) :: frmcls
    integer,dimension(-5:*),intent(out) :: idset
    end subroutine bltfrm

    !> Body ID code to name translation
    subroutine bodc2n(code,name,found)
    import
    implicit none
    integer,intent(in) :: code
    character(len=*),intent(out) :: name
    logical,intent(out) :: found
    end subroutine bodc2n

    !> Body ID code to string translation
    subroutine bodc2s(code,name)
    import
    implicit none
    integer,intent(in) :: code
    character(len=*),intent(out) :: name
    end subroutine bodc2s

    !> Body name/ID code definition
    subroutine boddef(name,code)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: code
    end subroutine boddef

    !> Return Euler angles for a body
    subroutine bodeul(body,et,ra,dec,w,lambda)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    double precision,intent(out) :: ra
    double precision,intent(out) :: dec
    double precision,intent(out) :: w
    double precision,intent(out) :: lambda
    end subroutine bodeul

    !> Find values from the kernel pool
    function bodfnd(body,item)
    import
    implicit none
    integer,intent(in) :: body
    character(len=*),intent(in) :: item
    logical :: bodfnd
    end function bodfnd

    !> Return transformation matrix for a body
    subroutine bodmat(body,et,tipm)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: tipm
    end subroutine bodmat

    !> Body name to ID code translation
    subroutine bodn2c(name,code,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: code
    logical,intent(out) :: found
    end subroutine bodn2c

    !> Body string to ID code translation
    subroutine bods2c(name,code,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: code
    logical,intent(out) :: found
    end subroutine bods2c

    !> Return values from the kernel pool
    subroutine bodvar(body,item,dim,values)
    import
    implicit none
    integer,intent(in) :: body
    character(len=*),intent(in) :: item
    integer,intent(out) :: dim
    double precision,dimension(*),intent(out) :: values
    end subroutine bodvar

    !> Return d.p. values from the kernel pool
    subroutine bodvcd(bodyid,item,maxn,dim,values)
    import
    implicit none
    integer,intent(in) :: bodyid
    character(len=*),intent(in) :: item
    integer,intent(in) :: maxn
    integer,intent(out) :: dim
    double precision,dimension(*),intent(out) :: values
    end subroutine bodvcd

    !> Return d.p. values from the kernel pool
    subroutine bodvrd(bodynm,item,maxn,dim,values)
    import
    implicit none
    character(len=*),intent(in) :: bodynm
    character(len=*),intent(in) :: item
    integer,intent(in) :: maxn
    integer,intent(out) :: dim
    double precision,dimension(*),intent(out) :: values
    end subroutine bodvrd

    !> Bracket a double precision value within an interval
    function brcktd(number,end1,end2)
    import
    implicit none
    double precision,intent(in) :: number
    double precision,intent(in) :: end1
    double precision,intent(in) :: end2
    double precision :: brcktd
    end function brcktd

    !> Bracket an integer value within an interval.
    function brckti(number,end1,end2)
    import
    implicit none
    integer,intent(in) :: number
    integer,intent(in) :: end1
    integer,intent(in) :: end2
    integer :: brckti
    end function brckti

    !> Binary search with order vector, character
    function bschoc(value,ndim,array,order)
    import
    implicit none
    character(len=*),intent(in) :: value
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(in) :: array
    integer,dimension(*),intent(in) :: order
    integer :: bschoc
    end function bschoc

    !> Binary search with order vector, integer
    function bschoi(value,ndim,array,order)
    import
    implicit none
    integer,intent(in) :: value
    integer,intent(in) :: ndim
    integer,dimension(*),intent(in) :: array
    integer,dimension(*),intent(in) :: order
    integer :: bschoi
    end function bschoi

    !> Binary search for a character string
    function bsrchc(value,ndim,array)
    import
    implicit none
    character(len=*),intent(in) :: value
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(in) :: array
    integer :: bsrchc
    end function bsrchc

    !> Binary search for double precision value
    function bsrchd(value,ndim,array)
    import
    implicit none
    double precision,intent(in) :: value
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(in) :: array
    integer :: bsrchd
    end function bsrchd

    !> Binary search for an integer value
    function bsrchi(value,ndim,array)
    import
    implicit none
    integer,intent(in) :: value
    integer,intent(in) :: ndim
    integer,dimension(*),intent(in) :: array
    integer :: bsrchi
    end function bsrchi

    !> Cardinality of a character cell
    function cardc(cell)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: cell
    integer :: cardc
    end function cardc

    !> Cardinality of a double precision cell
    function cardd(cell)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: cell
    integer :: cardd
    end function cardd

    !> Cardinality of an integer cell
    function cardi(cell)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: cell
    integer :: cardi
    end function cardi

    !> frame Class and Class Id to FRaMe id and name
    subroutine ccifrm(class,clssid,frcode,frname,cent,found)
    import
    implicit none
    integer,intent(in) :: class
    integer,intent(in) :: clssid
    integer,intent(out) :: frcode
    character(len=*),intent(out) :: frname
    integer,intent(out) :: cent
    logical,intent(out) :: found
    end subroutine ccifrm

    !> Center and generating vectors to ellipse
    subroutine cgv2el(center,vec1,vec2,ellips)
    import
    implicit none
    double precision,dimension(3),intent(in) :: center
    double precision,dimension(3),intent(in) :: vec1
    double precision,dimension(3),intent(in) :: vec2
    double precision,dimension(9),intent(out) :: ellips
    end subroutine cgv2el

    !> Derivatives of a Chebyshev expansion
    subroutine chbder(cp,degp,x2s,x,nderiv,partdp,dpdxs)
    import
    implicit none
    double precision,dimension(*),intent(in) :: cp
    integer,intent(in) :: degp
    double precision,dimension(2),intent(in) :: x2s
    double precision,intent(in) :: x
    integer,intent(in) :: nderiv
    double precision,dimension(3,0:*),intent(inout) :: partdp
    double precision,dimension(0:*),intent(out) :: dpdxs
    end subroutine chbder

    !> Chebyshev expansion integral
    subroutine chbigr(degp,cp,x2s,x,p,itgrlp)
    import
    implicit none
    integer,intent(in) :: degp
    double precision,dimension(*),intent(in) :: cp
    double precision,dimension(2),intent(in) :: x2s
    double precision,intent(in) :: x
    double precision,intent(out) :: p
    double precision,intent(out) :: itgrlp
    end subroutine chbigr

    !> Interpolate a Chebyshev expansion
    subroutine chbint(cp,degp,x2s,x,p,dpdx)
    import
    implicit none
    double precision,dimension(*),intent(in) :: cp
    integer,intent(in) :: degp
    double precision,dimension(2),intent(in) :: x2s
    double precision,intent(in) :: x
    double precision,intent(out) :: p
    double precision,intent(out) :: dpdx
    end subroutine chbint

    !> Value of a Chebsheff polynomial expansion
    subroutine chbval(cp,degp,x2s,x,p)
    import
    implicit none
    double precision,dimension(*),intent(in) :: cp
    integer,intent(in) :: degp
    double precision,dimension(2),intent(in) :: x2s
    double precision,intent(in) :: x
    double precision,intent(out) :: p
    end subroutine chbval

    !> Check ID string
    subroutine chckid(class,maxlen,id)
    import
    implicit none
    character(len=*),intent(in) :: class
    integer,intent(in) :: maxlen
    character(len=*),intent(in) :: id
    end subroutine chckid

    !> Center ID to FRaMe id and name
    subroutine cidfrm(cent,frcode,frname,found)
    import
    implicit none
    integer,intent(in) :: cent
    integer,intent(out) :: frcode
    character(len=*),intent(out) :: frname
    logical,intent(out) :: found
    end subroutine cidfrm

    !> C-kernel, buffer segments for readers
    subroutine ckbsr(fname,handle,inst,sclkdp,tol,needav,descr,&
        &segid,found)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(inout) :: handle
    integer,intent(in) :: inst
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: descr
    character(len=*),intent(out) :: segid
    logical,intent(out) :: found
    end subroutine ckbsr

    !> C-kernel, begin search for segment
    subroutine ckbss(inst,sclkdp,tol,needav)
    import
    implicit none
    integer,intent(in) :: inst
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    end subroutine ckbss

    !> CK, Close file
    subroutine ckcls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine ckcls

    !> CK coverage
    subroutine ckcov(ck,idcode,needav,level,tol,timsys,cover)
    import
    implicit none
    character(len=*),intent(in) :: ck
    integer,intent(in) :: idcode
    logical,intent(in) :: needav
    character(len=*),intent(in) :: level
    double precision,intent(in) :: tol
    character(len=*),intent(in) :: timsys
    double precision,dimension(-5:*),intent(inout) :: cover
    end subroutine ckcov

    !> CK evaluate pointing record, data type 1
    subroutine cke01(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke01

    !> C-kernel, evaluate pointing record, data type 2
    subroutine cke02(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke02

    !> C-kernel, evaluate pointing record, data type 3
    subroutine cke03(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke03

    !> C-kernel, evaluate pointing record, type 4
    subroutine cke04(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke04

    !> C-Kernel, evaluate, type 5
    subroutine cke05(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(inout) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke05

    !> C-Kernel, evaluate, type 6
    subroutine cke06(needav,record,cmat,av,clkout)
    import
    implicit none
    logical,intent(in) :: needav
    double precision,dimension(*),intent(inout) :: record
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    end subroutine cke06

    !> C-kernel, find rotation
    subroutine ckfrot(inst,et,rotate,ref,found)
    import
    implicit none
    integer,intent(in) :: inst
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: rotate
    integer,intent(out) :: ref
    logical,intent(out) :: found
    end subroutine ckfrot

    !> C-kernel, find transformation
    subroutine ckfxfm(inst,et,xform,ref,found)
    import
    implicit none
    integer,intent(in) :: inst
    double precision,intent(in) :: et
    double precision,dimension(6,6),intent(out) :: xform
    integer,intent(out) :: ref
    logical,intent(out) :: found
    end subroutine ckfxfm

    !> C-kernel, get pointing
    subroutine ckgp(inst,sclkdp,tol,ref,cmat,clkout,found)
    import
    implicit none
    integer,intent(in) :: inst
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    character(len=*),intent(in) :: ref
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,intent(out) :: clkout
    logical,intent(out) :: found
    end subroutine ckgp

    !> C-kernel, get pointing
    subroutine ckgpav(inst,sclkdp,tol,ref,cmat,av,clkout,found)
    import
    implicit none
    integer,intent(in) :: inst
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    character(len=*),intent(in) :: ref
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    logical,intent(out) :: found
    end subroutine ckgpav

    !> C-kernel, get record, type 01
    subroutine ckgr01(handle,descr,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr01

    !> C-kernel, get record, type 02
    subroutine ckgr02(handle,descr,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr02

    !> C-kernel, get record, type 03
    subroutine ckgr03(handle,descr,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr03

    !> C-kernel, get record, type 04
    subroutine ckgr04(handle,descr,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr04

    !> C-kernel, get record, type 05
    subroutine ckgr05(handle,descr,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr05

    !> C-kernel, get record, type 06
    subroutine ckgr06(handle,descr,msno,recno,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: msno
    integer,intent(in) :: recno
    double precision,dimension(*),intent(out) :: record
    end subroutine ckgr06

    !> C-kernels --- Have some
    subroutine ckhave(found)
    import
    implicit none
    logical,intent(out) :: found
    end subroutine ckhave

    !> C-kernel, load pointing file
    subroutine cklpf(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine cklpf

    !> CK ID to associated SCLK
    subroutine ckmeta(ckid,meta,idcode)
    import
    implicit none
    integer,intent(in) :: ckid
    character(len=*),intent(in) :: meta
    integer,intent(out) :: idcode
    end subroutine ckmeta

    !> C-kernel, get mini-segment parameters, type 06
    subroutine ckmp06(handle,descr,msno,rate,subtyp,winsiz,nrec,&
        &ivlbds,lstepc)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: msno
    double precision,intent(out) :: rate
    integer,intent(out) :: subtyp
    integer,intent(out) :: winsiz
    integer,intent(out) :: nrec
    double precision,dimension(2),intent(out) :: ivlbds
    double precision,intent(out) :: lstepc
    end subroutine ckmp06

    !> C-kernel, number of mini-segments, type 06
    subroutine cknm06(handle,descr,nmini)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nmini
    end subroutine cknm06

    !> C-kernel, number of records, type 01
    subroutine cknr01(handle,descr,nrec)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nrec
    end subroutine cknr01

    !> C-kernel, number of records, type 02
    subroutine cknr02(handle,descr,nrec)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nrec
    end subroutine cknr02

    !> C-kernel, number of records, type 03
    subroutine cknr03(handle,descr,nrec)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nrec
    end subroutine cknr03

    !> C-kernel, number of records, data type 4
    subroutine cknr04(handle,descr,nrec)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nrec
    end subroutine cknr04

    !> C-kernel, number of records, type 05
    subroutine cknr05(handle,descr,nrec)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: nrec
    end subroutine cknr05

    !> CK objects
    subroutine ckobj(ck,ids)
    import
    implicit none
    character(len=*),intent(in) :: ck
    integer,dimension(-5:*),intent(inout) :: ids
    end subroutine ckobj

    !> CK, open new file.
    subroutine ckopn(name,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine ckopn

    !> C-kernel, get pointing from segment
    subroutine ckpfs(handle,descr,sclkdp,tol,needav,cmat,av,&
        &clkout,found)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(3,3),intent(out) :: cmat
    double precision,dimension(3),intent(out) :: av
    double precision,intent(out) :: clkout
    logical,intent(out) :: found
    end subroutine ckpfs

    !> C-kernel, read pointing record, data type 1
    subroutine ckr01(handle,descr,sclkdp,tol,needav,record,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr01

    !> C-kernel, read pointing record, data type 2
    subroutine ckr02(handle,descr,sclkdp,tol,record,found)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr02

    !> C-kernel, read pointing record, data type 3
    subroutine ckr03(handle,descr,sclkdp,tol,needav,record,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr03

    !> C-kernel, read pointing record, data type 4
    subroutine ckr04(handle,descr,sclkdp,tol,needav,record,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr04

    !> Read CK record from segment, type 05
    subroutine ckr05(handle,descr,sclkdp,tol,needav,record,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr05

    !> C-kernel, read record from segment, type 6
    subroutine ckr06(handle,descr,sclkdp,tol,needav,record,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: tol
    logical,intent(in) :: needav
    double precision,dimension(*),intent(out) :: record
    logical,intent(out) :: found
    end subroutine ckr06

    !> C-kernel, Select next segment
    subroutine cksns(handle,descr,segid,found)
    import
    implicit none
    integer,intent(out) :: handle
    double precision,dimension(*),intent(out) :: descr
    character(len=*),intent(out) :: segid
    logical,intent(out) :: found
    end subroutine cksns

    !> C-kernel, Unload pointing file
    subroutine ckupf(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine ckupf

    !> C-Kernel, write segment to C-kernel, data type 1
    subroutine ckw01(handle,begtim,endtim,inst,ref,avflag,segid,&
        &nrec,sclkdp,quats,avvs)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,intent(in) :: begtim
    double precision,intent(in) :: endtim
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    logical,intent(in) :: avflag
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nrec
    double precision,dimension(*),intent(in) :: sclkdp
    double precision,dimension(0:3,*),intent(in) :: quats
    double precision,dimension(3,*),intent(in) :: avvs
    end subroutine ckw01

    !> C-Kernel, write segment to C-kernel, data type 2
    subroutine ckw02(handle,begtim,endtim,inst,ref,segid,nrec,&
        &start,stop,quats,avvs,rates)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,intent(in) :: begtim
    double precision,intent(in) :: endtim
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nrec
    double precision,dimension(*),intent(in) :: start
    double precision,dimension(*),intent(in) :: stop
    double precision,dimension(0:3,*),intent(in) :: quats
    double precision,dimension(3,*),intent(in) :: avvs
    double precision,dimension(*),intent(in) :: rates
    end subroutine ckw02

    !> C-Kernel, write segment to C-kernel, data type 3
    subroutine ckw03(handle,begtim,endtim,inst,ref,avflag,segid,&
        &nrec,sclkdp,quats,avvs,nints,starts)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,intent(in) :: begtim
    double precision,intent(in) :: endtim
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    logical,intent(in) :: avflag
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nrec
    double precision,dimension(*),intent(in) :: sclkdp
    double precision,dimension(0:3,*),intent(in) :: quats
    double precision,dimension(3,*),intent(in) :: avvs
    integer,intent(in) :: nints
    double precision,dimension(*),intent(in) :: starts
    end subroutine ckw03

    !> CK type 04: Add data to a segment
    subroutine ckw04a(handle,npkts,pktsiz,pktdat,sclkdp)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: npkts
    integer,dimension(*),intent(in) :: pktsiz
    double precision,dimension(*),intent(in) :: pktdat
    double precision,dimension(*),intent(in) :: sclkdp
    end subroutine ckw04a

    !> CK type 04: Begin a segment
    subroutine ckw04b(handle,begtim,inst,ref,avflag,segid)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,intent(in) :: begtim
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    logical,intent(in) :: avflag
    character(len=*),intent(in) :: segid
    end subroutine ckw04b

    !> CK type 04: End a segment
    subroutine ckw04e(handle,endtim)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,intent(in) :: endtim
    end subroutine ckw04e

    !> Write CK segment, type 5
    subroutine ckw05(handle,subtyp,degree,begtim,endtim,inst,ref&
        &,avflag,segid,n,sclkdp,packts,rate,nints,starts)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: subtyp
    integer,intent(in) :: degree
    double precision,intent(in) :: begtim
    double precision,intent(in) :: endtim
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    logical,intent(in) :: avflag
    character(len=*),intent(in) :: segid
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: sclkdp
    double precision,dimension(*),intent(in) :: packts
    double precision,intent(in) :: rate
    integer,intent(in) :: nints
    double precision,dimension(*),intent(in) :: starts
    end subroutine ckw05

    !> CK, Write segment, type 6
    subroutine ckw06(handle,inst,ref,avflag,first,last,segid,&
        &nmini,npkts,subtps,degres,packts,rates,sclkdp,ivlbds,sellst)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: inst
    character(len=*),intent(in) :: ref
    logical,intent(in) :: avflag
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nmini
    integer,dimension(*),intent(in) :: npkts
    integer,dimension(*),intent(in) :: subtps
    integer,dimension(*),intent(in) :: degres
    double precision,dimension(*),intent(in) :: packts
    double precision,dimension(*),intent(in) :: rates
    double precision,dimension(*),intent(in) :: sclkdp
    double precision,dimension(*),intent(in) :: ivlbds
    logical,intent(in) :: sellst
    end subroutine ckw06

    !> Clear a character-string array
    subroutine clearc(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(out) :: array
    end subroutine clearc

    !> Clear a double precision array
    subroutine cleard(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(out) :: array
    end subroutine cleard

    !> Clear an integer array
    subroutine cleari(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: array
    end subroutine cleari

    !> C, Speed of light in a vacuum
    function clight()
    import
    implicit none
    double precision :: clight
    end function clight

    !> Clear the pool of kernel variables
    subroutine clpool()
    import
    implicit none
    end subroutine clpool

    !> Compress a character string
    subroutine cmprss(delim,n,input,output)
    import
    implicit none
    character(len=1),intent(in) :: delim
    integer,intent(in) :: n
    character(len=*),intent(in) :: input
    character(len=*),intent(out) :: output
    end subroutine cmprss

    !> Center NaMe to FRaMe id and name
    subroutine cnmfrm(cname,frcode,frname,found)
    import
    implicit none
    character(len=*),intent(in) :: cname
    integer,intent(out) :: frcode
    character(len=*),intent(out) :: frname
    logical,intent(out) :: found
    end subroutine cnmfrm

    !> Determine state from conic elements
    subroutine conics(elts,et,state)
    import
    implicit none
    double precision,dimension(8),intent(in) :: elts
    double precision,intent(in) :: et
    double precision,dimension(6),intent(out) :: state
    end subroutine conics

    !> Convert Units
    subroutine convrt(x,in,out,y)
    import
    implicit none
    double precision,intent(in) :: x
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: out
    double precision,intent(out) :: y
    end subroutine convrt

    !> Copy a character cell
    subroutine copyc(cell,copy)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: cell
    character(len=*),dimension(-5:*),intent(out) :: copy
    end subroutine copyc

    !> Copy a double precision cell
    subroutine copyd(cell,copy)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: cell
    double precision,dimension(-5:*),intent(out) :: copy
    end subroutine copyd

    !> Copy an integer cell
    subroutine copyi(cell,copy)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: cell
    integer,dimension(-5:*),intent(out) :: copy
    end subroutine copyi

    !> Count characters in a text file
    function countc(unit,bline,eline,line)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: bline
    integer,intent(in) :: eline
    character(len=*),intent(inout) :: line
    integer :: countc
    end function countc

    !> Character position
    function cpos(str,chars,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: chars
    integer,intent(in) :: start
    integer :: cpos
    end function cpos

    !> Character position
    function cposr(str,chars,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: chars
    integer,intent(in) :: start
    integer :: cposr
    end function cposr

    !> Check variable in the pool for update
    subroutine cvpool(agent,update)
    import
    implicit none
    character(len=*),intent(in) :: agent
    logical,intent(out) :: update
    end subroutine cvpool

    !> Cycle the elements of a character array
    subroutine cyacip(nelt,dir,ncycle,array)
    import
    implicit none
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    character(len=*),dimension(*),intent(inout) :: array
    end subroutine cyacip

    !> Cycle the elements of a DP array, in place
    subroutine cyadip(nelt,dir,ncycle,array)
    import
    implicit none
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    double precision,dimension(*),intent(inout) :: array
    end subroutine cyadip

    !> Cycle the elements of an integer array, in place
    subroutine cyaiip(nelt,dir,ncycle,array)
    import
    implicit none
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    integer,dimension(*),intent(inout) :: array
    end subroutine cyaiip

    !> Cycle the elements of a character array
    subroutine cyclac(array,nelt,dir,ncycle,out)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    character(len=*),dimension(*),intent(out) :: out
    end subroutine cyclac

    !> Cycle the elements of a DP array
    subroutine cyclad(array,nelt,dir,ncycle,out)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    double precision,dimension(*),intent(out) :: out
    end subroutine cyclad

    !> Cycle the elements of an integer array
    subroutine cyclai(array,nelt,dir,ncycle,out)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: nelt
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    integer,dimension(*),intent(out) :: out
    end subroutine cyclai

    !> Cycle a character string
    subroutine cyclec(instr,dir,ncycle,outstr)
    import
    implicit none
    character(len=*),intent(in) :: instr
    character(len=1),intent(in) :: dir
    integer,intent(in) :: ncycle
    character(len=*),intent(out) :: outstr
    end subroutine cyclec

    !> Cylindrical to latitudinal
    subroutine cyllat(r,longc,z,radius,long,lat)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: longc
    double precision,intent(in) :: z
    double precision,intent(out) :: radius
    double precision,intent(out) :: long
    double precision,intent(out) :: lat
    end subroutine cyllat

    !> Cylindrical to rectangular
    subroutine cylrec(r,long,z,rectan)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: long
    double precision,intent(in) :: z
    double precision,dimension(3),intent(out) :: rectan
    end subroutine cylrec

    !> Cylindrical to spherical
    subroutine cylsph(r,longc,z,radius,colat,long)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: longc
    double precision,intent(in) :: z
    double precision,intent(out) :: radius
    double precision,intent(out) :: colat
    double precision,intent(out) :: long
    end subroutine cylsph

    !> Double precision arc hyperbolic cosine
    function dacosh(x)
    import
    implicit none
    double precision,intent(in) :: x
    double precision :: dacosh
    end function dacosh

    !> arc cosine of bracketed argument
    function dacosn(arg,tol)
    import
    implicit none
    double precision,intent(in) :: arg
    double precision,intent(in) :: tol
    double precision :: dacosn
    end function dacosn

    !> DAF, ASCII to binary
    subroutine dafa2b(ascii,binary,resv)
    import
    implicit none
    character(len=*),intent(in) :: ascii
    character(len=*),intent(in) :: binary
    integer,intent(in) :: resv
    end subroutine dafa2b

    !> DAF add comments
    subroutine dafac(handle,n,buffer)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(in) :: buffer
    end subroutine dafac

    !> DAF, add data to array
    subroutine dafada(data,n)
    import
    implicit none
    double precision,dimension(*),intent(in) :: data
    integer,intent(in) :: n
    end subroutine dafada

    !> DAF, add reserved records
    subroutine dafarr(handle,resv)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: resv
    end subroutine dafarr

    !> DAF, address to record/word
    subroutine dafarw(addr,recno,wordno)
    import
    implicit none
    integer,intent(in) :: addr
    integer,intent(in) :: recno
    integer,intent(out) :: wordno
    end subroutine dafarw

    !> DAF, binary to ASCII
    subroutine dafb2a(binary,ascii)
    import
    implicit none
    character(len=*),intent(in) :: binary
    character(len=*),intent(in) :: ascii
    end subroutine dafb2a

    !> DAF, binary to text
    subroutine dafb2t(binary,text)
    import
    implicit none
    character(len=*),intent(in) :: binary
    integer,intent(in) :: text
    end subroutine dafb2t

    !> DAF, begin backward search
    subroutine dafbbs(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafbbs

    !> DAF, begin forward search
    subroutine dafbfs(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafbfs

    !> DAF, begin new array
    subroutine dafbna(handle,sum,name)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: sum
    character(len=*),intent(in) :: name
    end subroutine dafbna

    !> DAF, convert binary file to transfer file
    subroutine dafbt(binfil,xfrlun)
    import
    implicit none
    character(len=*),intent(in) :: binfil
    integer,intent(in) :: xfrlun
    end subroutine dafbt

    !> DAF, continue adding data
    subroutine dafcad(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafcad

    !> DAF, close
    subroutine dafcls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafcls

    !> DAF, continue search
    subroutine dafcs(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafcs

    !> DAF delete comments
    subroutine dafdc(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dafdc

    !> DAF extract comments
    subroutine dafec(handle,bufsiz,n,buffer,done)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: bufsiz
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: buffer
    logical,intent(out) :: done
    end subroutine dafec

    !> DAF, end new array
    subroutine dafena()
    import
    implicit none
    end subroutine dafena

    !> DAF, find next array
    subroutine daffna(found)
    import
    implicit none
    logical,intent(out) :: found
    end subroutine daffna

    !> DAF, file name to handle
    subroutine daffnh(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine daffnh

    !> DAF, find previous array
    subroutine daffpa(found)
    import
    implicit none
    logical,intent(out) :: found
    end subroutine daffpa

    !> DAF, read data from address
    subroutine dafgda(handle,begin,end,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(out) :: data
    end subroutine dafgda

    !> DAF, get double precision record
    subroutine dafgdr(handle,recno,begin,end,data,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(out) :: data
    logical,intent(out) :: found
    end subroutine dafgdr

    !> DAF, get handle
    subroutine dafgh(handle)
    import
    implicit none
    integer,intent(out) :: handle
    end subroutine dafgh

    !> DAF, get array name
    subroutine dafgn(name)
    import
    implicit none
    character(len=*),intent(out) :: name
    end subroutine dafgn

    !> DAF, get summary
    subroutine dafgs(sum)
    import
    implicit none
    double precision,dimension(*),intent(out) :: sum
    end subroutine dafgs

    !> DAF, get summary
    subroutine dafgsr(handle,recno,begin,end,data,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(out) :: data
    logical,intent(out) :: found
    end subroutine dafgsr

    !> DAF, handle to file name
    subroutine dafhfn(handle,fname)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(out) :: fname
    end subroutine dafhfn

    !> DAF, handle to logical unit
    subroutine dafhlu(handle,unit)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(out) :: unit
    end subroutine dafhlu

    !> DAF, handles of open files
    subroutine dafhof(fhset)
    import
    implicit none
    integer,dimension(-5:*),intent(out) :: fhset
    end subroutine dafhof

    !> DAF, handle to summary format
    subroutine dafhsf(handle,nd,ni)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(out) :: nd
    integer,intent(out) :: ni
    end subroutine dafhsf

    !> DAF, logical unit to handle
    subroutine dafluh(unit,handle)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(out) :: handle
    end subroutine dafluh

    !> DAF number of reads, requests
    subroutine dafnrr(reads,reqs)
    import
    implicit none
    integer,intent(out) :: reads
    integer,intent(out) :: reqs
    end subroutine dafnrr

    !> DAF, open new
    subroutine dafonw(fname,ftype,nd,ni,ifname,resv,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    character(len=*),intent(in) :: ftype
    integer,intent(in) :: nd
    integer,intent(in) :: ni
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: resv
    integer,intent(out) :: handle
    end subroutine dafonw

    !> DAF, open new
    subroutine dafopn(fname,nd,ni,ifname,resv,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(in) :: nd
    integer,intent(in) :: ni
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: resv
    integer,intent(out) :: handle
    end subroutine dafopn

    !> DAF, open for read
    subroutine dafopr(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine dafopr

    !> DAF, open for write
    subroutine dafopw(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine dafopw

    !> DAF, pack summary
    subroutine dafps(nd,ni,dc,ic,sum)
    import
    implicit none
    integer,intent(in) :: nd
    integer,intent(in) :: ni
    double precision,dimension(*),intent(in) :: dc
    integer,dimension(*),intent(in) :: ic
    double precision,dimension(*),intent(out) :: sum
    end subroutine dafps

    !> DAF, Re-order arrays
    subroutine dafra(handle,iorder,n)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: iorder
    integer,intent(in) :: n
    end subroutine dafra

    !> DAF, read character record
    subroutine dafrcr(handle,recno,crec)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    character(len=*),intent(out) :: crec
    end subroutine dafrcr

    !> DAF, read data from address
    subroutine dafrda(handle,begin,end,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(out) :: data
    end subroutine dafrda

    !> DAF, read double precision record
    subroutine dafrdr(handle,recno,begin,end,data,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(out) :: data
    logical,intent(out) :: found
    end subroutine dafrdr

    !> DAF, read file record
    subroutine dafrfr(handle,nd,ni,ifname,fward,bward,free)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(out) :: nd
    integer,intent(out) :: ni
    character(len=*),intent(out) :: ifname
    integer,intent(out) :: fward
    integer,intent(out) :: bward
    integer,intent(out) :: free
    end subroutine dafrfr

    !> DAF, change array name
    subroutine dafrn(name)
    import
    implicit none
    character(len=*),intent(in) :: name
    end subroutine dafrn

    !> DAF, remove reserved records
    subroutine dafrrr(handle,resv)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: resv
    end subroutine dafrrr

    !> DAF, replace summary
    subroutine dafrs(sum)
    import
    implicit none
    double precision,dimension(*),intent(in) :: sum
    end subroutine dafrs

    !> DAF, record/word to address
    subroutine dafrwa(recno,wordno,addr)
    import
    implicit none
    integer,intent(in) :: recno
    integer,intent(in) :: wordno
    integer,intent(out) :: addr
    end subroutine dafrwa

    !> DAF, signal invalid handles
    subroutine dafsih(handle,access)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: access
    end subroutine dafsih

    !> DAF, text to binary
    subroutine daft2b(text,binary,resv)
    import
    implicit none
    integer,intent(in) :: text
    character(len=*),intent(in) :: binary
    integer,intent(in) :: resv
    end subroutine daft2b

    !> DAF, convert transfer file to binary file
    subroutine daftb(xfrlun,binfil)
    import
    implicit none
    integer,intent(in) :: xfrlun
    character(len=*),intent(in) :: binfil
    end subroutine daftb

    !> DAF, unpack summary
    subroutine dafus(sum,nd,ni,dc,ic)
    import
    implicit none
    double precision,dimension(*),intent(in) :: sum
    integer,intent(in) :: nd
    integer,intent(in) :: ni
    double precision,dimension(*),intent(out) :: dc
    integer,dimension(*),intent(out) :: ic
    end subroutine dafus

    !> DAF, write character record
    subroutine dafwcr(handle,recno,crec)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    character(len=*),intent(in) :: crec
    end subroutine dafwcr

    !> DAF, write data to address
    subroutine dafwda(handle,begin,end,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: begin
    integer,intent(in) :: end
    double precision,dimension(*),intent(in) :: data
    end subroutine dafwda

    !> DAF, write double precision record
    subroutine dafwdr(handle,recno,drec)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    double precision,dimension(128),intent(in) :: drec
    end subroutine dafwdr

    !> DAF write file record
    subroutine dafwfr(handle,nd,ni,ifname,fward,bward,free)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: nd
    integer,intent(in) :: ni
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: fward
    integer,intent(in) :: bward
    integer,intent(in) :: free
    end subroutine dafwfr

    !> DAF, write summary
    subroutine dafws(sum)
    import
    implicit none
    double precision,dimension(*),intent(in) :: sum
    end subroutine dafws

    !> DAS, address to physical location
    subroutine dasa2l(handle,type,addrss,clbase,clsize,recno,&
        &wordno)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: type
    integer,intent(in) :: addrss
    integer,intent(out) :: clbase
    integer,intent(out) :: clsize
    integer,intent(out) :: recno
    integer,intent(out) :: wordno
    end subroutine dasa2l

    !> DAS add comments
    subroutine dasac(handle,n,buffer)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(in) :: buffer
    end subroutine dasac

    !> DAS add comments
    subroutine dasacr(handle,n)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    end subroutine dasacr

    !> DAS add comments
    subroutine dasacu(comlun,begmrk,endmrk,insbln,handle)
    import
    implicit none
    integer,intent(in) :: comlun
    character(len=*),intent(in) :: begmrk
    character(len=*),intent(in) :: endmrk
    logical,intent(in) :: insbln
    integer,intent(in) :: handle
    end subroutine dasacu

    !> DAS, add data, character
    subroutine dasadc(handle,n,bpos,epos,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    integer,intent(in) :: bpos
    integer,intent(in) :: epos
    character(len=*),dimension(*),intent(in) :: data
    end subroutine dasadc

    !> DAS, add data, double precision
    subroutine dasadd(handle,n,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: data
    end subroutine dasadd

    !> DAS, add data, integer
    subroutine dasadi(handle,n,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: data
    end subroutine dasadi

    !> DAS, convert binary file to transfer file
    subroutine dasbt(binfil,xfrlun)
    import
    implicit none
    character(len=*),intent(in) :: binfil
    integer,intent(in) :: xfrlun
    end subroutine dasbt

    !> DAS, close file
    subroutine dascls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dascls

    !> DAS, create or update directories
    subroutine dascud(handle,type,nwords)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: type
    integer,intent(in) :: nwords
    end subroutine dascud

    !> DAS delete comments
    subroutine dasdc(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dasdc

    !> DAS extract comments
    subroutine dasec(handle,bufsiz,n,buffer,done)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: bufsiz
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: buffer
    logical,intent(out) :: done
    end subroutine dasec

    !> DAS extract comments
    subroutine dasecu(handle,comlun,comnts)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: comlun
    logical,intent(out) :: comnts
    end subroutine dasecu

    !> arc sine of bracketed argument
    function dasine(arg,tol)
    import
    implicit none
    double precision,intent(in) :: arg
    double precision,intent(in) :: tol
    double precision :: dasine
    end function dasine

    !> DAS, Fortran I/O, character
    subroutine dasioc(action,unit,recno,record)
    import
    implicit none
    character(len=*),intent(in) :: action
    integer,intent(in) :: unit
    integer,intent(in) :: recno
    character(len=1024),intent(inout) :: record
    end subroutine dasioc

    !> DAS, Fortran I/O, double precision
    subroutine dasiod(action,unit,recno,record)
    import
    implicit none
    character(len=*),intent(in) :: action
    integer,intent(in) :: unit
    integer,intent(in) :: recno
    double precision,dimension(128),intent(inout) :: record
    end subroutine dasiod

    !> DAS, Fortran I/O, integer
    subroutine dasioi(action,unit,recno,record)
    import
    implicit none
    character(len=*),intent(in) :: action
    integer,intent(in) :: unit
    integer,intent(in) :: recno
    integer,dimension(256),intent(inout) :: record
    end subroutine dasioi

    !> DAS, last logical addresses
    subroutine daslla(handle,lastc,lastd,lasti)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(out) :: lastc
    integer,intent(out) :: lastd
    integer,intent(out) :: lasti
    end subroutine daslla

    !> DAS, remove comment records
    subroutine dasrcr(handle,n)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: n
    end subroutine dasrcr

    !> DAS, read data, character
    subroutine dasrdc(handle,first,last,bpos,epos,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,intent(in) :: bpos
    integer,intent(in) :: epos
    character(len=*),dimension(*),intent(out) :: data
    end subroutine dasrdc

    !> DAS, read data, double precision
    subroutine dasrdd(handle,first,last,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(out) :: data
    end subroutine dasrdd

    !> DAS, read data, integer
    subroutine dasrdi(handle,first,last,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,dimension(*),intent(out) :: data
    end subroutine dasrdi

    !> DAS, read file record
    subroutine dasrfr(handle,idword,ifname,nresvr,nresvc,ncomr,&
        &ncomc)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(out) :: idword
    character(len=*),intent(out) :: ifname
    integer,intent(out) :: nresvr
    integer,intent(out) :: nresvc
    integer,intent(out) :: ncomr
    integer,intent(out) :: ncomc
    end subroutine dasrfr

    !> DAS, read record, character
    subroutine dasrrc(handle,recno,first,last,datac)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    character(len=*),intent(out) :: datac
    end subroutine dasrrc

    !> DAS, read record, double precision
    subroutine dasrrd(handle,recno,first,last,datad)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(out) :: datad
    end subroutine dasrrd

    !> DAS, read record, integer
    subroutine dasrri(handle,recno,first,last,datai)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,dimension(*),intent(out) :: datai
    end subroutine dasrri

    !> DAS, segregate data records
    subroutine dassdr(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dassdr

    !> DAS, convert transfer file to binary file
    subroutine dastb(xfrlun,binfil)
    import
    implicit none
    integer,intent(in) :: xfrlun
    character(len=*),intent(in) :: binfil
    end subroutine dastb

    !> DAS, update data, character
    subroutine dasudc(handle,first,last,bpos,epos,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,intent(in) :: bpos
    integer,intent(in) :: epos
    character(len=*),dimension(*),intent(in) :: data
    end subroutine dasudc

    !> DAS, update data, double precision
    subroutine dasudd(handle,first,last,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(in) :: data
    end subroutine dasudd

    !> DAS, update data, integer
    subroutine dasudi(handle,first,last,data)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,dimension(*),intent(in) :: data
    end subroutine dasudi

    !> DAS, update record, character
    subroutine dasurc(handle,recno,first,last,datac)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    character(len=*),intent(in) :: datac
    end subroutine dasurc

    !> DAS, update record, double precision
    subroutine dasurd(handle,recno,first,last,datad)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(in) :: datad
    end subroutine dasurd

    !> DAS, update record, integer
    subroutine dasuri(handle,recno,first,last,datai)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,intent(in) :: first
    integer,intent(in) :: last
    integer,dimension(*),intent(in) :: datai
    end subroutine dasuri

    !> DAS, write buffered records
    subroutine daswbr(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine daswbr

    !> DAS write file record
    subroutine daswfr(handle,idword,ifname,nresvr,nresvc,ncomr,&
        &ncomc)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: idword
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: nresvr
    integer,intent(in) :: nresvc
    integer,intent(in) :: ncomr
    integer,intent(in) :: ncomc
    end subroutine daswfr

    !> DAS, write record, character
    subroutine daswrc(handle,recno,recc)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    character(len=*),intent(in) :: recc
    end subroutine daswrc

    !> DAS, write record, double precision
    subroutine daswrd(handle,recno,recd)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    double precision,dimension(128),intent(in) :: recd
    end subroutine daswrd

    !> DAS, write record, integer
    subroutine daswri(handle,recno,reci)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: recno
    integer,dimension(256),intent(in) :: reci
    end subroutine daswri

    !> Double precision arc hyperbolic tangent
    function datanh(x)
    import
    implicit none
    double precision,intent(in) :: x
    double precision :: datanh
    end function datanh

    !> Double precision cube root
    function dcbrt(x)
    import
    implicit none
    double precision,intent(in) :: x
    double precision :: dcbrt
    end function dcbrt

    !> Derivative of cylindrical w.r.t. rectangular
    subroutine dcyldr(x,y,z,jacobi)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine dcyldr

    !> Decode a character string
    subroutine dechar(string,number)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(out) :: number
    end subroutine dechar

    !> Delete a file
    subroutine delfil(filnam)
    import
    implicit none
    character(len=*),intent(in) :: filnam
    end subroutine delfil

    !> Delta ET, ET - UTC
    subroutine deltet(epoch,eptype,delta)
    import
    implicit none
    double precision,intent(in) :: epoch
    character(len=*),intent(in) :: eptype
    double precision,intent(out) :: delta
    end subroutine deltet

    !> Determinant of a double precision 3x3 matrix
    function det(m1)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision :: det
    end function det

    !> Derivative of geodetic w.r.t. rectangular
    subroutine dgeodr(x,y,z,re,f,jacobi)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine dgeodr

    !> Time derivative of half angle
    function dhfa(state,bodyr)
    import
    implicit none
    double precision,dimension(6),intent(in) :: state
    double precision,intent(in) :: bodyr
    double precision :: dhfa
    end function dhfa

    !> Diagonalize symmetric 2x2 matrix
    subroutine diags2(symmat,diag,rotate)
    import
    implicit none
    double precision,dimension(2,2),intent(in) :: symmat
    double precision,dimension(2,2),intent(out) :: diag
    double precision,dimension(2,2),intent(out) :: rotate
    end subroutine diags2

    !> Difference of two character sets
    subroutine diffc(a,b,c)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: a
    character(len=*),dimension(-5:*),intent(in) :: b
    character(len=*),dimension(-5:*),intent(out) :: c
    end subroutine diffc

    !> Difference of two double precision sets
    subroutine diffd(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine diffd

    !> Difference of two integer sets
    subroutine diffi(a,b,c)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: a
    integer,dimension(-5:*),intent(in) :: b
    integer,dimension(-5:*),intent(out) :: c
    end subroutine diffi

    !> DLA, begin backward search
    subroutine dlabbs(handle,descr,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(out) :: descr
    logical,intent(out) :: found
    end subroutine dlabbs

    !> DLA, begin forward search
    subroutine dlabfs(handle,descr,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(out) :: descr
    logical,intent(out) :: found
    end subroutine dlabfs

    !> DLA, begin new segment
    subroutine dlabns(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dlabns

    !> DLA, end new segment
    subroutine dlaens(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine dlaens

    !> DLA, find next segment
    subroutine dlafns(handle,descr,nxtdsc,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: descr
    integer,dimension(*),intent(out) :: nxtdsc
    logical,intent(out) :: found
    end subroutine dlafns

    !> DLA, find previous segment
    subroutine dlafps(handle,descr,prvdsc,found)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: descr
    integer,dimension(*),intent(out) :: prvdsc
    logical,intent(out) :: found
    end subroutine dlafps

    !> DLA, open new file
    subroutine dlaopn(fname,ftype,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    character(len=*),intent(in) :: ftype
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine dlaopn

    !> DLA, same segment?
    function dlassg(han1,han2,dsc1,dsc2)
    import
    implicit none
    integer,intent(in) :: han1
    integer,intent(in) :: han2
    integer,dimension(8),intent(in) :: dsc1
    integer,dimension(8),intent(in) :: dsc2
    logical :: dlassg
    end function dlassg

    !> Derivative of latitudinal w.r.t. rectangular
    subroutine dlatdr(x,y,z,jacobi)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine dlatdr

    !> Derivative of near point
    subroutine dnearp(state,a,b,c,dnear,dalt,found)
    import
    implicit none
    double precision,dimension(6),intent(in) :: state
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(6),intent(out) :: dnear
    double precision,dimension(2),intent(out) :: dalt
    logical,intent(out) :: found
    end subroutine dnearp

    !> D.p. number to hexadecimal string
    subroutine dp2hx(number,string,length)
    import
    implicit none
    double precision,intent(in) :: number
    character(len=*),intent(out) :: string
    integer,intent(out) :: length
    end subroutine dp2hx

    !> Format a double precision number
    subroutine dpfmt(x,pictur,str)
    import
    implicit none
    double precision,intent(in) :: x
    character(len=*),intent(in) :: pictur
    character(len=*),intent(out) :: str
    end subroutine dpfmt

    !> Derivative of planetographic w.r.t. rectangular
    subroutine dpgrdr(body,x,y,z,re,f,jacobi)
    import
    implicit none
    character(len=*),intent(in) :: body
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine dpgrdr

    !> Degrees per radian
    function dpr()
    import
    implicit none
    double precision :: dpr
    end function dpr

    !> Propagate a two line element set for deep space
    subroutine dpspce(time,geophs,elems,state)
    import
    implicit none
    double precision,intent(in) :: time
    double precision,dimension(8),intent(in) :: geophs
    double precision,dimension(10),intent(in) :: elems
    double precision,dimension(6),intent(out) :: state
    end subroutine dpspce

    !> Double Precision Number to Character
    subroutine dpstr(x,sigdig,string)
    import
    implicit none
    double precision,intent(in) :: x
    integer,intent(in) :: sigdig
    character(len=*),intent(out) :: string
    end subroutine dpstr

    !> Double Precision Number to Character
    subroutine dpstrf(x,sigdig,format,string)
    import
    implicit none
    double precision,intent(in) :: x
    integer,intent(in) :: sigdig
    character(len=1),intent(in) :: format
    character(len=*),intent(out) :: string
    end subroutine dpstrf

    !> Derivative of rectangular w.r.t. cylindrical
    subroutine drdcyl(r,long,z,jacobi)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: long
    double precision,intent(in) :: z
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine drdcyl

    !> Derivative of rectangular w.r.t. geodetic
    subroutine drdgeo(long,lat,alt,re,f,jacobi)
    import
    implicit none
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,intent(in) :: alt
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine drdgeo

    !> Derivative of rectangular w.r.t. latitudinal
    subroutine drdlat(r,long,lat,jacobi)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine drdlat

    !> Derivative of rectangular w.r.t. planetographic
    subroutine drdpgr(body,lon,lat,alt,re,f,jacobi)
    import
    implicit none
    character(len=*),intent(in) :: body
    double precision,intent(in) :: lon
    double precision,intent(in) :: lat
    double precision,intent(in) :: alt
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine drdpgr

    !> Derivative of rectangular w.r.t. spherical
    subroutine drdsph(r,colat,long,jacobi)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: colat
    double precision,intent(in) :: long
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine drdsph

    !> Derivative of a rotation matrix
    subroutine drotat(angle,iaxis,dmout)
    import
    implicit none
    double precision,intent(in) :: angle
    integer,intent(in) :: iaxis
    double precision,dimension(3,3),intent(out) :: dmout
    end subroutine drotat

    !> DSK, fetch type 2 bookkeeping data
    subroutine dskb02(handle,dladsc,nv,np,nvxtot,vtxbds,voxsiz,&
        &voxori,vgrext,cgscal,vtxnpl,voxnpt,voxnpl)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(out) :: nv
    integer,intent(out) :: np
    integer,intent(out) :: nvxtot
    double precision,dimension(2,3),intent(out) :: vtxbds
    double precision,intent(out) :: voxsiz
    double precision,dimension(3),intent(out) :: voxori
    integer,dimension(3),intent(out) :: vgrext
    integer,intent(out) :: cgscal
    integer,intent(out) :: vtxnpl
    integer,intent(out) :: voxnpt
    integer,intent(out) :: voxnpl
    end subroutine dskb02

    !> DSK, close file
    subroutine dskcls(handle,optmiz)
    import
    implicit none
    integer,intent(in) :: handle
    logical,intent(in) :: optmiz
    end subroutine dskcls

    !> DSK, fetch d.p. type 2 data
    subroutine dskd02(handle,dladsc,item,start,room,n,values)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(in) :: item
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    double precision,dimension(*),intent(out) :: values
    end subroutine dskd02

    !> DSK, return DSK segment descriptor
    subroutine dskgd(handle,dladsc,dskdsc)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    double precision,dimension(*),intent(out) :: dskdsc
    end subroutine dskgd

    !> DSK, get tolerance
    subroutine dskgtl(keywrd,dpval)
    import
    implicit none
    integer,intent(in) :: keywrd
    double precision,intent(out) :: dpval
    end subroutine dskgtl

    !> DSK, fetch integer type 2 data
    subroutine dski02(handle,dladsc,item,start,room,n,values)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(in) :: item
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    integer,dimension(*),intent(out) :: values
    end subroutine dski02

    !> DSK, make spatial index for type 2 segment
    subroutine dskmi2(nv,vrtces,np,plates,finscl,corscl,worksz,&
        &voxpsz,voxlsz,makvtl,spxisz,work,spaixd,spaixi)
    import
    implicit none
    integer,intent(in) :: spxisz
    integer,intent(in) :: worksz
    integer,intent(in) :: nv
    double precision,dimension(3,*),intent(in) :: vrtces
    integer,intent(in) :: np
    integer,dimension(3,*),intent(in) :: plates
    double precision,intent(in) :: finscl
    integer,intent(in) :: corscl
    integer,intent(in) :: voxpsz
    integer,intent(in) :: voxlsz
    logical,intent(in) :: makvtl
    integer,dimension(2,worksz),intent(in) :: work
    double precision,dimension(10),intent(in) :: spaixd
    integer,dimension(spxisz),intent(in) :: spaixi
    end subroutine dskmi2

    !> DSK, type 2, compute normal vector for plate
    subroutine dskn02(handle,dladsc,plid,normal)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(in) :: plid
    double precision,dimension(3),intent(out) :: normal
    end subroutine dskn02

    !> DSK, get object IDs
    subroutine dskobj(dsk,bodids)
    import
    implicit none
    character(len=*),intent(in) :: dsk
    integer,dimension(-5:*),intent(inout) :: bodids
    end subroutine dskobj

    !> DSK, open new file
    subroutine dskopn(fname,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine dskopn

    !> DSK, fetch type 2 plate data
    subroutine dskp02(handle,dladsc,start,room,n,plates)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    integer,dimension(3,*),intent(out) :: plates
    end subroutine dskp02

    !> DSK, determine range bounds for plate set
    subroutine dskrb2(nv,vrtces,np,plates,corsys,corpar,mncor3,&
        &mxcor3)
    import
    implicit none
    integer,intent(in) :: nv
    double precision,dimension(3,*),intent(in) :: vrtces
    integer,intent(in) :: np
    integer,dimension(3,*),intent(in) :: plates
    integer,intent(in) :: corsys
    double precision,dimension(*),intent(in) :: corpar
    double precision,intent(out) :: mncor3
    double precision,intent(out) :: mxcor3
    end subroutine dskrb2

    !> DSK, get surface IDs for body
    subroutine dsksrf(dsk,bodyid,srfids)
    import
    implicit none
    character(len=*),intent(in) :: dsk
    integer,intent(in) :: bodyid
    integer,dimension(-5:*),intent(inout) :: srfids
    end subroutine dsksrf

    !> DSK, set tolerance
    subroutine dskstl(keywrd,dpval)
    import
    implicit none
    integer,intent(in) :: keywrd
    double precision,intent(in) :: dpval
    end subroutine dskstl

    ! subroutine dsktol(keywrd,dpval)
    ! import
    ! implicit none
    ! integer,intent(in) :: keywrd
    ! double precision,intent(inout) :: dpval
    ! end subroutine dsktol

    !> DSK, fetch type 2 vertex data
    subroutine dskv02(handle,dladsc,start,room,n,vrtces)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    double precision,dimension(3,*),intent(out) :: vrtces
    end subroutine dskv02

    !> DSK, write type 2 segment
    subroutine dskw02(handle,center,surfid,dclass,frame,corsys,&
        &corpar,mncor1,mxcor1,mncor2,mxcor2,mncor3,mxcor3,first,last,nv,&
        &vrtces,np,plates,spaixd,spaixi)
    import
    implicit none
    integer,intent(in) :: np
    integer,intent(in) :: nv
    integer,intent(in) :: handle
    integer,intent(in) :: center
    integer,intent(in) :: surfid
    integer,intent(in) :: dclass
    character(len=*),intent(in) :: frame
    integer,intent(in) :: corsys
    double precision,dimension(*),intent(in) :: corpar
    double precision,intent(in) :: mncor1
    double precision,intent(in) :: mxcor1
    double precision,intent(in) :: mncor2
    double precision,intent(in) :: mxcor2
    double precision,intent(in) :: mncor3
    double precision,intent(in) :: mxcor3
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    double precision,dimension(3,nv),intent(in) :: vrtces
    integer,dimension(3,np),intent(in) :: plates
    double precision,dimension(*),intent(in) :: spaixd
    integer,dimension(*),intent(in) :: spaixi
    end subroutine dskw02

    !> DSK, ray-surface intercept, type 2
    subroutine dskx02(handle,dladsc,vertex,raydir,plid,xpt,found&
        &)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    double precision,dimension(3),intent(in) :: vertex
    double precision,dimension(3),intent(in) :: raydir
    integer,intent(out) :: plid
    double precision,dimension(3),intent(out) :: xpt
    logical,intent(out) :: found
    end subroutine dskx02

    !> DSK, ray-surface intercept with source information
    subroutine dskxsi(pri,target,nsurf,srflst,et,fixref,vertex,&
        &raydir,maxd,maxi,xpt,handle,dladsc,dskdsc,dc,ic,found)
    import
    implicit none
    logical,intent(in) :: pri
    character(len=*),intent(in) :: target
    integer,intent(in) :: nsurf
    integer,dimension(*),intent(in) :: srflst
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    double precision,dimension(3),intent(in) :: vertex
    double precision,dimension(3),intent(in) :: raydir
    integer,intent(in) :: maxd
    integer,intent(in) :: maxi
    double precision,dimension(3),intent(out) :: xpt
    integer,intent(out) :: handle
    integer,dimension(*),intent(out) :: dladsc
    double precision,dimension(*),intent(out) :: dskdsc
    double precision,dimension(*),intent(out) :: dc
    integer,dimension(*),intent(out) :: ic
    logical,intent(out) :: found
    end subroutine dskxsi

    !> DSK, ray-surface intercept, vectorized
    subroutine dskxv(pri,target,nsurf,srflst,et,fixref,nrays,&
        &vtxarr,dirarr,xptarr,fndarr)
    import
    implicit none
    logical,intent(in) :: pri
    character(len=*),intent(in) :: target
    integer,intent(in) :: nsurf
    integer,dimension(*),intent(in) :: srflst
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    integer,intent(in) :: nrays
    double precision,dimension(3,*),intent(in) :: vtxarr
    double precision,dimension(3,*),intent(in) :: dirarr
    double precision,dimension(3,*),intent(out) :: xptarr
    logical,dimension(*),intent(out) :: fndarr
    end subroutine dskxv

    !> DSK, fetch type 2 model size parameters
    subroutine dskz02(handle,dladsc,nv,np)
    import
    implicit none
    integer,intent(in) :: handle
    integer,dimension(*),intent(in) :: dladsc
    integer,intent(out) :: nv
    integer,intent(out) :: np
    end subroutine dskz02

    !> Derivative of spherical w.r.t. rectangular
    subroutine dsphdr(x,y,z,jacobi)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,dimension(3,3),intent(out) :: jacobi
    end subroutine dsphdr

    !> Data for a kernel pool variable
    subroutine dtpool(name,found,n,type)
    import
    implicit none
    character(len=*),intent(in) :: name
    logical,intent(out) :: found
    integer,intent(out) :: n
    character(len=*),intent(out) :: type
    end subroutine dtpool

    !> Unit Normalized Cross Product and Derivative
    subroutine ducrss(s1,s2,sout)
    import
    implicit none
    double precision,dimension(6),intent(in) :: s1
    double precision,dimension(6),intent(in) :: s2
    double precision,dimension(6),intent(out) :: sout
    end subroutine ducrss

    !> Derivative of Vector cross product
    subroutine dvcrss(s1,s2,sout)
    import
    implicit none
    double precision,dimension(6),intent(in) :: s1
    double precision,dimension(6),intent(in) :: s2
    double precision,dimension(6),intent(out) :: sout
    end subroutine dvcrss

    !> Derivative of Vector Dot Product, 3-D
    function dvdot(s1,s2)
    import
    implicit none
    double precision,dimension(6),intent(in) :: s1
    double precision,dimension(6),intent(in) :: s2
    double precision :: dvdot
    end function dvdot

    !> Derivative and unit vector "V-hat" of a state
    subroutine dvhat(s1,sout)
    import
    implicit none
    double precision,dimension(6),intent(in) :: s1
    double precision,dimension(6),intent(out) :: sout
    end subroutine dvhat

    !> Derivative of vector norm
    function dvnorm(state)
    import
    implicit none
    double precision,dimension(6),intent(in) :: state
    double precision :: dvnorm
    end function dvnorm

    !> Delete a variable from the kernel pool
    subroutine dvpool(name)
    import
    implicit none
    character(len=*),intent(in) :: name
    end subroutine dvpool

    !> Derivative of separation angle
    function dvsep(s1,s2)
    import
    implicit none
    double precision,dimension(6),intent(in) :: s1
    double precision,dimension(6),intent(in) :: s2
    double precision :: dvsep
    end function dvsep

    !> Delete watch from kernel pool
    subroutine dwpool(agent)
    import
    implicit none
    character(len=*),intent(in) :: agent
    end subroutine dwpool

    !> Extract Double Precision Values From A String
    subroutine dxtrct(keywd,maxwds,string,nfound,parsed,values)
    import
    implicit none
    character(len=*),intent(in) :: keywd
    integer,intent(in) :: maxwds
    character(len=*),intent(inout) :: string
    integer,intent(out) :: nfound
    integer,intent(out) :: parsed
    double precision,dimension(*),intent(out) :: values
    end subroutine dxtrct

    !> Ellipsoid Limb
    subroutine edlimb(a,b,c,viewpt,limb)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(in) :: viewpt
    double precision,dimension(9),intent(out) :: limb
    end subroutine edlimb

    !> Ellipsoid normal vector to surface point
    subroutine ednmpt(a,b,c,normal,point)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(in) :: normal
    double precision,dimension(3),intent(out) :: point
    end subroutine ednmpt

    !> Ellipsoid point
    subroutine edpnt(p,a,b,c,ep)
    import
    implicit none
    double precision,dimension(3),intent(in) :: p
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(out) :: ep
    end subroutine edpnt

    !> Ellipsoid terminator
    subroutine edterm(trmtyp,source,target,et,fixref,abcorr,&
        &obsrvr,npts,trgepc,obspos,trmpts)
    import
    implicit none
    integer,intent(in) :: npts
    character(len=*),intent(in) :: trmtyp
    character(len=*),intent(in) :: source
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: obspos
    double precision,dimension(3,npts),intent(out) :: trmpts
    end subroutine edterm

    !> EK, add character data to column
    subroutine ekacec(handle,segno,recno,column,nvals,cvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    character(len=*),dimension(*),intent(in) :: cvals
    logical,intent(in) :: isnull
    end subroutine ekacec

    !> EK, add d.p. data to column
    subroutine ekaced(handle,segno,recno,column,nvals,dvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    double precision,dimension(*),intent(in) :: dvals
    logical,intent(in) :: isnull
    end subroutine ekaced

    !> EK, add integer data to column
    subroutine ekacei(handle,segno,recno,column,nvals,ivals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    integer,dimension(*),intent(in) :: ivals
    logical,intent(in) :: isnull
    end subroutine ekacei

    !> EK, add character column to segment
    subroutine ekaclc(handle,segno,column,cvals,entszs,nlflgs,&
        &rcptrs,wkindx)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    character(len=*),intent(in) :: column
    character(len=*),dimension(*),intent(in) :: cvals
    integer,dimension(*),intent(in) :: entszs
    logical,dimension(*),intent(in) :: nlflgs
    integer,dimension(*),intent(in) :: rcptrs
    integer,dimension(*),intent(inout) :: wkindx
    end subroutine ekaclc

    !> EK, add d.p. column to segment
    subroutine ekacld(handle,segno,column,dvals,entszs,nlflgs,&
        &rcptrs,wkindx)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    character(len=*),intent(in) :: column
    double precision,dimension(*),intent(in) :: dvals
    integer,dimension(*),intent(in) :: entszs
    logical,dimension(*),intent(in) :: nlflgs
    integer,dimension(*),intent(in) :: rcptrs
    integer,dimension(*),intent(inout) :: wkindx
    end subroutine ekacld

    !> EK, add integer column to segment
    subroutine ekacli(handle,segno,column,ivals,entszs,nlflgs,&
        &rcptrs,wkindx)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    character(len=*),intent(in) :: column
    integer,dimension(*),intent(in) :: ivals
    integer,dimension(*),intent(in) :: entszs
    logical,dimension(*),intent(in) :: nlflgs
    integer,dimension(*),intent(in) :: rcptrs
    integer,dimension(*),intent(inout) :: wkindx
    end subroutine ekacli

    !> EK, append record onto segment
    subroutine ekappr(handle,segno,recno)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(out) :: recno
    end subroutine ekappr

    !> EK, start new segment
    subroutine ekbseg(handle,tabnam,ncols,cnames,decls,segno)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: tabnam
    integer,intent(in) :: ncols
    character(len=*),dimension(*),intent(in) :: cnames
    character(len=*),dimension(*),intent(in) :: decls
    integer,intent(out) :: segno
    end subroutine ekbseg

    !> EK, column count
    subroutine ekccnt(table,ccount)
    import
    implicit none
    character(len=*),intent(in) :: table
    integer,intent(out) :: ccount
    end subroutine ekccnt

    !> EK, column info by index
    subroutine ekcii(table,cindex,column,attdsc)
    import
    implicit none
    character(len=*),intent(in) :: table
    integer,intent(in) :: cindex
    character(len=*),intent(out) :: column
    integer,dimension(6),intent(out) :: attdsc
    end subroutine ekcii

    !> EK, close file
    subroutine ekcls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine ekcls

    !> EK, delete record from segment
    subroutine ekdelr(handle,segno,recno)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    end subroutine ekdelr

    !> EK, finish fast write
    subroutine ekffld(handle,segno,rcptrs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,dimension(*),intent(in) :: rcptrs
    end subroutine ekffld

    !> EK, find data
    subroutine ekfind(query,nmrows,error,errmsg)
    import
    implicit none
    character(len=*),intent(in) :: query
    integer,intent(out) :: nmrows
    logical,intent(out) :: error
    character(len=*),intent(out) :: errmsg
    end subroutine ekfind

    !> EK, get event data, character
    subroutine ekgc(selidx,row,elment,cdata,null,found)
    import
    implicit none
    integer,intent(in) :: selidx
    integer,intent(in) :: row
    integer,intent(in) :: elment
    character(len=*),intent(out) :: cdata
    logical,intent(out) :: null
    logical,intent(out) :: found
    end subroutine ekgc

    !> EK, get event data, double precision
    subroutine ekgd(selidx,row,elment,ddata,null,found)
    import
    implicit none
    integer,intent(in) :: selidx
    integer,intent(in) :: row
    integer,intent(in) :: elment
    double precision,intent(out) :: ddata
    logical,intent(out) :: null
    logical,intent(out) :: found
    end subroutine ekgd

    !> EK, get event data, integer
    subroutine ekgi(selidx,row,elment,idata,null,found)
    import
    implicit none
    integer,intent(in) :: selidx
    integer,intent(in) :: row
    integer,intent(in) :: elment
    integer,intent(out) :: idata
    logical,intent(out) :: null
    logical,intent(out) :: found
    end subroutine ekgi

    !> EK, initialize segment for fast write
    subroutine ekifld(handle,tabnam,ncols,nrows,cnames,decls,&
        &segno,rcptrs)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: tabnam
    integer,intent(in) :: ncols
    integer,intent(in) :: nrows
    character(len=*),dimension(*),intent(in) :: cnames
    character(len=*),dimension(*),intent(in) :: decls
    integer,intent(out) :: segno
    integer,dimension(*),intent(out) :: rcptrs
    end subroutine ekifld

    !> EK, insert record into segment
    subroutine ekinsr(handle,segno,recno)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    end subroutine ekinsr

    !> EK, load event file
    subroutine eklef(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine eklef

    !> EK, get number of elements in column entry
    subroutine eknelt(selidx,row,nelt)
    import
    implicit none
    integer,intent(in) :: selidx
    integer,intent(in) :: row
    integer,intent(out) :: nelt
    end subroutine eknelt

    !> EK, number of segments in file
    function eknseg(handle)
    import
    implicit none
    integer,intent(in) :: handle
    integer :: eknseg
    end function eknseg

    !> EK, return number of loaded tables
    subroutine ekntab(n)
    import
    implicit none
    integer,intent(out) :: n
    end subroutine ekntab

    !> EK, open new file
    subroutine ekopn(fname,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine ekopn

    !> EK, open file for reading
    subroutine ekopr(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine ekopr

    !> EK, open scratch file
    subroutine ekops(handle)
    import
    implicit none
    integer,intent(out) :: handle
    end subroutine ekops

    !> EK, open file for writing
    subroutine ekopw(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine ekopw

    !> EK, parse SELECT clause
    subroutine ekpsel(query,n,xbegs,xends,xtypes,xclass,tabs,&
        &cols,error,errmsg)
    import
    implicit none
    character(len=*),intent(in) :: query
    integer,intent(out) :: n
    integer,dimension(*),intent(out) :: xbegs
    integer,dimension(*),intent(out) :: xends
    character(len=*),dimension(*),intent(out) :: xtypes
    character(len=*),dimension(*),intent(out) :: xclass
    character(len=*),dimension(*),intent(out) :: tabs
    character(len=*),dimension(*),intent(out) :: cols
    logical,intent(out) :: error
    character(len=*),intent(out) :: errmsg
    end subroutine ekpsel

    !> EK, read column entry element, character
    subroutine ekrcec(handle,segno,recno,column,nvals,cvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(out) :: nvals
    character(len=*),dimension(*),intent(out) :: cvals
    logical,intent(out) :: isnull
    end subroutine ekrcec

    !> EK, read column entry element, d.p.
    subroutine ekrced(handle,segno,recno,column,nvals,dvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(out) :: nvals
    double precision,dimension(*),intent(out) :: dvals
    logical,intent(out) :: isnull
    end subroutine ekrced

    !> EK, read column entry element, integer
    subroutine ekrcei(handle,segno,recno,column,nvals,ivals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(out) :: nvals
    integer,dimension(*),intent(out) :: ivals
    logical,intent(out) :: isnull
    end subroutine ekrcei

    !> EK, return shadowing status
    subroutine ekshdw(handle,isshad)
    import
    implicit none
    integer,intent(in) :: handle
    logical,intent(out) :: isshad
    end subroutine ekshdw

    !> EK, search for events
    subroutine eksrch(eqryi,eqryc,eqryd,nmrows,semerr,errmsg)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: eqryi
    character(len=*),intent(in) :: eqryc
    double precision,dimension(*),intent(in) :: eqryd
    integer,intent(out) :: nmrows
    logical,intent(out) :: semerr
    character(len=*),intent(out) :: errmsg
    end subroutine eksrch

    !> EK, return segment summary
    subroutine ekssum(handle,segno,tabnam,nrows,ncols,cnames,&
        &dtypes,sizes,strlns,indexd,nullok)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    character(len=*),intent(out) :: tabnam
    integer,intent(out) :: nrows
    integer,intent(out) :: ncols
    character(len=*),dimension(*),intent(out) :: cnames
    character(len=*),dimension(*),intent(out) :: dtypes
    integer,dimension(*),intent(out) :: sizes
    integer,dimension(*),intent(out) :: strlns
    logical,dimension(*),intent(out) :: indexd
    logical,dimension(*),intent(out) :: nullok
    end subroutine ekssum

    !> EK, return name of loaded table
    subroutine ektnam(n,table)
    import
    implicit none
    integer,intent(in) :: n
    character(len=*),intent(out) :: table
    end subroutine ektnam

    !> EK, update character column entry
    subroutine ekucec(handle,segno,recno,column,nvals,cvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    character(len=*),dimension(*),intent(in) :: cvals
    logical,intent(in) :: isnull
    end subroutine ekucec

    !> EK, update d.p. column entry
    subroutine ekuced(handle,segno,recno,column,nvals,dvals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    double precision,dimension(*),intent(in) :: dvals
    logical,intent(in) :: isnull
    end subroutine ekuced

    !> EK, update integer column entry
    subroutine ekucei(handle,segno,recno,column,nvals,ivals,&
        &isnull)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: segno
    integer,intent(in) :: recno
    character(len=*),intent(in) :: column
    integer,intent(in) :: nvals
    integer,dimension(*),intent(in) :: ivals
    logical,intent(in) :: isnull
    end subroutine ekucei

    !> EK, unload event file
    subroutine ekuef(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine ekuef

    !> Ellipse to center and generating vectors
    subroutine el2cgv(ellips,center,smajor,sminor)
    import
    implicit none
    double precision,dimension(9),intent(in) :: ellips
    double precision,dimension(3),intent(out) :: center
    double precision,dimension(3),intent(out) :: smajor
    double precision,dimension(3),intent(out) :: sminor
    end subroutine el2cgv

    !> Element of a character set
    function elemc(item,a)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),dimension(-5:*),intent(in) :: a
    logical :: elemc
    end function elemc

    !> Element of a double precision set
    function elemd(item,a)
    import
    implicit none
    double precision,intent(in) :: item
    double precision,dimension(-5:*),intent(in) :: a
    logical :: elemd
    end function elemd

    !> Element of an integer set
    function elemi(item,a)
    import
    implicit none
    integer,intent(in) :: item
    integer,dimension(-5:*),intent(in) :: a
    logical :: elemi
    end function elemi

    !> Elliptic time of flight
    subroutine elltof(ma,ecc,e)
    import
    implicit none
    double precision,intent(in) :: ma
    double precision,intent(in) :: ecc
    double precision,intent(out) :: e
    end subroutine elltof

    !> Encode a character string
    subroutine enchar(number,string)
    import
    implicit none
    integer,intent(in) :: number
    character(len=*),intent(out) :: string
    end subroutine enchar

    !> Equivalent characters
    function eqchr(a,b)
    import
    implicit none
    character(len=1),intent(in) :: a
    character(len=1),intent(in) :: b
    logical :: eqchr
    end function eqchr

    !> Equinoctial Elements to position and velocity
    subroutine eqncpv(et,epoch,eqel,rapol,decpol,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,intent(in) :: epoch
    double precision,dimension(9),intent(in) :: eqel
    double precision,intent(in) :: rapol
    double precision,intent(in) :: decpol
    double precision,dimension(6),intent(out) :: state
    end subroutine eqncpv

    !> Equivalent strings
    function eqstr(a,b)
    import
    implicit none
    character(len=*),intent(in) :: a
    character(len=*),intent(in) :: b
    logical :: eqstr
    end function eqstr

    !> Get/Set Default Error Action
    subroutine erract(op,action)
    import
    implicit none
    character(len=*),intent(in) :: op
    character(len=*),intent(inout) :: action
    end subroutine erract

    !> Insert String into Error Message Text
    subroutine errch(marker,string)
    import
    implicit none
    character(len=*),intent(in) :: marker
    character(len=*),intent(in) :: string
    end subroutine errch

    !> Insert D.P. Number into Error Message Text
    subroutine errdp(marker,dpnum)
    import
    implicit none
    character(len=*),intent(in) :: marker
    double precision,intent(in) :: dpnum
    end subroutine errdp

    !> Insert filename into long error message text
    subroutine errfnm(marker,unit)
    import
    implicit none
    character(len=*),intent(in) :: marker
    integer,intent(in) :: unit
    end subroutine errfnm

    !> Insert DAF/DAS file name into long error message
    subroutine errhan(marker,handle)
    import
    implicit none
    character(len=*),intent(in) :: marker
    integer,intent(in) :: handle
    end subroutine errhan

    !> Insert Integer into Error Message Text
    subroutine errint(marker,integr)
    import
    implicit none
    character(len=*),intent(in) :: marker
    integer,intent(in) :: integr
    end subroutine errint

    !> Get/Set Error Output Items
    subroutine errprt(op,list)
    import
    implicit none
    character(len=*),intent(in) :: op
    character(len=*),intent(inout) :: list
    end subroutine errprt

    !> Equivalence search, character
    function esrchc(value,ndim,array)
    import
    implicit none
    character(len=*),intent(in) :: value
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(in) :: array
    integer :: esrchc
    end function esrchc

    !> ET to Local Solar Time
    subroutine et2lst(et,body,long,type,hr,mn,sc,time,ampm)
    import
    implicit none
    double precision,intent(in) :: et
    integer,intent(in) :: body
    double precision,intent(in) :: long
    character(len=*),intent(in) :: type
    integer,intent(out) :: hr
    integer,intent(out) :: mn
    integer,intent(out) :: sc
    character(len=*),intent(out) :: time
    character(len=*),intent(out) :: ampm
    end subroutine et2lst

    !> Ephemeris Time to UTC
    subroutine et2utc(et,format,prec,utcstr)
    import
    implicit none
    double precision,intent(in) :: et
    character(len=*),intent(in) :: format
    integer,intent(in) :: prec
    character(len=*),intent(out) :: utcstr
    end subroutine et2utc

    !> Convert ET to Calendar format
    subroutine etcal(et,string)
    import
    implicit none
    double precision,intent(in) :: et
    character(len=*),intent(out) :: string
    end subroutine etcal

    !> Euler angles to matrix
    subroutine eul2m(angle3,angle2,angle1,axis3,axis2,axis1,r)
    import
    implicit none
    double precision,intent(in) :: angle3
    double precision,intent(in) :: angle2
    double precision,intent(in) :: angle1
    integer,intent(in) :: axis3
    integer,intent(in) :: axis2
    integer,intent(in) :: axis1
    double precision,dimension(3,3),intent(out) :: r
    end subroutine eul2m

    !> Euler angles and derivative to transformation
    subroutine eul2xf(eulang,axisa,axisb,axisc,xform)
    import
    implicit none
    double precision,dimension(6),intent(in) :: eulang
    integer,intent(in) :: axisa
    integer,intent(in) :: axisb
    integer,intent(in) :: axisc
    double precision,dimension(6,6),intent(out) :: xform
    end subroutine eul2xf

    !> Evaluate "two-line" element data
    subroutine ev2lin(et,geophs,elems,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: geophs
    double precision,dimension(*),intent(in) :: elems
    double precision,dimension(*),intent(out) :: state
    end subroutine ev2lin

    !> Is an integer even?
    function even(i)
    import
    implicit none
    integer,intent(in) :: i
    logical :: even
    end function even

    !> Round to exact value
    function exact(number,value,tol)
    import
    implicit none
    double precision,intent(in) :: number
    double precision,intent(in) :: value
    double precision,intent(in) :: tol
    double precision :: exact
    end function exact

    !> Report an excess of elements in a cell
    subroutine excess(number,struct)
    import
    implicit none
    integer,intent(in) :: number
    character(len=*),intent(in) :: struct
    end subroutine excess

    !> Does the file exist?
    function exists(file)
    import
    implicit none
    character(len=*),intent(in) :: file
    logical :: exists
    end function exists

    !> Get Explanation for Short Error Message
    subroutine expln(msg,expl)
    import
    implicit none
    character(len=*),intent(in) :: msg
    character(len=*),intent(out) :: expl
    end subroutine expln

    !> Confirm the existence of a pooled kernel variable
    subroutine expool(name,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    logical,intent(out) :: found
    end subroutine expool

    !> Error Status Indicator
    function failed()
    import
    implicit none
    logical :: failed
    end function failed

    !> Fetch from a character set
    function fetchc(nth,set)
    import
    implicit none
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: set
    integer :: fetchc
    end function fetchc

    !> Fetch from a DP set
    function fetchd(nth,set)
    import
    implicit none
    integer,intent(in) :: nth
    double precision,dimension(-5:*),intent(in) :: set
    integer :: fetchd
    end function fetchd

    !> Fetch from an integer set
    function fetchi(nth,set)
    import
    implicit none
    integer,intent(in) :: nth
    integer,dimension(-5:*),intent(in) :: set
    integer :: fetchi
    end function fetchi

    !> Fill a character array
    subroutine fillc(value,ndim,array)
    import
    implicit none
    character(len=*),intent(in) :: value
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(out) :: array
    end subroutine fillc

    !> Fill a double precision array
    subroutine filld(value,ndim,array)
    import
    implicit none
    double precision,intent(in) :: value
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(out) :: array
    end subroutine filld

    !> Fill an integer array
    subroutine filli(value,ndim,array)
    import
    implicit none
    integer,intent(in) :: value
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: array
    end subroutine filli

    !> Map name of open file to its logical unit.
    subroutine fn2lun(filnam,lunit)
    import
    implicit none
    character(len=*),intent(in) :: filnam
    integer,intent(out) :: lunit
    end subroutine fn2lun

    !> Find the next word after an index
    subroutine fndnwd(string,start,b,e)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: start
    integer,intent(out) :: b
    integer,intent(out) :: e
    end subroutine fndnwd

    !> Is ray in FOV at time?
    subroutine fovray(inst,raydir,rframe,abcorr,obsrvr,et,visibl&
        &)
    import
    implicit none
    character(len=*),intent(in) :: inst
    double precision,dimension(3),intent(in) :: raydir
    character(len=*),intent(in) :: rframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: et
    logical,intent(out) :: visibl
    end subroutine fovray

    !> Is target in FOV at time?
    subroutine fovtrg(inst,target,tshape,tframe,abcorr,obsrvr,et&
        &,visibl)
    import
    implicit none
    character(len=*),intent(in) :: inst
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: tshape
    character(len=*),intent(in) :: tframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: et
    logical,intent(out) :: visibl
    end subroutine fovtrg

    !> Build a right handed coordinate frame
    subroutine frame(x,y,z)
    import
    implicit none
    double precision,dimension(3),intent(inout) :: x
    double precision,dimension(3),intent(out) :: y
    double precision,dimension(3),intent(out) :: z
    end subroutine frame

    !> FRame INFOrmation
    subroutine frinfo(frcode,cent,class,clssid,found)
    import
    implicit none
    integer,intent(in) :: frcode
    integer,intent(out) :: cent
    integer,intent(out) :: class
    integer,intent(out) :: clssid
    logical,intent(out) :: found
    end subroutine frinfo

    !> Frame Change
    subroutine frmchg(frame1,frame2,et,xform)
    import
    implicit none
    integer,intent(in) :: frame1
    integer,intent(in) :: frame2
    double precision,intent(in) :: et
    double precision,dimension(6,6),intent(out) :: xform
    end subroutine frmchg

    !> Frame get transformation
    subroutine frmget(infrm,et,xform,outfrm,found)
    import
    implicit none
    integer,intent(in) :: infrm
    double precision,intent(in) :: et
    double precision,dimension(6,6),intent(out) :: xform
    integer,intent(out) :: outfrm
    logical,intent(out) :: found
    end subroutine frmget

    !> FRaMe id to frame NAMe
    subroutine frmnam(frcode,frname)
    import
    implicit none
    integer,intent(in) :: frcode
    character(len=*),intent(out) :: frname
    end subroutine frmnam

    !> First non-blank character
    function frstnb(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: frstnb
    end function frstnb

    !> First non-printable character
    function frstnp(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: frstnp
    end function frstnp

    !> First printable character
    function frstpc(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: frstpc
    end function frstpc

    !> Furnish a program with SPICE kernels
    subroutine furnsh(file)
    import
    implicit none
    character(len=*),intent(in) :: file
    end subroutine furnsh

    !> Greatest Common Divisor
    function gcd(a,b)
    import
    implicit none
    integer,intent(in) :: a
    integer,intent(in) :: b
    integer :: gcd
    end function gcd

    !> Get character data from the kernel pool
    subroutine gcpool(name,start,room,n,cvals,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: cvals
    logical,intent(out) :: found
    end subroutine gcpool

    !> Get d.p. values from the kernel pool
    subroutine gdpool(name,start,room,n,values,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    double precision,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine gdpool

    !> Geodetic to rectangular coordinates
    subroutine georec(long,lat,alt,re,f,rectan)
    import
    implicit none
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,intent(in) :: alt
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3),intent(out) :: rectan
    end subroutine georec

    !> Get Error Response Action
    subroutine getact(action)
    import
    implicit none
    integer,intent(out) :: action
    end subroutine getact

    !> Get the components from two-line elements
    subroutine getelm(frstyr,lines,epoch,elems)
    import
    implicit none
    integer,intent(in) :: frstyr
    character(len=*),dimension(2),intent(in) :: lines
    double precision,intent(out) :: epoch
    double precision,dimension(*),intent(out) :: elems
    end subroutine getelm

    !> Get instrument FOV parameters
    subroutine getfov(instid,room,shape,frame,bsight,n,bounds)
    import
    implicit none
    integer,intent(in) :: instid
    integer,intent(in) :: room
    character(len=*),intent(out) :: shape
    character(len=*),intent(out) :: frame
    double precision,dimension(3),intent(out) :: bsight
    integer,intent(out) :: n
    double precision,dimension(3,*),intent(out) :: bounds
    end subroutine getfov

    !> Get Long Error Message
    subroutine getlms(msg)
    import
    implicit none
    character(len=*),intent(out) :: msg
    end subroutine getlms

    !> Get a free logical unit
    subroutine getlun(unit)
    import
    implicit none
    integer,intent(out) :: unit
    end subroutine getlun

    !> Get Error Message
    subroutine getmsg(option,msg)
    import
    implicit none
    character(len=*),intent(in) :: option
    character(len=*),intent(out) :: msg
    end subroutine getmsg

    !> Get Short Error Message
    subroutine getsms(msg)
    import
    implicit none
    character(len=*),intent(out) :: msg
    end subroutine getsms

    !> GF, default bailout function
    function gfbail()
    import
    implicit none
    logical :: gfbail
    end function gfbail

    !> GF, distance search
    subroutine gfdist(target,abcorr,obsrvr,relate,refval,adjust,&
        &step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfdist

    !> GF, Geometric event finder
    subroutine gfevnt(udstep,udrefn,gquant,qnpars,qpnams,qcpars,&
        &qdpars,qipars,qlpars,op,refval,tol,adjust,cnfine,rpt,udrepi,udrepu&
        &,udrepf,mw,nw,work,bail,udbail,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    external udstep
    external udrefn
    character(len=*),intent(in) :: gquant
    integer,intent(in) :: qnpars
    character(len=*),dimension(*),intent(in) :: qpnams
    character(len=*),dimension(*),intent(in) :: qcpars
    double precision,dimension(*),intent(in) :: qdpars
    integer,dimension(*),intent(in) :: qipars
    logical,dimension(*),intent(in) :: qlpars
    character(len=*),intent(in) :: op
    double precision,intent(in) :: refval
    double precision,intent(in) :: tol
    double precision,intent(in) :: adjust
    double precision,dimension(-5:*),intent(in) :: cnfine
    logical,intent(in) :: rpt
    external udrepi
    external udrepu
    external udrepf
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    logical,intent(in) :: bail
    external udbail
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gfevnt

    !> GF, is target in FOV?
    subroutine gffove(inst,tshape,raydir,target,tframe,abcorr,&
        &obsrvr,tol,udstep,udrefn,rpt,udrepi,udrepu,udrepf,bail,udbail,&
        &cnfine,result)
    import
    implicit none
    character(len=*),intent(in) :: inst
    character(len=*),intent(in) :: tshape
    double precision,dimension(3),intent(in) :: raydir
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: tframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: tol
    external udstep
    external udrefn
    logical,intent(in) :: rpt
    external udrepi
    external udrepu
    external udrepf
    logical,intent(in) :: bail
    external udbail
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gffove

    !> GF, illumination angle search
    subroutine gfilum(method,angtyp,target,illmn,fixref,abcorr,&
        &obsrvr,spoint,relate,refval,adjust,step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: angtyp
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: illmn
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: spoint
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfilum

    !> GF, occultation event
    subroutine gfocce(occtyp,front,fshape,fframe,back,bshape,&
        &bframe,abcorr,obsrvr,tol,udstep,udrefn,rpt,udrepi,udrepu,udrepf,&
        &bail,udbail,cnfine,result)
    import
    implicit none
    character(len=*),intent(in) :: occtyp
    character(len=*),intent(in) :: front
    character(len=*),intent(in) :: fshape
    character(len=*),intent(in) :: fframe
    character(len=*),intent(in) :: back
    character(len=*),intent(in) :: bshape
    character(len=*),intent(in) :: bframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: tol
    external udstep
    external udrefn
    logical,intent(in) :: rpt
    external udrepi
    external udrepu
    external udrepf
    logical,intent(in) :: bail
    external udbail
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gfocce

    !> GF, find occultation
    subroutine gfoclt(occtyp,front,fshape,fframe,back,bshape,&
        &bframe,abcorr,obsrvr,step,cnfine,result)
    import
    implicit none
    character(len=*),intent(in) :: occtyp
    character(len=*),intent(in) :: front
    character(len=*),intent(in) :: fshape
    character(len=*),intent(in) :: fframe
    character(len=*),intent(in) :: back
    character(len=*),intent(in) :: bshape
    character(len=*),intent(in) :: bframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gfoclt

    !> GF, phase angle search
    subroutine gfpa(target,illmn,abcorr,obsrvr,relate,refval,&
        &adjust,step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: illmn
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfpa

    !> GF, observer-target vector coordinate search
    subroutine gfposc(target,frame,abcorr,obsrvr,crdsys,coord,&
        &relate,refval,adjust,step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: frame
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: crdsys
    character(len=*),intent(in) :: coord
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfposc

    !> GF, default refinement estimator
    subroutine gfrefn(t1,t2,s1,s2,t)
    import
    implicit none
    double precision,intent(in) :: t1
    double precision,intent(in) :: t2
    logical,intent(in) :: s1
    logical,intent(in) :: s2
    double precision,intent(out) :: t
    end subroutine gfrefn

    !> GF, progress report finalization
    subroutine gfrepf()
    import
    implicit none
    end subroutine gfrepf

    !> GF, progress report initialization
    subroutine gfrepi(window,begmss,endmss)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: window
    character(len=*),intent(in) :: begmss
    character(len=*),intent(in) :: endmss
    end subroutine gfrepi

    !> GF, progress report update
    subroutine gfrepu(ivbeg,ivend,time)
    import
    implicit none
    double precision,intent(in) :: ivbeg
    double precision,intent(in) :: ivend
    double precision,intent(in) :: time
    end subroutine gfrepu

    !> GF, is ray in FOV?
    subroutine gfrfov(inst,raydir,rframe,abcorr,obsrvr,step,&
        &cnfine,result)
    import
    implicit none
    character(len=*),intent(in) :: inst
    double precision,dimension(3),intent(in) :: raydir
    character(len=*),intent(in) :: rframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gfrfov

    !> GF, range rate search
    subroutine gfrr(target,abcorr,obsrvr,relate,refval,adjust,&
        &step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfrr

    !> GF, angular separation search
    subroutine gfsep(targ1,shape1,frame1,targ2,shape2,frame2,&
        &abcorr,obsrvr,relate,refval,adjust,step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: targ1
    character(len=*),intent(in) :: shape1
    character(len=*),intent(in) :: frame1
    character(len=*),intent(in) :: targ2
    character(len=*),intent(in) :: shape2
    character(len=*),intent(in) :: frame2
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfsep

    !> GF, surface intercept vector coordinate search
    subroutine gfsntc(target,fixref,method,abcorr,obsrvr,dref,&
        &dvec,crdsys,coord,relate,refval,adjust,step,cnfine,mw,nw,work,&
        &result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: dref
    double precision,dimension(3),intent(in) :: dvec
    character(len=*),intent(in) :: crdsys
    character(len=*),intent(in) :: coord
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfsntc

    !> Geometry finder set step size
    subroutine gfsstp(step)
    import
    implicit none
    double precision,intent(in) :: step
    end subroutine gfsstp

    !> GF, step size
    subroutine gfstep(time,step)
    import
    implicit none
    double precision,intent(in) :: time
    double precision,intent(out) :: step
    end subroutine gfstep

    !> GF, set a tolerance value for GF
    subroutine gfstol(value)
    import
    implicit none
    double precision,intent(in) :: value
    end subroutine gfstol

    !> GF, subpoint vector coordinate search
    subroutine gfsubc(target,fixref,method,abcorr,obsrvr,crdsys,&
        &coord,relate,refval,adjust,step,cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: crdsys
    character(len=*),intent(in) :: coord
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(inout) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfsubc

    !> GF, is target in FOV?
    subroutine gftfov(inst,target,tshape,tframe,abcorr,obsrvr,&
        &step,cnfine,result)
    import
    implicit none
    character(len=*),intent(in) :: inst
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: tshape
    character(len=*),intent(in) :: tframe
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine gftfov

    !> GF, user defined boolean
    subroutine gfudb(udfuns,udfunb,step,cnfine,result)
    import
    implicit none
    external udfuns
    external udfunb
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfudb

    !> GF, user defined scalar
    subroutine gfuds(udfuns,udqdec,relate,refval,adjust,step,&
        &cnfine,mw,nw,work,result)
    import
    implicit none
    integer,intent(in) :: nw
    integer,intent(in) :: mw
    external udfuns
    external udqdec
    character(len=*),intent(in) :: relate
    double precision,intent(in) :: refval
    double precision,intent(in) :: adjust
    double precision,intent(in) :: step
    double precision,dimension(-5:*),intent(in) :: cnfine
    double precision,dimension(-5:mw,nw),intent(in) :: work
    double precision,dimension(-5:*),intent(inout) :: result
    end subroutine gfuds

    !> Get integers from the kernel pool
    subroutine gipool(name,start,room,n,ivals,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    integer,dimension(*),intent(out) :: ivals
    logical,intent(out) :: found
    end subroutine gipool

    !> Get names of kernel pool variables
    subroutine gnpool(name,start,room,n,cvals,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: start
    integer,intent(in) :: room
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: cvals
    logical,intent(out) :: found
    end subroutine gnpool

    !> Gregorian to Julian Calendar
    subroutine gr2jul(year,month,day,doy)
    import
    implicit none
    integer,intent(inout) :: year
    integer,intent(inout) :: month
    integer,intent(inout) :: day
    integer,intent(out) :: doy
    end subroutine gr2jul

    !> Half the value of pi
    function halfpi()
    import
    implicit none
    double precision :: halfpi
    end function halfpi

    !> Hermite polynomial interpolation, equal spacing
    subroutine hrmesp(n,first,step,yvals,x,work,f,df)
    import
    implicit none
    integer,intent(in) :: n
    double precision,intent(in) :: first
    double precision,intent(in) :: step
    double precision,dimension(2*n),intent(in) :: yvals
    double precision,intent(in) :: x
    double precision,dimension(2*n,2),intent(inout) :: work
    double precision,intent(out) :: f
    double precision,intent(out) :: df
    end subroutine hrmesp

    !> Hermite polynomial interpolation
    subroutine hrmint(n,xvals,yvals,x,work,f,df)
    import
    implicit none
    integer,intent(in) :: n
    double precision,dimension(n),intent(in) :: xvals
    double precision,dimension(2*n),intent(in) :: yvals
    double precision,intent(in) :: x
    double precision,dimension(2*n,2),intent(inout) :: work
    double precision,intent(out) :: f
    double precision,intent(out) :: df
    end subroutine hrmint

    !> Hexadecimal string to d.p. number
    subroutine hx2dp(string,number,error,errmsg)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,intent(out) :: number
    logical,intent(out) :: error
    character(len=*),intent(out) :: errmsg
    end subroutine hx2dp

    !> Signed hexadecimal string to integer
    subroutine hx2int(string,number,error,errmsg)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(out) :: number
    logical,intent(out) :: error
    character(len=*),intent(out) :: errmsg
    end subroutine hx2int

    !> Hyperbolic time of flight
    subroutine hyptof(ma,ecc,f)
    import
    implicit none
    double precision,intent(in) :: ma
    double precision,intent(in) :: ecc
    double precision,intent(out) :: f
    end subroutine hyptof

    !> Return the 3x3 identity matrix
    subroutine ident(matrix)
    import
    implicit none
    double precision,dimension(3,3),intent(out) :: matrix
    end subroutine ident

    !> Get file architecture and type from ID word
    subroutine idw2at(idword,arch,type)
    import
    implicit none
    character(len=*),intent(in) :: idword
    character(len=*),intent(out) :: arch
    character(len=*),intent(out) :: type
    end subroutine idw2at

    !> Illumination angles
    subroutine illum(target,et,abcorr,obsrvr,spoint,phase,solar,&
        &emissn)
    import
    implicit none
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: spoint
    double precision,intent(out) :: phase
    double precision,intent(out) :: solar
    double precision,intent(out) :: emissn
    end subroutine illum

    !> Illumination angles
    subroutine illumf(method,target,ilusrc,et,fixref,abcorr,&
        &obsrvr,spoint,trgepc,srfvec,phase,incdnc,emissn,visibl,lit)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: ilusrc
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    double precision,intent(out) :: phase
    double precision,intent(out) :: incdnc
    double precision,intent(out) :: emissn
    logical,intent(out) :: visibl
    logical,intent(out) :: lit
    end subroutine illumf

    !> Illumination angles
    subroutine illumg(method,target,ilusrc,et,fixref,abcorr,&
        &obsrvr,spoint,trgepc,srfvec,phase,incdnc,emissn)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: ilusrc
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    double precision,intent(out) :: phase
    double precision,intent(out) :: incdnc
    double precision,intent(out) :: emissn
    end subroutine illumg

    !> Illumination angles
    subroutine ilumin(method,target,et,fixref,abcorr,obsrvr,&
        &spoint,trgepc,srfvec,phase,solar,emissn)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    double precision,intent(out) :: phase
    double precision,intent(out) :: solar
    double precision,intent(out) :: emissn
    end subroutine ilumin

    !> Intersection of cone and line segment
    subroutine incnsg(apex,axis,angle,endpt1,endpt2,nxpts,xpt1,&
        &xpt2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: apex
    double precision,dimension(3),intent(in) :: axis
    double precision,intent(in) :: angle
    double precision,dimension(3),intent(in) :: endpt1
    double precision,dimension(3),intent(in) :: endpt2
    integer,intent(out) :: nxpts
    double precision,dimension(3),intent(out) :: xpt1
    double precision,dimension(3),intent(out) :: xpt2
    end subroutine incnsg

    !> Intersection of ellipsoid and plane
    subroutine inedpl(a,b,c,plane,ellips,found)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(9),intent(out) :: ellips
    logical,intent(out) :: found
    end subroutine inedpl

    !> Intersection of ellipse and plane
    subroutine inelpl(ellips,plane,nxpts,xpt1,xpt2)
    import
    implicit none
    double precision,dimension(9),intent(in) :: ellips
    double precision,dimension(4),intent(in) :: plane
    integer,intent(out) :: nxpts
    double precision,dimension(3),intent(out) :: xpt1
    double precision,dimension(3),intent(out) :: xpt2
    end subroutine inelpl

    !> Intersection of ray and plane
    subroutine inrypl(vertex,dir,plane,nxpts,xpt)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vertex
    double precision,dimension(3),intent(in) :: dir
    double precision,dimension(4),intent(in) :: plane
    integer,intent(out) :: nxpts
    double precision,dimension(3),intent(out) :: xpt
    end subroutine inrypl

    !> Inside Tetrahedral Angle
    subroutine insang(v,e1,e2,e3,found,scale)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v
    double precision,dimension(3),intent(in) :: e1
    double precision,dimension(3),intent(in) :: e2
    double precision,dimension(3),intent(in) :: e3
    logical,intent(out) :: found
    double precision,intent(out) :: scale
    end subroutine insang

    !> Insert at location in a character array
    subroutine inslac(elts,ne,loc,array,na)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: elts
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    character(len=*),dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine inslac

    !> Insert at location in double precision array
    subroutine inslad(elts,ne,loc,array,na)
    import
    implicit none
    double precision,dimension(*),intent(in) :: elts
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    double precision,dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine inslad

    !> Insert at location in an integer array
    subroutine inslai(elts,ne,loc,array,na)
    import
    implicit none
    integer,dimension(*),intent(in) :: elts
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    integer,dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine inslai

    !> Insert an item into a character set
    subroutine insrtc(item,a)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),dimension(-5:*),intent(inout) :: a
    end subroutine insrtc

    !> Insert an item into a double precision set
    subroutine insrtd(item,a)
    import
    implicit none
    double precision,intent(in) :: item
    double precision,dimension(-5:*),intent(inout) :: a
    end subroutine insrtd

    !> Insert an item into an integer set
    subroutine insrti(item,a)
    import
    implicit none
    integer,intent(in) :: item
    integer,dimension(-5:*),intent(inout) :: a
    end subroutine insrti

    !> Insert a substring
    subroutine inssub(in,sub,loc,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: sub
    integer,intent(in) :: loc
    character(len=*),intent(out) :: out
    end subroutine inssub

    !> Integer to signed hexadecimal string
    subroutine int2hx(number,string,length)
    import
    implicit none
    integer,intent(in) :: number
    character(len=*),intent(out) :: string
    integer,intent(out) :: length
    end subroutine int2hx

    !> Intersect two character sets
    subroutine interc(a,b,c)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: a
    character(len=*),dimension(-5:*),intent(in) :: b
    character(len=*),dimension(-5:*),intent(out) :: c
    end subroutine interc

    !> Intersect two double precision sets
    subroutine interd(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine interd

    !> Intersect two integer sets
    subroutine interi(a,b,c)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: a
    integer,dimension(-5:*),intent(in) :: b
    integer,dimension(-5:*),intent(out) :: c
    end subroutine interi

    !> Convert an integer to ordinal text
    subroutine intord(n,string)
    import
    implicit none
    integer,intent(in) :: n
    character(len=*),intent(out) :: string
    end subroutine intord

    !> Integer to character string
    subroutine intstr(number,string)
    import
    implicit none
    integer,intent(in) :: number
    character(len=*),intent(out) :: string
    end subroutine intstr

    !> Convert an integer to text
    subroutine inttxt(n,string)
    import
    implicit none
    integer,intent(in) :: n
    character(len=*),intent(out) :: string
    end subroutine inttxt

    !> Invert a 3x3 matrix
    subroutine invert(m1,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine invert

    !> Invert nearly orthogonal matrices
    subroutine invort(m,mit)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m
    double precision,dimension(3,3),intent(in) :: mit
    end subroutine invort

    !> Inverse of state transformation matrix
    subroutine invstm(mat,invmat)
    import
    implicit none
    double precision,dimension(6,6),intent(in) :: mat
    double precision,dimension(6,6),intent(out) :: invmat
    end subroutine invstm

    !> I/O error message writer
    subroutine ioerr(action,file,iostat)
    import
    implicit none
    character(len=*),intent(in) :: action
    character(len=*),intent(in) :: file
    integer,intent(in) :: iostat
    end subroutine ioerr

    !> Inertial reference frame, default
    subroutine irfdef(index)
    import
    implicit none
    integer,intent(in) :: index
    end subroutine irfdef

    !> Inertial reference frame name
    subroutine irfnam(index,name)
    import
    implicit none
    integer,intent(in) :: index
    character(len=*),intent(out) :: name
    end subroutine irfnam

    !> Inertial reference frame number
    subroutine irfnum(name,index)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: index
    end subroutine irfnum

    !> Inertial reference frame rotation
    subroutine irfrot(refa,refb,rotab)
    import
    implicit none
    integer,intent(in) :: refa
    integer,intent(in) :: refb
    double precision,dimension(3,3),intent(out) :: rotab
    end subroutine irfrot

    !> Inertial reference frame transformation
    subroutine irftrn(refa,refb,rotab)
    import
    implicit none
    character(len=*),intent(in) :: refa
    character(len=*),intent(in) :: refb
    double precision,dimension(3,3),intent(out) :: rotab
    end subroutine irftrn

    !> Convert ISO time strings to UTC strings.
    subroutine iso2utc(tstrng,utcstr,error)
    import
    implicit none
    character(len=*),intent(in) :: tstrng
    character(len=*),intent(out) :: utcstr
    character(len=*),intent(out) :: error
    end subroutine iso2utc

    !> Is a file currently open?
    function isopen(file)
    import
    implicit none
    character(len=*),intent(in) :: file
    logical :: isopen
    end function isopen

    !> Is it an order vector
    function isordv(array,n)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: n
    logical :: isordv
    end function isordv

    !> Search in a character array
    function isrchc(value,ndim,array)
    import
    implicit none
    character(len=*),intent(in) :: value
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(in) :: array
    integer :: isrchc
    end function isrchc

    !> Search in a double precision array
    function isrchd(value,ndim,array)
    import
    implicit none
    double precision,intent(in) :: value
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(in) :: array
    integer :: isrchd
    end function isrchd

    !> Search in an integer array
    function isrchi(value,ndim,array)
    import
    implicit none
    integer,intent(in) :: value
    integer,intent(in) :: ndim
    integer,dimension(*),intent(in) :: array
    integer :: isrchi
    end function isrchi

    !> Indicate whether a matrix is a rotation matrix
    function isrot(m,ntol,dtol)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m
    double precision,intent(in) :: ntol
    double precision,intent(in) :: dtol
    logical :: isrot
    end function isrot

    !> Julian Date of 1900.0 JAN 0.5
    function j1900()
    import
    implicit none
    double precision :: j1900
    end function j1900

    !> Julian Date of 1950.0 JAN 1.0
    function j1950()
    import
    implicit none
    double precision :: j1950
    end function j1950

    !> Julian Date of 2000 JAN 1.5
    function j2000()
    import
    implicit none
    double precision :: j2000
    end function j2000

    !> Julian Date of 2100 JAN 1.5
    function j2100()
    import
    implicit none
    double precision :: j2100
    end function j2100

    !> Julian to Gregorian Calendar
    subroutine jul2gr(year,month,day,doy)
    import
    implicit none
    integer,intent(inout) :: year
    integer,intent(inout) :: month
    integer,intent(inout) :: day
    integer,intent(out) :: doy
    end subroutine jul2gr

    !> Seconds per julian year
    function jyear()
    import
    implicit none
    double precision :: jyear
    end function jyear

    !> Keeper clear
    subroutine kclear()
    import
    implicit none
    end subroutine kclear

    !> Kernel Data
    subroutine kdata(which,kind,file,filtyp,source,handle,found)
    import
    implicit none
    integer,intent(in) :: which
    character(len=*),intent(in) :: kind
    character(len=*),intent(out) :: file
    character(len=*),intent(out) :: filtyp
    character(len=*),intent(out) :: source
    integer,intent(out) :: handle
    logical,intent(out) :: found
    end subroutine kdata

    !> Keeps track of SPICE kernels
    subroutine keeper(which,kind,file,count,filtyp,handle,source&
        &,found)
    import
    implicit none
    integer,intent(in) :: which
    character(len=*),intent(in) :: kind
    character(len=*),intent(inout) :: file
    integer,intent(out) :: count
    character(len=*),intent(inout) :: filtyp
    integer,intent(out) :: handle
    character(len=*),intent(out) :: source
    logical,intent(out) :: found
    end subroutine keeper

    !> Kepler's Equation - Equinoctial Version
    function kepleq(ml,h,k)
    import
    implicit none
    double precision,intent(in) :: ml
    double precision,intent(in) :: h
    double precision,intent(in) :: k
    double precision :: kepleq
    end function kepleq

    !> Kernel Information
    subroutine kinfo(file,filtyp,source,handle,found)
    import
    implicit none
    character(len=*),intent(in) :: file
    character(len=*),intent(out) :: filtyp
    character(len=*),intent(out) :: source
    integer,intent(out) :: handle
    logical,intent(out) :: found
    end subroutine kinfo

    !> Kernel pool frame IDs
    subroutine kplfrm(frmcls,idset)
    import
    implicit none
    integer,intent(in) :: frmcls
    integer,dimension(-5:*),intent(out) :: idset
    end subroutine kplfrm

    !> Solve Keplers Equation --- Vector Form
    function kpsolv(evec)
    import
    implicit none
    double precision,dimension(2),intent(in) :: evec
    double precision :: kpsolv
    end function kpsolv

    !> Kernel Totals
    subroutine ktotal(kind,count)
    import
    implicit none
    character(len=*),intent(in) :: kind
    integer,intent(out) :: count
    end subroutine ktotal

    !> Extract a substring starting with a keyword
    subroutine kxtrct(keywd,terms,nterms,string,found,substr)
    import
    implicit none
    character(len=*),intent(in) :: keywd
    character(len=*),dimension(*),intent(in) :: terms
    integer,intent(in) :: nterms
    character(len=*),intent(inout) :: string
    logical,intent(out) :: found
    character(len=*),intent(out) :: substr
    end subroutine kxtrct

    !> Last non-blank character
    function lastnb(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: lastnb
    end function lastnb

    !> Last printable character
    function lastpc(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: lastpc
    end function lastpc

    !> Latitudinal to cylindrical coordinates
    subroutine latcyl(radius,long,lat,r,longc,z)
    import
    implicit none
    double precision,intent(in) :: radius
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,intent(out) :: r
    double precision,intent(out) :: longc
    double precision,intent(out) :: z
    end subroutine latcyl

    !> Latitudinal to rectangular coordinates
    subroutine latrec(radius,long,lat,rectan)
    import
    implicit none
    double precision,intent(in) :: radius
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,dimension(3),intent(out) :: rectan
    end subroutine latrec

    !> Latitudinal to spherical coordinates
    subroutine latsph(radius,long,lat,rho,colat,longs)
    import
    implicit none
    double precision,intent(in) :: radius
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,intent(out) :: rho
    double precision,intent(out) :: colat
    double precision,intent(out) :: longs
    end subroutine latsph

    !> Latitudinal grid to surface points
    subroutine latsrf(method,target,et,fixref,npts,lonlat,srfpts&
        &)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    integer,intent(in) :: npts
    double precision,dimension(2,*),intent(in) :: lonlat
    double precision,dimension(3,*),intent(out) :: srfpts
    end subroutine latsrf

    !> Build a list in a character string
    subroutine lbuild(items,n,delim,list)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: items
    integer,intent(in) :: n
    character(len=*),intent(in) :: delim
    character(len=*),intent(out) :: list
    end subroutine lbuild

    !> Convert to lowercase
    subroutine lcase(in,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(out) :: out
    end subroutine lcase

    !> Load variables from a kernel file into the pool
    subroutine ldpool(kernel)
    import
    implicit none
    character(len=*),intent(in) :: kernel
    end subroutine ldpool

    !> Lagrange interpolation on equally spaced points
    function lgresp(n,first,step,yvals,work,x)
    import
    implicit none
    integer,intent(in) :: n
    double precision,intent(in) :: first
    double precision,intent(in) :: step
    double precision,dimension(*),intent(in) :: yvals
    double precision,dimension(*),intent(inout) :: work
    double precision,intent(in) :: x
    double precision :: lgresp
    end function lgresp

    !> Lagrange polynomial interpolation with derivative
    subroutine lgrind(n,xvals,yvals,work,x,p,dp)
    import
    implicit none
    integer,intent(in) :: n
    double precision,dimension(n),intent(in) :: xvals
    double precision,dimension(n),intent(in) :: yvals
    double precision,dimension(n,2),intent(inout) :: work
    double precision,intent(in) :: x
    double precision,intent(out) :: p
    double precision,intent(out) :: dp
    end subroutine lgrind

    !> Lagrange polynomial interpolation
    function lgrint(n,xvals,yvals,work,x)
    import
    implicit none
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: xvals
    double precision,dimension(*),intent(in) :: yvals
    double precision,dimension(*),intent(inout) :: work
    double precision,intent(in) :: x
    double precision :: lgrint
    end function lgrint

    !> Limb points on an extended object
    subroutine limbpt(method,target,et,fixref,abcorr,corloc,&
        &obsrvr,refvec,rolstp,ncuts,schstp,soltol,maxn,npts,points,epochs,&
        &tangts)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: corloc
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: refvec
    double precision,intent(in) :: rolstp
    integer,intent(in) :: ncuts
    double precision,intent(in) :: schstp
    double precision,intent(in) :: soltol
    integer,intent(in) :: maxn
    integer,dimension(*),intent(out) :: npts
    double precision,dimension(3,*),intent(out) :: points
    double precision,dimension(*),intent(out) :: epochs
    double precision,dimension(3,*),intent(out) :: tangts
    end subroutine limbpt

    !> Left-justify, Uppercase, Compress
    subroutine ljucrs(n,input,output)
    import
    implicit none
    integer,intent(in) :: n
    character(len=*),intent(in) :: input
    character(len=*),intent(out) :: output
    end subroutine ljucrs

    !> Left justify a character string
    subroutine ljust(input,output)
    import
    implicit none
    character(len=*),intent(in) :: input
    character(len=*),intent(out) :: output
    end subroutine ljust

    !> Load variables from memory into the pool
    subroutine lmpool(cvals,n)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: cvals
    integer,intent(in) :: n
    end subroutine lmpool

    !> LNK, allocate node
    subroutine lnkan(pool,new)
    import
    implicit none
    integer,dimension(2,-5:*),intent(inout) :: pool
    integer,intent(out) :: new
    end subroutine lnkan

    !> LNK, free sublist of a list
    subroutine lnkfsl(head,tail,pool)
    import
    implicit none
    integer,intent(in) :: head
    integer,intent(in) :: tail
    integer,dimension(2,-5:*),intent(inout) :: pool
    end subroutine lnkfsl

    !> LNK, head of list
    function lnkhl(node,pool)
    import
    implicit none
    integer,intent(in) :: node
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnkhl
    end function lnkhl

    !> LNK, insert list after node
    subroutine lnkila(prev,list,pool)
    import
    implicit none
    integer,intent(in) :: prev
    integer,intent(in) :: list
    integer,dimension(2,-5:*),intent(inout) :: pool
    end subroutine lnkila

    !> LNK, insert list before node
    subroutine lnkilb(list,next,pool)
    import
    implicit none
    integer,intent(in) :: list
    integer,intent(in) :: next
    integer,dimension(2,-5:*),intent(inout) :: pool
    end subroutine lnkilb

    !> LNK, initialize
    subroutine lnkini(size,pool)
    import
    implicit none
    integer,intent(in) :: size
    integer,dimension(2,-5:*),intent(inout) :: pool
    end subroutine lnkini

    !> LNK, number of free nodes
    function lnknfn(pool)
    import
    implicit none
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnknfn
    end function lnknfn

    !> LNK, next node
    function lnknxt(node,pool)
    import
    implicit none
    integer,intent(in) :: node
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnknxt
    end function lnknxt

    !> LNK, previous node
    function lnkprv(node,pool)
    import
    implicit none
    integer,intent(in) :: node
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnkprv
    end function lnkprv

    !> LNK, size
    function lnksiz(pool)
    import
    implicit none
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnksiz
    end function lnksiz

    !> LNK, tail of list
    function lnktl(node,pool)
    import
    implicit none
    integer,intent(in) :: node
    integer,dimension(2,-5:*),intent(in) :: pool
    integer :: lnktl
    end function lnktl

    !> LNK, extract sublist from list
    subroutine lnkxsl(head,tail,pool)
    import
    implicit none
    integer,intent(in) :: head
    integer,intent(in) :: tail
    integer,dimension(2,-5:*),intent(inout) :: pool
    end subroutine lnkxsl

    !> Locate an identifier in a list
    subroutine locati(id,idsz,list,pool,at,presnt)
    import
    implicit none
    integer,intent(in) :: idsz
    integer,dimension(*),intent(in) :: id
    integer,dimension(idsz,*),intent(inout) :: list
    integer,dimension(2,-5:*),intent(inout) :: pool
    integer,intent(inout) :: at
    logical,intent(out) :: presnt
    end subroutine locati

    !> Locate lines in a text file
    subroutine locln(unit,bmark,emark,line,bline,eline,found)
    import
    implicit none
    integer,intent(in) :: unit
    character(len=*),intent(in) :: bmark
    character(len=*),intent(in) :: emark
    character(len=*),intent(inout) :: line
    integer,intent(out) :: bline
    integer,intent(out) :: eline
    logical,intent(out) :: found
    end subroutine locln

    !> Parse items from a list
    subroutine lparse(list,delim,nmax,n,items)
    import
    implicit none
    character(len=*),intent(in) :: list
    character(len=1),intent(in) :: delim
    integer,intent(in) :: nmax
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: items
    end subroutine lparse

    !> Parse a list of items
    subroutine lparsm(list,delims,nmax,n,items)
    import
    implicit none
    character(len=*),intent(in) :: list
    character(len=*),intent(in) :: delims
    integer,intent(in) :: nmax
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: items
    end subroutine lparsm

    !> Parse a list of items; return a set.
    subroutine lparss(list,delims,set)
    import
    implicit none
    character(len=*),intent(in) :: list
    character(len=*),intent(in) :: delims
    character(len=*),dimension(-5:*),intent(out) :: set
    end subroutine lparss

    !> Longitude of the sun, planetocentric
    function lspcn(body,et,abcorr)
    import
    implicit none
    character(len=*),intent(in) :: body
    double precision,intent(in) :: et
    character(len=*),intent(in) :: abcorr
    double precision :: lspcn
    end function lspcn

    !> Last closest double precision array element
    function lstcld(x,n,array)
    import
    implicit none
    double precision,intent(in) :: x
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: array
    integer :: lstcld
    end function lstcld

    !> Closest integer array element
    function lstcli(x,n,array)
    import
    implicit none
    integer,intent(in) :: x
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: array
    integer :: lstcli
    end function lstcli

    !> Last character element less than or equal to.
    function lstlec(string,n,array)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(in) :: array
    integer :: lstlec
    end function lstlec

    !> Last double precision element less than or equal
    function lstled(x,n,array)
    import
    implicit none
    double precision,intent(in) :: x
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: array
    integer :: lstled
    end function lstled

    !> Last integer element less than or equal to
    function lstlei(x,n,array)
    import
    implicit none
    integer,intent(in) :: x
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: array
    integer :: lstlei
    end function lstlei

    !> Last character element less than
    function lstltc(string,n,array)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(in) :: array
    integer :: lstltc
    end function lstltc

    !> Last double precision element less than
    function lstltd(x,n,array)
    import
    implicit none
    double precision,intent(in) :: x
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: array
    integer :: lstltd
    end function lstltd

    !> Last integer element less than
    function lstlti(x,n,array)
    import
    implicit none
    integer,intent(in) :: x
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: array
    integer :: lstlti
    end function lstlti

    !> Light Time
    subroutine ltime(etobs,obs,dir,targ,ettarg,elapsd)
    import
    implicit none
    double precision,intent(in) :: etobs
    integer,intent(in) :: obs
    character(len=2),intent(in) :: dir
    integer,intent(in) :: targ
    double precision,intent(out) :: ettarg
    double precision,intent(out) :: elapsd
    end subroutine ltime

    !> Left trim
    function ltrim(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: ltrim
    end function ltrim

    !> Map logical unit of open file to its name.
    subroutine lun2fn(lunit,filnam)
    import
    implicit none
    integer,intent(in) :: lunit
    character(len=*),intent(out) :: filnam
    end subroutine lun2fn

    !> Scan for signed integer
    subroutine lx4dec(string,first,last,nchar)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lx4dec

    !> Scan for a number
    subroutine lx4num(string,first,last,nchar)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lx4num

    !> Scan for signed integer
    subroutine lx4sgn(string,first,last,nchar)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lx4sgn

    !> Scan for unsigned integer
    subroutine lx4uns(string,first,last,nchar)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lx4uns

    !> Lex, custom identifier characters
    subroutine lxcsid(hdchrs,tlchrs,idspec)
    import
    implicit none
    character(len=*),intent(in) :: hdchrs
    character(len=*),intent(in) :: tlchrs
    integer,dimension(-5:*),intent(inout) :: idspec
    end subroutine lxcsid

    !> Lex, default identifier characters
    subroutine lxdfid(idspec)
    import
    implicit none
    integer,dimension(-5:*),intent(inout) :: idspec
    end subroutine lxdfid

    !> Lex identifer
    subroutine lxidnt(idspec,string,first,last,nchar)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: idspec
    character(len=*),intent(in) :: string
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lxidnt

    !> Lex quoted string
    subroutine lxqstr(string,qchar,first,last,nchar)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=1),intent(in) :: qchar
    integer,intent(in) :: first
    integer,intent(out) :: last
    integer,intent(out) :: nchar
    end subroutine lxqstr

    !> Matrix to Euler angles
    subroutine m2eul(r,axis3,axis2,axis1,angle3,angle2,angle1)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: r
    integer,intent(in) :: axis3
    integer,intent(in) :: axis2
    integer,intent(in) :: axis1
    double precision,intent(out) :: angle3
    double precision,intent(out) :: angle2
    double precision,intent(out) :: angle1
    end subroutine m2eul

    !> Matrix to quaternion
    subroutine m2q(r,q)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: r
    double precision,dimension(0:3),intent(out) :: q
    end subroutine m2q

    !> Match string against wildcard template
    function matchi(string,templ,wstr,wchr)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=*),intent(in) :: templ
    character(len=1),intent(in) :: wstr
    character(len=1),intent(in) :: wchr
    logical :: matchi
    end function matchi

    !> Match string against wildcard template
    function matchw(string,templ,wstr,wchr)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=*),intent(in) :: templ
    character(len=1),intent(in) :: wstr
    character(len=1),intent(in) :: wchr
    logical :: matchw
    end function matchw

    !> Maximum element of array, character
    subroutine maxac(array,ndim,maxval,loc)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    character(len=*),intent(out) :: maxval
    integer,intent(out) :: loc
    end subroutine maxac

    !> Maximum element of array, DP
    subroutine maxad(array,ndim,maxval,loc)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    double precision,intent(out) :: maxval
    integer,intent(out) :: loc
    end subroutine maxad

    !> Maximum element of array, integer
    subroutine maxai(array,ndim,maxval,loc)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    integer,intent(out) :: maxval
    integer,intent(out) :: loc
    end subroutine maxai

    !> Matrix equal to another, 3x3
    subroutine mequ(m1,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine mequ

    !> Matrix equal to another, 3x3
    subroutine mequg(m1,nr,nc,mout)
    import
    implicit none
    integer,intent(in) :: nc
    integer,intent(in) :: nr
    double precision,dimension(nr,nc),intent(in) :: m1
    double precision,dimension(nr,nc),intent(out) :: mout
    end subroutine mequg

    !> Minimum element of array, character
    subroutine minac(array,ndim,minval,loc)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    character(len=*),intent(out) :: minval
    integer,intent(out) :: loc
    end subroutine minac

    !> Minimum element of array, DP
    subroutine minad(array,ndim,minval,loc)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    double precision,intent(out) :: minval
    integer,intent(out) :: loc
    end subroutine minad

    !> Minimum element of array, integer
    subroutine minai(array,ndim,minval,loc)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    integer,intent(out) :: minval
    integer,intent(out) :: loc
    end subroutine minai

    !> Move a character array to another
    subroutine movec(arrfrm,ndim,arrto)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: arrfrm
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(out) :: arrto
    end subroutine movec

    !> Move a integer array to another
    subroutine movei(arrfrm,ndim,arrto)
    import
    implicit none
    integer,dimension(*),intent(in) :: arrfrm
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: arrto
    end subroutine movei

    !> Matrix transpose times matrix, 3x3
    subroutine mtxm(m1,m2,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(in) :: m2
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine mtxm

    !> Matrix transpose times matrix, 3x3
    subroutine mtxmg(m1,m2,nc1,nr1r2,nc2,mout)
    import
    implicit none
    integer,intent(in) :: nc2
    integer,intent(in) :: nr1r2
    integer,intent(in) :: nc1
    double precision,dimension(nr1r2,nc1),intent(in) :: m1
    double precision,dimension(nr1r2,nc2),intent(in) :: m2
    double precision,dimension(nc1,nc2),intent(out) :: mout
    end subroutine mtxmg

    !> Matrix transpose times vector, 3x3
    subroutine mtxv(matrix,vin,vout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: matrix
    double precision,dimension(3),intent(in) :: vin
    double precision,dimension(3),intent(out) :: vout
    end subroutine mtxv

    !> Matrix transpose times vector, 3x3
    subroutine mtxvg(m1,v2,nc1,nr1r2,vout)
    import
    implicit none
    integer,intent(in) :: nr1r2
    integer,intent(in) :: nc1
    double precision,dimension(nr1r2,nc1),intent(in) :: m1
    double precision,dimension(nr1r2),intent(in) :: v2
    double precision,dimension(nc1),intent(out) :: vout
    end subroutine mtxvg

    !> Matrix times matrix, 3x3
    subroutine mxm(m1,m2,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(in) :: m2
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine mxm

    !> Matrix times matrix, 3x3
    subroutine mxmg(m1,m2,row1,col1,col2,mout)
    import
    implicit none
    integer,intent(in) :: col2
    integer,intent(in) :: col1
    integer,intent(in) :: row1
    double precision,dimension(row1,col1),intent(in) :: m1
    double precision,dimension(col1,col2),intent(in) :: m2
    double precision,dimension(row1,col2),intent(out) :: mout
    end subroutine mxmg

    !> Matrix times matrix, 3x3
    subroutine mxmt(m1,m2,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(in) :: m2
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine mxmt

    !> Matrix times matrix, 3x3
    subroutine mxmtg(m1,m2,nr1,nc1c2,nr2,mout)
    import
    implicit none
    integer,intent(in) :: nr2
    integer,intent(in) :: nc1c2
    integer,intent(in) :: nr1
    double precision,dimension(nr1,nc1c2),intent(in) :: m1
    double precision,dimension(nr2,nc1c2),intent(in) :: m2
    double precision,dimension(nr1,nr2),intent(out) :: mout
    end subroutine mxmtg

    !> Matrix times vector, 3x3
    subroutine mxv(matrix,vin,vout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: matrix
    double precision,dimension(3),intent(in) :: vin
    double precision,dimension(3),intent(out) :: vout
    end subroutine mxv

    !> Matrix times vector, 3x3
    subroutine mxvg(m1,v2,nr1,nc1r2,vout)
    import
    implicit none
    integer,intent(in) :: nc1r2
    integer,intent(in) :: nr1
    double precision,dimension(nr1,nc1r2),intent(in) :: m1
    double precision,dimension(nc1r2),intent(in) :: v2
    double precision,dimension(nr1),intent(out) :: vout
    end subroutine mxvg

    !> frame NAMe to FRaMe id
    subroutine namfrm(frname,frcode)
    import
    implicit none
    character(len=*),intent(in) :: frname
    integer,intent(out) :: frcode
    end subroutine namfrm

    !> Non blank length of a string
    function nblen(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: nblen
    end function nblen

    !> Non-blank width of a character array
    function nbwid(array,nelt)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: nelt
    integer :: nbwid
    end function nbwid

    !> NOT character position
    function ncpos(str,chars,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: chars
    integer,intent(in) :: start
    integer :: ncpos
    end function ncpos

    !> NOT character position
    function ncposr(str,chars,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: chars
    integer,intent(in) :: start
    integer :: ncposr
    end function ncposr

    !> Nearest point on an ellipsoid
    subroutine nearpt(positn,a,b,c,npoint,alt)
    import
    implicit none
    double precision,dimension(3),intent(in) :: positn
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(out) :: npoint
    double precision,intent(out) :: alt
    end subroutine nearpt

    !> Not Equivalent characters
    function nechr(a,b)
    import
    implicit none
    character(len=1),intent(in) :: a
    character(len=1),intent(in) :: b
    logical :: nechr
    end function nechr

    !> Next word in a character string
    subroutine nextwd(string,next,rest)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=*),intent(out) :: next
    character(len=*),intent(out) :: rest
    end subroutine nextwd

    !> No true entries?
    function notru(logcls,n)
    import
    implicit none
    logical,dimension(*),intent(in) :: logcls
    integer,intent(in) :: n
    logical :: notru
    end function notru

    !> Double Precision parsing of a string
    subroutine nparsd(string,x,error,ptr)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,intent(out) :: x
    character(len=*),intent(out) :: error
    integer,intent(out) :: ptr
    end subroutine nparsd

    !> Integer parsing of a character string
    subroutine nparsi(string,n,error,pnter)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(out) :: n
    character(len=*),intent(out) :: error
    integer,intent(out) :: pnter
    end subroutine nparsi

    !> Nearest point on ellipsoid to line
    subroutine npedln(a,b,c,linept,linedr,pnear,dist)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(in) :: linept
    double precision,dimension(3),intent(in) :: linedr
    double precision,dimension(3),intent(out) :: pnear
    double precision,intent(out) :: dist
    end subroutine npedln

    !> Nearest point on ellipse to point
    subroutine npelpt(point,ellips,pnear,dist)
    import
    implicit none
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(9),intent(in) :: ellips
    double precision,dimension(3),intent(out) :: pnear
    double precision,intent(out) :: dist
    end subroutine npelpt

    !> Nearest point on line to point
    subroutine nplnpt(linpt,lindir,point,pnear,dist)
    import
    implicit none
    double precision,dimension(3),intent(in) :: linpt
    double precision,dimension(3),intent(in) :: lindir
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(3),intent(out) :: pnear
    double precision,intent(out) :: dist
    end subroutine nplnpt

    !> Nearest point on line segment
    subroutine npsgpt(ep1,ep2,point,pnear,dist)
    import
    implicit none
    double precision,dimension(3),intent(in) :: ep1
    double precision,dimension(3),intent(in) :: ep2
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(3),intent(out) :: pnear
    double precision,intent(out) :: dist
    end subroutine npsgpt

    !> Nth word in a character string
    subroutine nthwd(string,nth,word,loc)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(in) :: nth
    character(len=*),intent(out) :: word
    integer,intent(out) :: loc
    end subroutine nthwd

    !> Normal vector and constant to plane
    subroutine nvc2pl(normal,const,plane)
    import
    implicit none
    double precision,dimension(3),intent(in) :: normal
    double precision,intent(in) :: const
    double precision,dimension(4),intent(out) :: plane
    end subroutine nvc2pl

    !> Normal vector and point to plane
    subroutine nvp2pl(normal,point,plane)
    import
    implicit none
    double precision,dimension(3),intent(in) :: normal
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(4),intent(out) :: plane
    end subroutine nvp2pl

    !> find occultation type at time
    subroutine occult(targ1,shape1,frame1,targ2,shape2,frame2,&
        &abcorr,obsrvr,et,ocltid)
    import
    implicit none
    character(len=*),intent(in) :: targ1
    character(len=*),intent(in) :: shape1
    character(len=*),intent(in) :: frame1
    character(len=*),intent(in) :: targ2
    character(len=*),intent(in) :: shape2
    character(len=*),intent(in) :: frame2
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,intent(in) :: et
    integer,intent(out) :: ocltid
    end subroutine occult

    !> Is a number odd?
    function odd(i)
    import
    implicit none
    integer,intent(in) :: i
    logical :: odd
    end function odd

    !> Opposite Sign Double Precision Numbers
    function opsgnd(x,y)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    logical :: opsgnd
    end function opsgnd

    !> Opposite Sign Integers
    function opsgni(x,y)
    import
    implicit none
    integer,intent(in) :: x
    integer,intent(in) :: y
    logical :: opsgni
    end function opsgni

    !> The ordinal position of an element in a set
    function ordc(item,set)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),dimension(-5:*),intent(in) :: set
    integer :: ordc
    end function ordc

    !> The ordinal position of an element in a set
    function ordd(item,set)
    import
    implicit none
    double precision,intent(in) :: item
    double precision,dimension(-5:*),intent(in) :: set
    integer :: ordd
    end function ordd

    !> Order of a character array
    subroutine orderc(array,ndim,iorder)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: iorder
    end subroutine orderc

    !> Order of a double precision array
    subroutine orderd(array,ndim,iorder)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: iorder
    end subroutine orderd

    !> Order of an integer array
    subroutine orderi(array,ndim,iorder)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: ndim
    integer,dimension(*),intent(out) :: iorder
    end subroutine orderi

    !> The ordinal position of an element in a set
    function ordi(item,set)
    import
    implicit none
    integer,intent(in) :: item
    integer,dimension(-5:*),intent(in) :: set
    integer :: ordi
    end function ordi

    !> Determine conic elements from state
    subroutine oscelt(state,et,mu,elts)
    import
    implicit none
    double precision,dimension(6),intent(in) :: state
    double precision,intent(in) :: et
    double precision,intent(in) :: mu
    double precision,dimension(8),intent(out) :: elts
    end subroutine oscelt

    !> Extended osculating elements from state
    subroutine oscltx(state,et,mu,elts)
    import
    implicit none
    double precision,dimension(6),intent(in) :: state
    double precision,intent(in) :: et
    double precision,intent(in) :: mu
    double precision,dimension(*),intent(out) :: elts
    end subroutine oscltx

    !> Pack a character array
    subroutine packac(in,pack,npack,maxout,nout,out)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: in
    integer,dimension(*),intent(in) :: pack
    integer,intent(in) :: npack
    integer,intent(in) :: maxout
    integer,intent(out) :: nout
    character(len=*),dimension(*),intent(out) :: out
    end subroutine packac

    !> Pack a double precision array
    subroutine packad(in,pack,npack,maxout,nout,out)
    import
    implicit none
    double precision,dimension(*),intent(in) :: in
    integer,dimension(*),intent(in) :: pack
    integer,intent(in) :: npack
    integer,intent(in) :: maxout
    integer,intent(out) :: nout
    double precision,dimension(*),intent(out) :: out
    end subroutine packad

    !> Pack an integer array
    subroutine packai(in,pack,npack,maxout,nout,out)
    import
    implicit none
    integer,dimension(*),intent(in) :: in
    integer,dimension(*),intent(in) :: pack
    integer,intent(in) :: npack
    integer,intent(in) :: maxout
    integer,intent(out) :: nout
    integer,dimension(*),intent(out) :: out
    end subroutine packai

    !> Parse quoted string token
    subroutine parsqs(string,qchar,value,length,error,errmsg,ptr&
        &)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=1),intent(in) :: qchar
    character(len=*),intent(out) :: value
    integer,intent(out) :: length
    logical,intent(out) :: error
    character(len=*),intent(out) :: errmsg
    integer,intent(out) :: ptr
    end subroutine parsqs

    !> Parabolic time of flight
    subroutine partof(ma,d)
    import
    implicit none
    double precision,intent(in) :: ma
    double precision,intent(out) :: d
    end subroutine partof

    !> PCK, add data to a type 3 segment
    subroutine pck03a(handle,ncsets,coeffs,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: ncsets
    double precision,dimension(*),intent(in) :: coeffs
    double precision,dimension(*),intent(in) :: epochs
    end subroutine pck03a

    !> PCK, begin a type 3 segment
    subroutine pck03b(handle,segid,body,frame,first,last,chbdeg)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: segid
    integer,intent(in) :: body
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    integer,intent(in) :: chbdeg
    end subroutine pck03b

    !> PCK, end a type 3 segment
    subroutine pck03e(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine pck03e

    !> PCK, close file
    subroutine pckcls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine pckcls

    !> PCK, coverage
    subroutine pckcov(pck,idcode,cover)
    import
    implicit none
    character(len=*),intent(in) :: pck
    integer,intent(in) :: idcode
    double precision,dimension(-5:*),intent(inout) :: cover
    end subroutine pckcov

    !> PCK, evaluate data record from type 2 segment
    subroutine pcke02(et,record,eulang)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: eulang
    end subroutine pcke02

    !> PCK, evaluate data record from type 3 segment
    subroutine pcke03(et,record,rotmat)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6,6),intent(out) :: rotmat
    end subroutine pcke03

    !> PCK, evaluate record, type 20
    subroutine pcke20(et,record,eulang)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: eulang
    end subroutine pcke20

    !> PCK, get Euler angles at time from PCK file
    subroutine pckeul(body,et,found,ref,eulang)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    logical,intent(out) :: found
    character(len=*),intent(out) :: ref
    double precision,dimension(6),intent(out) :: eulang
    end subroutine pckeul

    !> PCK, get reference frame class ID set
    subroutine pckfrm(pck,ids)
    import
    implicit none
    character(len=*),intent(in) :: pck
    integer,dimension(-5:*),intent(inout) :: ids
    end subroutine pckfrm

    !> PCK, load binary file
    subroutine pcklof(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine pcklof

    !> PCK, get transformation matrix at time
    subroutine pckmat(body,et,ref,tsipm,found)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    integer,intent(out) :: ref
    double precision,dimension(6,6),intent(out) :: tsipm
    logical,intent(out) :: found
    end subroutine pckmat

    !> PCK, open new file
    subroutine pckopn(name,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine pckopn

    !> PCK, pack descriptor
    subroutine pckpds(body,frame,type,first,last,descr)
    import
    implicit none
    integer,intent(in) :: body
    character(len=*),intent(in) :: frame
    integer,intent(in) :: type
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    double precision,dimension(*),intent(out) :: descr
    end subroutine pckpds

    !> PCK, read record from type 2 segment
    subroutine pckr02(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine pckr02

    !> PCK, read record from type 3 segment
    subroutine pckr03(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine pckr03

    !> PCK, read record from segment, type 20
    subroutine pckr20(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine pckr20

    !> PCK, select file and segment
    subroutine pcksfs(body,et,handle,descr,ident,found)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    integer,intent(out) :: handle
    double precision,dimension(*),intent(out) :: descr
    character(len=*),intent(out) :: ident
    logical,intent(out) :: found
    end subroutine pcksfs

    !> PCK, unpack segment descriptor
    subroutine pckuds(descr,body,frame,type,first,last,begin,end&
        &)
    import
    implicit none
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: body
    integer,intent(out) :: frame
    integer,intent(out) :: type
    double precision,intent(out) :: first
    double precision,intent(out) :: last
    integer,intent(out) :: begin
    integer,intent(out) :: end
    end subroutine pckuds

    !> PCK, unload binary file
    subroutine pckuof(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine pckuof

    !> PCK, write type 2 segment
    subroutine pckw02(handle,body,frame,first,last,segid,intlen,&
        &n,polydg,cdata,btime)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: intlen
    integer,intent(in) :: n
    integer,intent(in) :: polydg
    double precision,dimension(*),intent(in) :: cdata
    double precision,intent(in) :: btime
    end subroutine pckw02

    !> PCK, write segment, type 20
    subroutine pckw20(handle,clssid,frame,first,last,segid,&
        &intlen,n,polydg,cdata,ascale,tscale,initjd,initfr)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: clssid
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: intlen
    integer,intent(in) :: n
    integer,intent(in) :: polydg
    double precision,dimension(*),intent(in) :: cdata
    double precision,intent(in) :: ascale
    double precision,intent(in) :: tscale
    double precision,intent(in) :: initjd
    double precision,intent(in) :: initfr
    end subroutine pckw20

    !> Put character strings into the kernel pool
    subroutine pcpool(name,n,cvals)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(in) :: cvals
    end subroutine pcpool

    !> Printable width of a character array
    function pcwid(array,nelt)
    import
    implicit none
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: nelt
    integer :: pcwid
    end function pcwid

    !> Put d.p.'s into the kernel pool
    subroutine pdpool(name,n,values)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: values
    end subroutine pdpool

    !> Planetographic to rectangular
    subroutine pgrrec(body,lon,lat,alt,re,f,rectan)
    import
    implicit none
    character(len=*),intent(in) :: body
    double precision,intent(in) :: lon
    double precision,intent(in) :: lat
    double precision,intent(in) :: alt
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,dimension(3),intent(out) :: rectan
    end subroutine pgrrec

    !> Phase angle quantity between bodies centers
    function phaseq(et,target,illmn,obsrvr,abcorr)
    import
    implicit none
    double precision,intent(in) :: et
    character(len=*),intent(in) :: target
    character(len=*),intent(in) :: illmn
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: abcorr
    double precision :: phaseq
    end function phaseq

    !> Value of pi
    function pi()
    import
    implicit none
    double precision :: pi
    end function pi

    !> Value of pi
    subroutine pipool(name,n,ivals)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: ivals
    end subroutine pipool

    !> Project ellipse onto plane
    subroutine pjelpl(elin,plane,elout)
    import
    implicit none
    double precision,dimension(9),intent(in) :: elin
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(9),intent(out) :: elout
    end subroutine pjelpl

    !> Plane to normal vector and constant
    subroutine pl2nvc(plane,normal,const)
    import
    implicit none
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(3),intent(out) :: normal
    double precision,intent(out) :: const
    end subroutine pl2nvc

    !> Plane to normal vector and point
    subroutine pl2nvp(plane,normal,point)
    import
    implicit none
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(3),intent(out) :: normal
    double precision,dimension(3),intent(out) :: point
    end subroutine pl2nvp

    !> Plane to point and spanning vectors
    subroutine pl2psv(plane,point,span1,span2)
    import
    implicit none
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(3),intent(out) :: point
    double precision,dimension(3),intent(out) :: span1
    double precision,dimension(3),intent(out) :: span2
    end subroutine pl2psv

    !> Planetographic Longitude Sense
    function plnsns(bodid)
    import
    implicit none
    integer,intent(in) :: bodid
    integer :: plnsns
    end function plnsns

    !> Compute area of plate set
    function pltar(nv,vrtces,np,plates)
    import
    implicit none
    integer,intent(in) :: np
    integer,intent(in) :: nv
    double precision,dimension(3,nv),intent(in) :: vrtces
    integer,dimension(3,np),intent(in) :: plates
    double precision :: pltar
    end function pltar

    !> Plate expander
    subroutine pltexp(iverts,delta,overts)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: iverts
    double precision,intent(in) :: delta
    double precision,dimension(3,3),intent(out) :: overts
    end subroutine pltexp

    !> Nearest point on triangular plate
    subroutine pltnp(point,v1,v2,v3,pnear,dist)
    import
    implicit none
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(in) :: v3
    double precision,dimension(3),intent(out) :: pnear
    double precision,intent(out) :: dist
    end subroutine pltnp

    !> DSK, compute outward normal of plate
    subroutine pltnrm(v1,v2,v3,normal)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(in) :: v3
    double precision,dimension(3),intent(out) :: normal
    end subroutine pltnrm

    !> Compute volume of plate model
    function pltvol(nv,vrtces,np,plates)
    import
    implicit none
    integer,intent(in) :: np
    integer,intent(in) :: nv
    double precision,dimension(3,nv),intent(in) :: vrtces
    integer,dimension(3,np),intent(in) :: plates
    double precision :: pltvol
    end function pltvol

    !> Compute a Polynomial and its Derivatives
    subroutine polyds(coeffs,deg,nderiv,t,p)
    import
    implicit none
    double precision,dimension(0:*),intent(in) :: coeffs
    integer,intent(in) :: deg
    integer,intent(in) :: nderiv
    double precision,intent(in) :: t
    double precision,dimension(0:*),intent(out) :: p
    end subroutine polyds

    !> Position of substring
    function pos(str,substr,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: substr
    integer,intent(in) :: start
    integer :: pos
    end function pos

    !> Position of substring
    function posr(str,substr,start)
    import
    implicit none
    character(len=*),intent(in) :: str
    character(len=*),intent(in) :: substr
    integer,intent(in) :: start
    integer :: posr
    end function posr

    !> Prefix a character string
    subroutine prefix(pref,spaces,string)
    import
    implicit none
    character(len=*),intent(in) :: pref
    integer,intent(in) :: spaces
    character(len=*),intent(inout) :: string
    end subroutine prefix

    !> Product of a double precision array
    function prodad(array,n)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: n
    double precision :: prodad
    end function prodad

    !> Product of an integer array
    function prodai(array,n)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: n
    integer :: prodai
    end function prodai

    !> Propagate a two-body solution
    subroutine prop2b(gm,pvinit,dt,pvprop)
    import
    implicit none
    double precision,intent(in) :: gm
    double precision,dimension(6),intent(in) :: pvinit
    double precision,intent(in) :: dt
    double precision,dimension(6),intent(out) :: pvprop
    end subroutine prop2b

    !> Parse d.p. number with error checking
    subroutine prsdp(string,dpval)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,intent(out) :: dpval
    end subroutine prsdp

    !> Parse integer with error checking
    subroutine prsint(string,intval)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(out) :: intval
    end subroutine prsint

    !> Decode a character string
    subroutine prtdec(string,number)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(out) :: number
    end subroutine prtdec

    !> Encode a character string, portably
    subroutine prtenc(number,string)
    import
    implicit none
    integer,intent(in) :: number
    character(len=*),intent(out) :: string
    end subroutine prtenc

    !> Point and spanning vectors to plane
    subroutine psv2pl(point,span1,span2,plane)
    import
    implicit none
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(3),intent(in) :: span1
    double precision,dimension(3),intent(in) :: span2
    double precision,dimension(4),intent(out) :: plane
    end subroutine psv2pl

    !> Store Error Response Action
    subroutine putact(action)
    import
    implicit none
    integer,intent(in) :: action
    end subroutine putact

    !> Store Long Error Message
    subroutine putlms(msg)
    import
    implicit none
    character(len=*),intent(in) :: msg
    end subroutine putlms

    !> Store Short Error Message
    subroutine putsms(msg)
    import
    implicit none
    character(len=*),intent(in) :: msg
    end subroutine putsms

    !> Position Transformation Matrix
    subroutine pxform(from,to,et,rotate)
    import
    implicit none
    character(len=*),intent(in) :: from
    character(len=*),intent(in) :: to
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: rotate
    end subroutine pxform

    !> Position Transform Matrix, Different Epochs
    subroutine pxfrm2(from,to,etfrom,etto,rotate)
    import
    implicit none
    character(len=*),intent(in) :: from
    character(len=*),intent(in) :: to
    double precision,intent(in) :: etfrom
    double precision,intent(in) :: etto
    double precision,dimension(3,3),intent(out) :: rotate
    end subroutine pxfrm2

    !> Quaternion to matrix
    subroutine q2m(q,r)
    import
    implicit none
    double precision,dimension(0:3),intent(in) :: q
    double precision,dimension(3,3),intent(out) :: r
    end subroutine q2m

    !> Quadratic derivative
    subroutine qderiv(n,f0,f2,delta,dfdt)
    import
    implicit none
    integer,intent(in) :: n
    double precision,dimension(n),intent(in) :: f0
    double precision,dimension(n),intent(in) :: f2
    double precision,intent(in) :: delta
    double precision,dimension(n),intent(out) :: dfdt
    end subroutine qderiv

    !> Quaternion and quaternion derivative to a.v.
    subroutine qdq2av(q,dq,av)
    import
    implicit none
    double precision,dimension(0:3),intent(in) :: q
    double precision,dimension(0:3),intent(in) :: dq
    double precision,dimension(3),intent(out) :: av
    end subroutine qdq2av

    !> Enclose in quotes
    subroutine quote(in,left,right,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=1),intent(in) :: left
    character(len=1),intent(in) :: right
    character(len=*),intent(out) :: out
    end subroutine quote

    !> Quaternion times quaternion
    subroutine qxq(q1,q2,qout)
    import
    implicit none
    double precision,dimension(0:3),intent(in) :: q1
    double precision,dimension(0:3),intent(in) :: q2
    double precision,dimension(0:3),intent(out) :: qout
    end subroutine qxq

    !> Range, RA and DEC to rectangular coordinates
    subroutine radrec(range,ra,dec,rectan)
    import
    implicit none
    double precision,intent(in) :: range
    double precision,intent(in) :: ra
    double precision,intent(in) :: dec
    double precision,dimension(3),intent(out) :: rectan
    end subroutine radrec

    !> Rotation and angular velocity to transform
    subroutine rav2xf(rot,av,xform)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: rot
    double precision,dimension(3),intent(in) :: av
    double precision,dimension(6,6),intent(out) :: xform
    end subroutine rav2xf

    !> Rotation axis of a matrix
    subroutine raxisa(matrix,axis,angle)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: matrix
    double precision,dimension(3),intent(out) :: axis
    double precision,intent(out) :: angle
    end subroutine raxisa

    !> Read encoded characters from a text file
    subroutine rdencc(unit,n,data)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: n
    character(len=*),dimension(*),intent(out) :: data
    end subroutine rdencc

    !> Read encoded d.p. numbers from file
    subroutine rdencd(unit,n,data)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: data
    end subroutine rdencd

    !> Read encoded integers from text file
    subroutine rdenci(unit,n,data)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: data
    end subroutine rdenci

    !> Read the next variable from a kernel file
    subroutine rdkvar(tabsym,tabptr,tabval,name,eof)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    character(len=*),intent(out) :: name
    logical,intent(out) :: eof
    end subroutine rdkvar

    !> Read non-blank line
    subroutine rdnbl(file,line,eof)
    import
    implicit none
    character(len=*),intent(in) :: file
    character(len=*),intent(out) :: line
    logical,intent(out) :: eof
    end subroutine rdnbl

    !> Read array of lines from a logical unit
    subroutine readla(unit,maxlin,numlin,array,eof)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: maxlin
    integer,intent(out) :: numlin
    character(len=*),dimension(*),intent(out) :: array
    logical,intent(out) :: eof
    end subroutine readla

    !> Read a text line from a logical unit
    subroutine readln(unit,line,eof)
    import
    implicit none
    integer,intent(in) :: unit
    character(len=*),intent(out) :: line
    logical,intent(out) :: eof
    end subroutine readln

    !> Rectangular to cylindrical coordinates
    subroutine reccyl(rectan,r,long,z)
    import
    implicit none
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(out) :: r
    double precision,intent(out) :: long
    double precision,intent(out) :: z
    end subroutine reccyl

    !> Rectangular to geodetic
    subroutine recgeo(rectan,re,f,long,lat,alt)
    import
    implicit none
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,intent(out) :: long
    double precision,intent(out) :: lat
    double precision,intent(out) :: alt
    end subroutine recgeo

    !> Rectangular to latitudinal coordinates
    subroutine reclat(rectan,radius,long,lat)
    import
    implicit none
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(out) :: radius
    double precision,intent(out) :: long
    double precision,intent(out) :: lat
    end subroutine reclat

    !> Rectangular to planetographic
    subroutine recpgr(body,rectan,re,f,lon,lat,alt)
    import
    implicit none
    character(len=*),intent(in) :: body
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(in) :: re
    double precision,intent(in) :: f
    double precision,intent(out) :: lon
    double precision,intent(out) :: lat
    double precision,intent(out) :: alt
    end subroutine recpgr

    !> Rectangular coordinates to RA and DEC
    subroutine recrad(rectan,range,ra,dec)
    import
    implicit none
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(out) :: range
    double precision,intent(out) :: ra
    double precision,intent(out) :: dec
    end subroutine recrad

    !> Rectangular to spherical coordinates
    subroutine recsph(rectan,r,colat,long)
    import
    implicit none
    double precision,dimension(3),intent(in) :: rectan
    double precision,intent(out) :: r
    double precision,intent(out) :: colat
    double precision,intent(out) :: long
    end subroutine recsph

    !> Reference frame Change
    subroutine refchg(frame1,frame2,et,rotate)
    import
    implicit none
    integer,intent(in) :: frame1
    integer,intent(in) :: frame2
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: rotate
    end subroutine refchg

    !> Remove elements from a character array
    subroutine remlac(ne,loc,array,na)
    import
    implicit none
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    character(len=*),dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine remlac

    !> Remove elements from a double precision array
    subroutine remlad(ne,loc,array,na)
    import
    implicit none
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    double precision,dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine remlad

    !> Remove elements from an integer array
    subroutine remlai(ne,loc,array,na)
    import
    implicit none
    integer,intent(in) :: ne
    integer,intent(in) :: loc
    integer,dimension(*),intent(inout) :: array
    integer,intent(inout) :: na
    end subroutine remlai

    !> Remove an item from a character set
    subroutine removc(item,a)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),dimension(-5:*),intent(inout) :: a
    end subroutine removc

    !> Remove an item from a double precision set
    subroutine removd(item,a)
    import
    implicit none
    double precision,intent(in) :: item
    double precision,dimension(-5:*),intent(inout) :: a
    end subroutine removd

    !> Remove an item from an integer set
    subroutine removi(item,a)
    import
    implicit none
    integer,intent(in) :: item
    integer,dimension(-5:*),intent(inout) :: a
    end subroutine removi

    !> Remove a substring
    subroutine remsub(in,left,right,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    integer,intent(in) :: left
    integer,intent(in) :: right
    character(len=*),intent(out) :: out
    end subroutine remsub

    !> Reorder a character array
    subroutine reordc(iorder,ndim,array)
    import
    implicit none
    integer,dimension(*),intent(in) :: iorder
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(inout) :: array
    end subroutine reordc

    !> Reorder a double precision array
    subroutine reordd(iorder,ndim,array)
    import
    implicit none
    integer,dimension(*),intent(in) :: iorder
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(inout) :: array
    end subroutine reordd

    !> Reorder an integer array
    subroutine reordi(iorder,ndim,array)
    import
    implicit none
    integer,dimension(*),intent(in) :: iorder
    integer,intent(in) :: ndim
    integer,dimension(*),intent(inout) :: array
    end subroutine reordi

    !> Reorder a logical array
    subroutine reordl(iorder,ndim,array)
    import
    implicit none
    integer,dimension(*),intent(in) :: iorder
    integer,intent(in) :: ndim
    logical,dimension(*),intent(inout) :: array
    end subroutine reordl

    !> Replace characters in a string
    subroutine replch(instr,old,new,outstr)
    import
    implicit none
    character(len=*),intent(in) :: instr
    character(len=1),intent(in) :: old
    character(len=1),intent(in) :: new
    character(len=*),intent(out) :: outstr
    end subroutine replch

    !> Replace a word
    subroutine replwd(instr,nth,new,outstr)
    import
    implicit none
    character(len=*),intent(in) :: instr
    integer,intent(in) :: nth
    character(len=*),intent(in) :: new
    character(len=*),intent(out) :: outstr
    end subroutine replwd

    !> Replace marker with character string
    subroutine repmc(in,marker,value,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    character(len=*),intent(in) :: value
    character(len=*),intent(out) :: out
    end subroutine repmc

    !> Replace marker with character string
    subroutine repmct(in,marker,value,case,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    integer,intent(in) :: value
    character(len=1),intent(in) :: case
    character(len=*),intent(out) :: out
    end subroutine repmct

    !> Replace marker with double precision number
    subroutine repmd(in,marker,value,sigdig,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    double precision,intent(in) :: value
    integer,intent(in) :: sigdig
    character(len=*),intent(out) :: out
    end subroutine repmd

    !> Replace marker with formatted d.p. value
    subroutine repmf(in,marker,value,sigdig,format,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    double precision,intent(in) :: value
    integer,intent(in) :: sigdig
    character(len=*),intent(in) :: format
    character(len=*),intent(out) :: out
    end subroutine repmf

    !> Replace marker with integer
    subroutine repmi(in,marker,value,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    integer,intent(in) :: value
    character(len=*),intent(out) :: out
    end subroutine repmi

    !> Replace marker with ordinal text
    subroutine repmot(in,marker,value,case,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(in) :: marker
    integer,intent(in) :: value
    character(len=1),intent(in) :: case
    character(len=*),intent(out) :: out
    end subroutine repmot

    !> Replace one substring with another
    subroutine repsub(in,left,right,string,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    integer,intent(in) :: left
    integer,intent(in) :: right
    character(len=*),intent(in) :: string
    character(len=*),intent(out) :: out
    end subroutine repsub

    !> Reset Error Status
    subroutine reset()
    import
    implicit none
    end subroutine reset

    !> Immediate Return Indicator
    function return()
    import
    implicit none
    logical :: return
    end function return

    !> Right justify a character string
    subroutine rjust(input,output)
    import
    implicit none
    character(len=*),intent(in) :: input
    character(len=*),intent(out) :: output
    end subroutine rjust

    !> Remainder --- double precision
    subroutine rmaind(num,denom,q,rem)
    import
    implicit none
    double precision,intent(in) :: num
    double precision,intent(in) :: denom
    double precision,intent(out) :: q
    double precision,intent(out) :: rem
    end subroutine rmaind

    !> Remainder --- integer
    subroutine rmaini(num,denom,q,rem)
    import
    implicit none
    integer,intent(in) :: num
    integer,intent(in) :: denom
    integer,intent(out) :: q
    integer,intent(out) :: rem
    end subroutine rmaini

    !> Remove duplicates from a character array
    subroutine rmdupc(nelt,array)
    import
    implicit none
    integer,intent(inout) :: nelt
    character(len=*),dimension(*),intent(inout) :: array
    end subroutine rmdupc

    !> Remove duplicates from a double precision array
    subroutine rmdupd(nelt,array)
    import
    implicit none
    integer,intent(inout) :: nelt
    double precision,dimension(*),intent(inout) :: array
    end subroutine rmdupd

    !> Remove duplicates from an integer array
    subroutine rmdupi(nelt,array)
    import
    implicit none
    integer,intent(inout) :: nelt
    integer,dimension(*),intent(inout) :: array
    end subroutine rmdupi

    !> Generate a rotation matrix
    subroutine rotate(angle,iaxis,mout)
    import
    implicit none
    double precision,intent(in) :: angle
    integer,intent(in) :: iaxis
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine rotate

    !> Frame get rotation
    subroutine rotget(infrm,et,rotate,outfrm,found)
    import
    implicit none
    integer,intent(in) :: infrm
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: rotate
    integer,intent(out) :: outfrm
    logical,intent(out) :: found
    end subroutine rotget

    !> Rotate a matrix
    subroutine rotmat(m1,angle,iaxis,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,intent(in) :: angle
    integer,intent(in) :: iaxis
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine rotmat

    !> Transform a vector via a rotation
    subroutine rotvec(v1,angle,iaxis,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,intent(in) :: angle
    integer,intent(in) :: iaxis
    double precision,dimension(3),intent(out) :: vout
    end subroutine rotvec

    !> Radians per degree
    function rpd()
    import
    implicit none
    double precision :: rpd
    end function rpd

    !> Roots of a quadratic equation
    subroutine rquad(a,b,c,root1,root2)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(2),intent(out) :: root1
    double precision,dimension(2),intent(out) :: root2
    end subroutine rquad

    !> Return the value of a pooled kernel variable
    subroutine rtpool(name,n,values,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: n
    double precision,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine rtpool

    !> Right trim
    function rtrim(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: rtrim
    end function rtrim

    !> Semi-axes of ellipse from generating vectors
    subroutine saelgv(vec1,vec2,smajor,sminor)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vec1
    double precision,dimension(3),intent(in) :: vec2
    double precision,dimension(3),intent(out) :: smajor
    double precision,dimension(3),intent(out) :: sminor
    end subroutine saelgv

    !> Same character
    function samch(str1,l1,str2,l2)
    import
    implicit none
    character(len=*),intent(in) :: str1
    integer,intent(in) :: l1
    character(len=*),intent(in) :: str2
    integer,intent(in) :: l2
    logical :: samch
    end function samch

    !> Same character
    function samchi(str1,l1,str2,l2)
    import
    implicit none
    character(len=*),intent(in) :: str1
    integer,intent(in) :: l1
    character(len=*),intent(in) :: str2
    integer,intent(in) :: l2
    logical :: samchi
    end function samchi

    !> Are two integer arrays the same?
    function sameai(a1,a2,ndim)
    import
    implicit none
    integer,dimension(*),intent(in) :: a1
    integer,dimension(*),intent(in) :: a2
    integer,intent(in) :: ndim
    logical :: sameai
    end function sameai

    !> Same substrings, case insensitive
    function samsbi(str1,b1,e1,str2,b2,e2)
    import
    implicit none
    character(len=*),intent(in) :: str1
    integer,intent(in) :: b1
    integer,intent(in) :: e1
    character(len=*),intent(in) :: str2
    integer,intent(in) :: b2
    integer,intent(in) :: e2
    logical :: samsbi
    end function samsbi

    !> Same substrings
    function samsub(str1,b1,e1,str2,b2,e2)
    import
    implicit none
    character(len=*),intent(in) :: str1
    integer,intent(in) :: b1
    integer,intent(in) :: e1
    character(len=*),intent(in) :: str2
    integer,intent(in) :: b2
    integer,intent(in) :: e2
    logical :: samsub
    end function samsub

    !> Scan a string for tokens
    subroutine scan(string,marks,mrklen,pnters,room,start,ntokns&
        &,ident,beg,end)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=*),dimension(*),intent(in) :: marks
    integer,dimension(*),intent(in) :: mrklen
    integer,dimension(*),intent(in) :: pnters
    integer,intent(in) :: room
    integer,intent(inout) :: start
    integer,intent(out) :: ntokns
    integer,dimension(*),intent(out) :: ident
    integer,dimension(*),intent(out) :: beg
    integer,dimension(*),intent(out) :: end
    end subroutine scan

    !> Scan a string for tokens
    subroutine scanit(string,start,room,nmarks,marks,mrklen,&
        &pnters,ntokns,ident,beg,end)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer,intent(inout) :: start
    integer,intent(in) :: room
    integer,intent(inout) :: nmarks
    character(len=*),dimension(*),intent(inout) :: marks
    integer,dimension(*),intent(inout) :: mrklen
    integer,dimension(*),intent(inout) :: pnters
    integer,intent(out) :: ntokns
    integer,dimension(*),intent(out) :: ident
    integer,dimension(*),intent(out) :: beg
    integer,dimension(*),intent(out) :: end
    end subroutine scanit

    !> Scan a string for tokens
    subroutine scanpr(nmarks,marks,mrklen,pnters)
    import
    implicit none
    integer,intent(inout) :: nmarks
    character(len=*),dimension(*),intent(inout) :: marks
    integer,dimension(*),intent(out) :: mrklen
    integer,dimension(*),intent(out) :: pnters
    end subroutine scanpr

    !> Scan a string for tokens
    subroutine scanrj(ids,n,ntokns,ident,beg,end)
    import
    implicit none
    integer,dimension(*),intent(in) :: ids
    integer,intent(in) :: n
    integer,intent(inout) :: ntokns
    integer,dimension(*),intent(inout) :: ident
    integer,dimension(*),intent(inout) :: beg
    integer,dimension(*),intent(inout) :: end
    end subroutine scanrj

    !> Set the cardinality of a character cell
    subroutine scardc(card,cell)
    import
    implicit none
    integer,intent(in) :: card
    character(len=*),dimension(-5:*),intent(out) :: cell
    end subroutine scardc

    !> Set the cardinality of a double precision cell
    subroutine scardd(card,cell)
    import
    implicit none
    integer,intent(in) :: card
    double precision,dimension(-5:*),intent(out) :: cell
    end subroutine scardd

    !> Set the cardinality of an integer cell
    subroutine scardi(card,cell)
    import
    implicit none
    integer,intent(in) :: card
    integer,dimension(-5:*),intent(out) :: cell
    end subroutine scardi

    !> Decode spacecraft clock
    subroutine scdecd(sc,sclkdp,sclkch)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: sclkdp
    character(len=*),intent(out) :: sclkch
    end subroutine scdecd

    !> ET to continuous SCLK ticks
    subroutine sce2c(sc,et,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: et
    double precision,intent(out) :: sclkdp
    end subroutine sce2c

    !> ET to SCLK string
    subroutine sce2s(sc,et,sclkch)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: et
    character(len=*),intent(out) :: sclkch
    end subroutine sce2s

    !> ET to discrete SCLK ticks
    subroutine sce2t(sc,et,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: et
    double precision,intent(out) :: sclkdp
    end subroutine sce2t

    !> ET to continuous ticks, type 1
    subroutine scec01(sc,et,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: et
    double precision,intent(out) :: sclkdp
    end subroutine scec01

    !> Encode spacecraft clock
    subroutine scencd(sc,sclkch,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: sclkch
    double precision,intent(out) :: sclkdp
    end subroutine scencd

    !> ET to discrete ticks, type 1
    subroutine scet01(sc,et,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: et
    double precision,intent(out) :: sclkdp
    end subroutine scet01

    !> Convert ticks to a type 1 SCLK string.
    subroutine scfm01(sc,ticks,clkstr)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: ticks
    character(len=*),intent(out) :: clkstr
    end subroutine scfm01

    !> Convert SCLK "ticks" to character clock format
    subroutine scfmt(sc,ticks,clkstr)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: ticks
    character(len=*),intent(out) :: clkstr
    end subroutine scfmt

    !> SCLK ID code to name
    subroutine scid2n(clkid,clknam,found)
    import
    implicit none
    integer,intent(in) :: clkid
    character(len=*),intent(out) :: clknam
    logical,intent(out) :: found
    end subroutine scid2n

    !> SCLK lookup of double precision data, type 1
    subroutine scld01(name,sc,maxnv,n,dval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: sc
    integer,intent(in) :: maxnv
    integer,intent(out) :: n
    double precision,dimension(*),intent(out) :: dval
    end subroutine scld01

    !> SCLK lookup of integer data, type 1
    subroutine scli01(name,sc,maxnv,n,ival)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: sc
    integer,intent(in) :: maxnv
    integer,intent(out) :: n
    integer,dimension(*),intent(out) :: ival
    end subroutine scli01

    !> SCLK name to ID code
    subroutine scn2id(clknam,clkid,found)
    import
    implicit none
    character(len=*),intent(in) :: clknam
    integer,intent(out) :: clkid
    logical,intent(out) :: found
    end subroutine scn2id

    !> Parse a spacecraft clock string
    subroutine scpars(sc,sclkch,error,msg,sclkdp)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: sclkch
    logical,intent(out) :: error
    character(len=*),intent(out) :: msg
    double precision,intent(out) :: sclkdp
    end subroutine scpars

    !> Spacecraft Clock Partition Information
    subroutine scpart(sc,nparts,pstart,pstop)
    import
    implicit none
    integer,intent(in) :: sc
    integer,intent(out) :: nparts
    double precision,dimension(*),intent(out) :: pstart
    double precision,dimension(*),intent(out) :: pstop
    end subroutine scpart

    !> Convert type 1 SCLK string to ticks
    subroutine scps01(sc,clkstr,error,msg,ticks)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: clkstr
    logical,intent(out) :: error
    character(len=*),intent(out) :: msg
    double precision,intent(out) :: ticks
    end subroutine scps01

    !> SCLK string to ET
    subroutine scs2e(sc,sclkch,et)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: sclkch
    double precision,intent(out) :: et
    end subroutine scs2e

    !> SCLK ticks to ET
    subroutine sct2e(sc,sclkdp,et)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: sclkdp
    double precision,intent(out) :: et
    end subroutine sct2e

    !> Ticks to ET, type 01
    subroutine scte01(sc,sclkdp,et)
    import
    implicit none
    integer,intent(in) :: sc
    double precision,intent(in) :: sclkdp
    double precision,intent(in) :: et
    end subroutine scte01

    !> Convert spacecraft clock string to ticks.
    subroutine sctiks(sc,clkstr,ticks)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: clkstr
    double precision,intent(out) :: ticks
    end subroutine sctiks

    !> Convert type 1 SCLK string to ticks
    subroutine sctk01(sc,clkstr,ticks)
    import
    implicit none
    integer,intent(in) :: sc
    character(len=*),intent(in) :: clkstr
    double precision,intent(out) :: ticks
    end subroutine sctk01

    !> SCLK type
    function sctype(sc)
    import
    implicit none
    integer,intent(in) :: sc
    integer :: sctype
    end function sctype

    !> Symmetric difference of two character sets
    subroutine sdiffc(a,b,c)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: a
    character(len=*),dimension(-5:*),intent(in) :: b
    character(len=*),dimension(-5:*),intent(out) :: c
    end subroutine sdiffc

    !> Symmetric difference of two double precision sets
    subroutine sdiffd(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine sdiffd

    !> Symmetric difference of two integer sets
    subroutine sdiffi(a,b,c)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: a
    integer,dimension(-5:*),intent(in) :: b
    integer,dimension(-5:*),intent(out) :: c
    end subroutine sdiffi

    !> String from pool
    subroutine sepool(item,fidx,contin,string,size,lidx,found)
    import
    implicit none
    character(len=*),intent(in) :: item
    integer,intent(in) :: fidx
    character(len=*),intent(in) :: contin
    character(len=*),intent(out) :: string
    integer,intent(out) :: size
    integer,intent(out) :: lidx
    logical,intent(out) :: found
    end subroutine sepool

    !> Compare character sets
    function setc(a,op,b)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: a
    character(len=*),intent(in) :: op
    character(len=*),dimension(-5:*),intent(in) :: b
    logical :: setc
    end function setc

    !> Compare double precision sets
    function setd(a,op,b)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    character(len=*),intent(in) :: op
    double precision,dimension(-5:*),intent(in) :: b
    logical :: setd
    end function setd

    !> Set Error Status
    function seterr(status)
    import
    implicit none
    logical,intent(in) :: status
    logical :: seterr
    end function seterr

    !> Compare integer sets
    function seti(a,op,b)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: a
    character(len=*),intent(in) :: op
    integer,dimension(-5:*),intent(in) :: b
    logical :: seti
    end function seti

    !> Set Long Error Message
    subroutine setmsg(msg)
    import
    implicit none
    character(len=*),intent(in) :: msg
    end subroutine setmsg

    !> Generic segements: Begin a fixed size segment.
    subroutine sgbwfs(handle,descr,segid,nconst,const,pktsiz,&
        &idxtyp)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nconst
    double precision,dimension(*),intent(in) :: const
    integer,dimension(*),intent(in) :: pktsiz
    integer,intent(in) :: idxtyp
    end subroutine sgbwfs

    !> Generic segements: Begin a variable size segment.
    subroutine sgbwvs(handle,descr,segid,nconst,const,idxtyp)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nconst
    double precision,dimension(*),intent(in) :: const
    integer,intent(in) :: idxtyp
    end subroutine sgbwvs

    !> Generic Segments: Fetch constants
    subroutine sgfcon(handle,descr,first,last,values)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(out) :: values
    end subroutine sgfcon

    !> Generic Segment: Fetch data packets
    subroutine sgfpkt(handle,descr,first,last,values,ends)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(out) :: values
    integer,dimension(*),intent(out) :: ends
    end subroutine sgfpkt

    !> Generic Segments: Fetch references
    subroutine sgfref(handle,descr,first,last,values)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: first
    integer,intent(in) :: last
    double precision,dimension(*),intent(out) :: values
    end subroutine sgfref

    !> Generic Segments: Fetch ref. value and index
    subroutine sgfrvi(handle,descr,x,value,indx,found)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: x
    double precision,intent(out) :: value
    integer,intent(out) :: indx
    logical,intent(out) :: found
    end subroutine sgfrvi

    !> Generic segments: Fetch meta data value
    subroutine sgmeta(handle,descr,mnemon,value)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    integer,intent(in) :: mnemon
    integer,intent(out) :: value
    end subroutine sgmeta

    !> Generic segements: Sequential writer.
    subroutine sgseqw(handle,descr,segid,nconst,const,npkts,&
        &pktsiz,pktdat,nrefs,refdat,idxtyp)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nconst
    double precision,dimension(*),intent(in) :: const
    integer,intent(in) :: npkts
    integer,dimension(*),intent(in) :: pktsiz
    double precision,dimension(*),intent(in) :: pktdat
    integer,intent(in) :: nrefs
    double precision,dimension(*),intent(in) :: refdat
    integer,intent(in) :: idxtyp
    end subroutine sgseqw

    !> Generic segements: End a segment.
    subroutine sgwes(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine sgwes

    !> Generic segements: Write fixed size packets.
    subroutine sgwfpk(handle,npkts,pktdat,nrefs,refdat)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: npkts
    double precision,dimension(*),intent(in) :: pktdat
    integer,intent(in) :: nrefs
    double precision,dimension(*),intent(in) :: refdat
    end subroutine sgwfpk

    !> Generic segement: Write variable size packets.
    subroutine sgwvpk(handle,npkts,pktsiz,pktdat,nrefs,refdat)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: npkts
    integer,dimension(*),intent(in) :: pktsiz
    double precision,dimension(*),intent(in) :: pktdat
    integer,intent(in) :: nrefs
    double precision,dimension(*),intent(in) :: refdat
    end subroutine sgwvpk

    !> Sharpen a rotation
    subroutine sharpr(rot)
    import
    implicit none
    double precision,dimension(3,3),intent(inout) :: rot
    end subroutine sharpr

    !> Shell sort a character array
    subroutine shellc(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    character(len=*),dimension(*),intent(inout) :: array
    end subroutine shellc

    !> Shell sort a double precision array
    subroutine shelld(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(*),intent(inout) :: array
    end subroutine shelld

    !> Shell sort an integer array
    subroutine shelli(ndim,array)
    import
    implicit none
    integer,intent(in) :: ndim
    integer,dimension(*),intent(inout) :: array
    end subroutine shelli

    !> Shift a character string
    subroutine shiftc(in,dir,nshift,fillc,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=1),intent(in) :: dir
    integer,intent(in) :: nshift
    character(len=1),intent(in) :: fillc
    character(len=*),intent(out) :: out
    end subroutine shiftc

    !> Shift left
    subroutine shiftl(in,nshift,fillc,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    integer,intent(in) :: nshift
    character(len=1),intent(in) :: fillc
    character(len=*),intent(out) :: out
    end subroutine shiftl

    !> Shift right
    subroutine shiftr(in,nshift,fillc,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    integer,intent(in) :: nshift
    character(len=1),intent(in) :: fillc
    character(len=*),intent(out) :: out
    end subroutine shiftr

    !> Retain significant digits
    subroutine sigdgt(in,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(out) :: out
    end subroutine sigdgt

    !> Signal Error Condition
    subroutine sigerr(msg)
    import
    implicit none
    character(len=*),intent(in) :: msg
    end subroutine sigerr

    !> Surface intercept
    subroutine sincpt(method,target,et,fixref,abcorr,obsrvr,dref&
        &,dvec,spoint,trgepc,srfvec,found)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: dref
    double precision,dimension(3),intent(in) :: dvec
    double precision,dimension(3),intent(out) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    logical,intent(out) :: found
    end subroutine sincpt

    !> Size of a character cell
    function sizec(cell)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: cell
    integer :: sizec
    end function sizec

    !> Size of a double precision cell
    function sized(cell)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: cell
    integer :: sized
    end function sized

    !> Size of an integer cell
    function sizei(cell)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: cell
    integer :: sizei
    end function sizei

    !> Same Sign Double Precision Numbers
    function smsgnd(x,y)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    logical :: smsgnd
    end function smsgnd

    !> Same Sign Integer Numbers
    function smsgni(x,y)
    import
    implicit none
    integer,intent(in) :: x
    integer,intent(in) :: y
    logical :: smsgni
    end function smsgni

    !> Some entries false?
    function somfls(logcls,n)
    import
    implicit none
    logical,dimension(*),intent(in) :: logcls
    integer,intent(in) :: n
    logical :: somfls
    end function somfls

    !> Some entries true?
    function somtru(logcls,n)
    import
    implicit none
    logical,dimension(*),intent(in) :: logcls
    integer,intent(in) :: n
    logical :: somtru
    end function somtru

    !> SPK and CK, ASCII to binary
    subroutine spca2b(text,binary)
    import
    implicit none
    character(len=*),intent(in) :: text
    character(len=*),intent(in) :: binary
    end subroutine spca2b

    !> SPK and CK, add comments
    subroutine spcac(handle,unit,bmark,emark)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: unit
    character(len=*),intent(in) :: bmark
    character(len=*),intent(in) :: emark
    end subroutine spcac

    !> SPK and CK, binary to ASCII
    subroutine spcb2a(binary,text)
    import
    implicit none
    character(len=*),intent(in) :: binary
    character(len=*),intent(in) :: text
    end subroutine spcb2a

    !> SPK and CK, binary to text
    subroutine spcb2t(binary,unit)
    import
    implicit none
    character(len=*),intent(in) :: binary
    integer,intent(in) :: unit
    end subroutine spcb2t

    !> SPK and CK, delete comments
    subroutine spcdc(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine spcdc

    !> SPK and CK, extract comments
    subroutine spcec(handle,unit)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: unit
    end subroutine spcec

    !> SPK or CK, open new file
    subroutine spcopn(spc,ifname,handle)
    import
    implicit none
    character(len=*),intent(in) :: spc
    character(len=*),intent(in) :: ifname
    integer,intent(out) :: handle
    end subroutine spcopn

    !> SPK and CK, read first line of comments
    subroutine spcrfl(handle,line,eoc)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(out) :: line
    logical,intent(out) :: eoc
    end subroutine spcrfl

    !> SPK and CK, read next line of comments
    subroutine spcrnl(line,eoc)
    import
    implicit none
    character(len=*),intent(out) :: line
    logical,intent(out) :: eoc
    end subroutine spcrnl

    !> SPK and CK, text to binary
    subroutine spct2b(unit,binary)
    import
    implicit none
    integer,intent(in) :: unit
    character(len=*),intent(in) :: binary
    end subroutine spct2b

    !> Seconds per day
    function spd()
    import
    implicit none
    double precision :: spd
    end function spd

    !> Spherical to cylindrical coordinates
    subroutine sphcyl(radius,colat,slong,r,long,z)
    import
    implicit none
    double precision,intent(in) :: radius
    double precision,intent(in) :: colat
    double precision,intent(in) :: slong
    double precision,intent(out) :: r
    double precision,intent(out) :: long
    double precision,intent(out) :: z
    end subroutine sphcyl

    !> Spherical to latitudinal coordinates
    subroutine sphlat(r,colat,longs,radius,long,lat)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: colat
    double precision,intent(in) :: longs
    double precision,intent(out) :: radius
    double precision,intent(out) :: long
    double precision,intent(out) :: lat
    end subroutine sphlat

    !> Spherical to rectangular coordinates
    subroutine sphrec(r,colat,long,rectan)
    import
    implicit none
    double precision,intent(in) :: r
    double precision,intent(in) :: colat
    double precision,intent(in) :: long
    double precision,dimension(3),intent(out) :: rectan
    end subroutine sphrec

    !> Spherical surface distance
    function sphsd(radius,long1,lat1,long2,lat2)
    import
    implicit none
    double precision,intent(in) :: radius
    double precision,intent(in) :: long1
    double precision,intent(in) :: lat1
    double precision,intent(in) :: long2
    double precision,intent(in) :: lat2
    double precision :: sphsd
    end function sphsd

    !> SPK type 14: Add data to a segment
    subroutine spk14a(handle,ncsets,coeffs,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: ncsets
    double precision,dimension(*),intent(in) :: coeffs
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spk14a

    !> SPK type 14: Begin a segment.
    subroutine spk14b(handle,segid,body,center,frame,first,last,&
        &chbdeg)
    import
    implicit none
    integer,intent(in) :: handle
    character(len=*),intent(in) :: segid
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    integer,intent(in) :: chbdeg
    end subroutine spk14b

    !> SPK type 14: End a segment.
    subroutine spk14e(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine spk14e

    !> S/P Kernel, aberration corrected state
    subroutine spkacs(targ,et,ref,abcorr,obs,starg,lt,dlt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    integer,intent(in) :: obs
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    double precision,intent(out) :: dlt
    end subroutine spkacs

    !> S/P Kernel, apparent position only
    subroutine spkapo(targ,et,ref,sobs,abcorr,ptarg,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    double precision,dimension(6),intent(in) :: sobs
    character(len=*),intent(in) :: abcorr
    double precision,dimension(3),intent(out) :: ptarg
    double precision,intent(out) :: lt
    end subroutine spkapo

    !> S/P Kernel, apparent state
    subroutine spkapp(targ,et,ref,sobs,abcorr,starg,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    double precision,dimension(6),intent(in) :: sobs
    character(len=*),intent(in) :: abcorr
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    end subroutine spkapp

    !> SPK, apparent state
    subroutine spkaps(targ,et,ref,abcorr,stobs,accobs,starg,lt,&
        &dlt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    double precision,dimension(6),intent(in) :: stobs
    double precision,dimension(3),intent(in) :: accobs
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    double precision,intent(out) :: dlt
    end subroutine spkaps

    !> SPK, Close file
    subroutine spkcls(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine spkcls

    !> SPK coverage
    subroutine spkcov(spk,idcode,cover)
    import
    implicit none
    character(len=*),intent(in) :: spk
    integer,intent(in) :: idcode
    double precision,dimension(-5:*),intent(inout) :: cover
    end subroutine spkcov

    !> SPK, constant position observer state
    subroutine spkcpo(target,et,outref,refloc,abcorr,obspos,&
        &obsctr,obsref,state,lt)
    import
    implicit none
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: outref
    character(len=*),intent(in) :: refloc
    character(len=*),intent(in) :: abcorr
    double precision,dimension(3),intent(in) :: obspos
    character(len=*),intent(in) :: obsctr
    character(len=*),intent(in) :: obsref
    double precision,dimension(6),intent(out) :: state
    double precision,intent(out) :: lt
    end subroutine spkcpo

    !> SPK, constant position target state
    subroutine spkcpt(trgpos,trgctr,trgref,et,outref,refloc,&
        &abcorr,obsrvr,state,lt)
    import
    implicit none
    double precision,dimension(3),intent(in) :: trgpos
    character(len=*),intent(in) :: trgctr
    character(len=*),intent(in) :: trgref
    double precision,intent(in) :: et
    character(len=*),intent(in) :: outref
    character(len=*),intent(in) :: refloc
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(6),intent(out) :: state
    double precision,intent(out) :: lt
    end subroutine spkcpt

    !> SPK, constant velocity observer state
    subroutine spkcvo(target,et,outref,refloc,abcorr,obssta,&
        &obsepc,obsctr,obsref,state,lt)
    import
    implicit none
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: outref
    character(len=*),intent(in) :: refloc
    character(len=*),intent(in) :: abcorr
    double precision,dimension(6),intent(in) :: obssta
    double precision,intent(in) :: obsepc
    character(len=*),intent(in) :: obsctr
    character(len=*),intent(in) :: obsref
    double precision,dimension(6),intent(out) :: state
    double precision,intent(out) :: lt
    end subroutine spkcvo

    !> SPK, constant velocity target state
    subroutine spkcvt(trgsta,trgepc,trgctr,trgref,et,outref,&
        &refloc,abcorr,obsrvr,state,lt)
    import
    implicit none
    double precision,dimension(6),intent(in) :: trgsta
    double precision,intent(in) :: trgepc
    character(len=*),intent(in) :: trgctr
    character(len=*),intent(in) :: trgref
    double precision,intent(in) :: et
    character(len=*),intent(in) :: outref
    character(len=*),intent(in) :: refloc
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(6),intent(out) :: state
    double precision,intent(out) :: lt
    end subroutine spkcvt

    !> S/P Kernel, evaluate, type 1
    subroutine spke01(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke01

    !> SPK, evaluate record, type 2
    subroutine spke02(et,record,xyzdot)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: xyzdot
    end subroutine spke02

    !> S/P Kernel, evaluate, type 3
    subroutine spke03(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke03

    !> Evaluate SPK record, type 5
    subroutine spke05(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke05

    !> S/P Kernel, evaluate, type 8
    subroutine spke08(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke08

    !> S/P Kernel, evaluate, type 9
    subroutine spke09(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(inout) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke09

    !> Evaluate SPK record, type 10
    subroutine spke10(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke10

    !> S/P Kernel, evaluate, type 12
    subroutine spke12(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke12

    !> S/P Kernel, evaluate, type 13
    subroutine spke13(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke13

    !> S/P Kernel, evaluate, type 14
    subroutine spke14(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke14

    !> Evaluate a type 15 SPK data record
    subroutine spke15(et,recin,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: recin
    double precision,dimension(6),intent(out) :: state
    end subroutine spke15

    !> Evaluate a type 17 SPK data record
    subroutine spke17(et,recin,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: recin
    double precision,dimension(6),intent(out) :: state
    end subroutine spke17

    !> S/P Kernel, evaluate, type 18
    subroutine spke18(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke18

    !> SPK, evaluate record, type 19
    subroutine spke19(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke19

    !> SPK, evaluate Chebyshev polynomials, type 20
    subroutine spke20(et,record,xyzdot)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: xyzdot
    end subroutine spke20

    !> S/P Kernel, evaluate, type 21
    subroutine spke21(et,record,state)
    import
    implicit none
    double precision,intent(in) :: et
    double precision,dimension(*),intent(in) :: record
    double precision,dimension(6),intent(out) :: state
    end subroutine spke21

    !> S/P Kernel, easy reader
    subroutine spkez(targ,et,ref,abcorr,obs,starg,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    integer,intent(in) :: obs
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    end subroutine spkez

    !> S/P Kernel, easy reader
    subroutine spkezp(targ,et,ref,abcorr,obs,ptarg,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    integer,intent(in) :: obs
    double precision,dimension(3),intent(out) :: ptarg
    double precision,intent(out) :: lt
    end subroutine spkezp

    !> S/P Kernel, easy reader
    subroutine spkezr(targ,et,ref,abcorr,obs,starg,lt)
    import
    implicit none
    character(len=*),intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obs
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    end subroutine spkezr

    !> S/P Kernel, geometric state
    subroutine spkgeo(targ,et,ref,obs,state,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    integer,intent(in) :: obs
    double precision,dimension(6),intent(out) :: state
    double precision,intent(out) :: lt
    end subroutine spkgeo

    !> S/P Kernel, geometric position
    subroutine spkgps(targ,et,ref,obs,pos,lt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    integer,intent(in) :: obs
    double precision,dimension(3),intent(out) :: pos
    double precision,intent(out) :: lt
    end subroutine spkgps

    !> S/P Kernel, Load ephemeris file
    subroutine spklef(fname,handle)
    import
    implicit none
    character(len=*),intent(in) :: fname
    integer,intent(out) :: handle
    end subroutine spklef

    !> S/P Kernel, light time corrected state
    subroutine spkltc(targ,et,ref,abcorr,stobs,starg,lt,dlt)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    double precision,dimension(6),intent(in) :: stobs
    double precision,dimension(6),intent(out) :: starg
    double precision,intent(out) :: lt
    double precision,intent(out) :: dlt
    end subroutine spkltc

    !> SPK objects
    subroutine spkobj(spk,ids)
    import
    implicit none
    character(len=*),intent(in) :: spk
    integer,dimension(-5:*),intent(inout) :: ids
    end subroutine spkobj

    !> SPK open for addition
    subroutine spkopa(file,handle)
    import
    implicit none
    character(len=*),intent(in) :: file
    integer,intent(out) :: handle
    end subroutine spkopa

    !> SPK, open new file.
    subroutine spkopn(name,ifname,ncomch,handle)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: ifname
    integer,intent(in) :: ncomch
    integer,intent(out) :: handle
    end subroutine spkopn

    !> SPK pack descriptor
    subroutine spkpds(body,center,frame,type,first,last,descr)
    import
    implicit none
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    integer,intent(in) :: type
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    double precision,dimension(*),intent(out) :: descr
    end subroutine spkpds

    !> S/P Kernel, position
    subroutine spkpos(targ,et,ref,abcorr,obs,ptarg,lt)
    import
    implicit none
    character(len=*),intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obs
    double precision,dimension(3),intent(out) :: ptarg
    double precision,intent(out) :: lt
    end subroutine spkpos

    !> S/P Kernel, position and velocity
    subroutine spkpv(handle,descr,et,ref,state,center)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    double precision,dimension(6),intent(out) :: state
    integer,intent(out) :: center
    end subroutine spkpv

    !> S/P Kernel, position and velocity
    subroutine spkpvn(handle,descr,et,ref,state,center)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    integer,intent(out) :: ref
    double precision,dimension(6),intent(out) :: state
    integer,intent(out) :: center
    end subroutine spkpvn

    !> Read SPK record from segment, type 1
    subroutine spkr01(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr01

    !> SPK, read record from segment, type 2
    subroutine spkr02(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr02

    !> SPK, read record from segment, type 3
    subroutine spkr03(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr03

    !> Read SPK record from segment, type 5
    subroutine spkr05(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr05

    !> Read SPK record from segment, type 8
    subroutine spkr08(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr08

    !> Read SPK record from segment, type 9
    subroutine spkr09(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr09

    !> SPK, read record from SPK type 10 segment
    subroutine spkr10(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr10

    !> Read SPK record from segment, type 12
    subroutine spkr12(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr12

    !> Read SPK record from segment, type 13
    subroutine spkr13(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr13

    !> Read SPK record from segment, type 14
    subroutine spkr14(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(*),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr14

    !> Read SPK record from segment, type 15
    subroutine spkr15(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr15

    !> Read SPK record from segment, type 17
    subroutine spkr17(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr17

    !> Read SPK record from segment, type 18
    subroutine spkr18(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr18

    !> SPK, read record from segment, type 19
    subroutine spkr19(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr19

    !> SPK, read record from segment, type 20
    subroutine spkr20(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr20

    !> Read SPK record from segment, type 21
    subroutine spkr21(handle,descr,et,record)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    double precision,intent(in) :: et
    double precision,dimension(*),intent(out) :: record
    end subroutine spkr21

    !> S/P Kernel, subset, type 1
    subroutine spks01(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks01

    !> S/P Kernel, subset, type 2
    subroutine spks02(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks02

    !> S/P Kernel, subset, type 3
    subroutine spks03(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks03

    !> S/P Kernel, subset, type 5
    subroutine spks05(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks05

    !> S/P Kernel, subset, type 8
    subroutine spks08(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks08

    !> S/P Kernel, subset, type 9
    subroutine spks09(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks09

    !> S/P Kernel, subset, type 10
    subroutine spks10(srchan,srcdsc,dsthan,dstdsc,dstsid)
    import
    implicit none
    integer,intent(in) :: srchan
    double precision,dimension(*),intent(in) :: srcdsc
    integer,intent(in) :: dsthan
    double precision,dimension(*),intent(in) :: dstdsc
    character(len=*),intent(in) :: dstsid
    end subroutine spks10

    !> S/P Kernel, subset, type 12
    subroutine spks12(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks12

    !> S/P Kernel, subset, type 13
    subroutine spks13(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks13

    !> S/P Kernel, subset, type 14
    subroutine spks14(srchan,srcdsc,dsthan,dstdsc,dstsid)
    import
    implicit none
    integer,intent(in) :: srchan
    double precision,dimension(*),intent(in) :: srcdsc
    integer,intent(in) :: dsthan
    double precision,dimension(*),intent(in) :: dstdsc
    character(len=*),intent(in) :: dstsid
    end subroutine spks14

    !> S/P Kernel, subset, type 15
    subroutine spks15(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks15

    !> S/P Kernel, subset, type 17
    subroutine spks17(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks17

    !> S/P Kernel, subset, type 18
    subroutine spks18(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks18

    !> S/P Kernel, subset, type 19
    subroutine spks19(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks19

    !> S/P Kernel, subset, type 20
    subroutine spks20(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks20

    !> S/P Kernel, subset, type 21
    subroutine spks21(handle,baddr,eaddr,begin,end)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: baddr
    integer,intent(in) :: eaddr
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    end subroutine spks21

    !> S/P Kernel, Select file and segment
    subroutine spksfs(body,et,handle,descr,ident,found)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: et
    integer,intent(out) :: handle
    double precision,dimension(*),intent(out) :: descr
    character(len=*),intent(out) :: ident
    logical,intent(out) :: found
    end subroutine spksfs

    !> S/P Kernel, solar system barycenter
    subroutine spkssb(targ,et,ref,starg)
    import
    implicit none
    integer,intent(in) :: targ
    double precision,intent(in) :: et
    character(len=*),intent(in) :: ref
    double precision,dimension(6),intent(out) :: starg
    end subroutine spkssb

    !> S/P Kernel, subset
    subroutine spksub(handle,descr,ident,begin,end,newh)
    import
    implicit none
    integer,intent(in) :: handle
    double precision,dimension(5),intent(in) :: descr
    character(len=*),intent(in) :: ident
    double precision,intent(in) :: begin
    double precision,intent(in) :: end
    integer,intent(in) :: newh
    end subroutine spksub

    !> SPK - unpack segment descriptor
    subroutine spkuds(descr,body,center,frame,type,first,last,&
        &begin,end)
    import
    implicit none
    double precision,dimension(*),intent(in) :: descr
    integer,intent(out) :: body
    integer,intent(out) :: center
    integer,intent(out) :: frame
    integer,intent(out) :: type
    double precision,intent(out) :: first
    double precision,intent(out) :: last
    integer,intent(out) :: begin
    integer,intent(out) :: end
    end subroutine spkuds

    !> S/P Kernel, Unload ephemeris file
    subroutine spkuef(handle)
    import
    implicit none
    integer,intent(in) :: handle
    end subroutine spkuef

    !> Write SPK segment, type 1
    subroutine spkw01(handle,body,center,frame,first,last,segid,&
        &n,dlines,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: n
    double precision,dimension(71,*),intent(in) :: dlines
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw01

    !> SPK, write segment, type 2
    subroutine spkw02(handle,body,center,frame,first,last,segid,&
        &intlen,n,polydg,cdata,btime)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: intlen
    integer,intent(in) :: n
    integer,intent(in) :: polydg
    double precision,dimension(*),intent(in) :: cdata
    double precision,intent(in) :: btime
    end subroutine spkw02

    !> SPK, write segment, type 3
    subroutine spkw03(handle,body,center,frame,first,last,segid,&
        &intlen,n,polydg,cdata,btime)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: intlen
    integer,intent(in) :: n
    integer,intent(in) :: polydg
    double precision,dimension(*),intent(in) :: cdata
    double precision,intent(in) :: btime
    end subroutine spkw03

    !> Write SPK segment, type 5
    subroutine spkw05(handle,body,center,frame,first,last,segid,&
        &gm,n,states,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: gm
    integer,intent(in) :: n
    double precision,dimension(6,*),intent(in) :: states
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw05

    !> Write SPK segment, type 8
    subroutine spkw08(handle,body,center,frame,first,last,segid,&
        &degree,n,states,epoch1,step)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: degree
    integer,intent(in) :: n
    double precision,dimension(6,*),intent(in) :: states
    double precision,intent(in) :: epoch1
    double precision,intent(in) :: step
    end subroutine spkw08

    !> Write SPK segment, type 9
    subroutine spkw09(handle,body,center,frame,first,last,segid,&
        &degree,n,states,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: degree
    integer,intent(in) :: n
    double precision,dimension(6,*),intent(in) :: states
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw09

    !> SPK - write a type 10 segment
    subroutine spkw10(handle,body,center,frame,first,last,segid,&
        &consts,n,elems,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,dimension(*),intent(in) :: consts
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: elems
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw10

    !> SPK, write segment, type 12
    subroutine spkw12(handle,body,center,frame,first,last,segid,&
        &degree,n,states,epoch1,step)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: degree
    integer,intent(in) :: n
    double precision,dimension(6,*),intent(in) :: states
    double precision,intent(in) :: epoch1
    double precision,intent(in) :: step
    end subroutine spkw12

    !> Write SPK segment, type 13
    subroutine spkw13(handle,body,center,frame,first,last,segid,&
        &degree,n,states,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: degree
    integer,intent(in) :: n
    double precision,dimension(6,*),intent(in) :: states
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw13

    !> SPK, write a type 15 segment
    subroutine spkw15(handle,body,center,frame,first,last,segid,&
        &epoch,tp,pa,p,ecc,j2flg,pv,gm,j2,radius)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: epoch
    double precision,dimension(3),intent(in) :: tp
    double precision,dimension(3),intent(in) :: pa
    double precision,intent(in) :: p
    double precision,intent(in) :: ecc
    double precision,intent(in) :: j2flg
    double precision,dimension(3),intent(in) :: pv
    double precision,intent(in) :: gm
    double precision,intent(in) :: j2
    double precision,intent(in) :: radius
    end subroutine spkw15

    !> SPK, write a type 17 segment
    subroutine spkw17(handle,body,center,frame,first,last,segid,&
        &epoch,eqel,rapol,decpol)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: epoch
    double precision,dimension(9),intent(in) :: eqel
    double precision,intent(in) :: rapol
    double precision,intent(in) :: decpol
    end subroutine spkw17

    !> Write SPK segment, type 18
    subroutine spkw18(handle,subtyp,body,center,frame,first,last&
        &,segid,degree,n,packts,epochs)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: subtyp
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: degree
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: packts
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw18

    !> Write SPK segment, type 19
    subroutine spkw19(handle,body,center,frame,first,last,segid,&
        &nintvl,npkts,subtps,degres,packts,epochs,ivlbds,sellst)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: nintvl
    integer,dimension(*),intent(in) :: npkts
    integer,dimension(*),intent(in) :: subtps
    integer,dimension(*),intent(in) :: degres
    double precision,dimension(*),intent(in) :: packts
    double precision,dimension(*),intent(in) :: epochs
    double precision,dimension(*),intent(in) :: ivlbds
    logical,intent(in) :: sellst
    end subroutine spkw19

    !> SPK, write segment, type 20
    subroutine spkw20(handle,body,center,frame,first,last,segid,&
        &intlen,n,polydg,cdata,dscale,tscale,initjd,initfr)
    import
    implicit none
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    double precision,intent(in) :: intlen
    integer,intent(in) :: n
    integer,intent(in) :: polydg
    double precision,dimension(*),intent(in) :: cdata
    double precision,intent(in) :: dscale
    double precision,intent(in) :: tscale
    double precision,intent(in) :: initjd
    double precision,intent(in) :: initfr
    end subroutine spkw20

    !> Write SPK segment, type 21
    subroutine spkw21(handle,body,center,frame,first,last,segid,&
        &n,dlsize,dlines,epochs)
    import
    implicit none
    integer,intent(in) :: dlsize
    integer,intent(in) :: handle
    integer,intent(in) :: body
    integer,intent(in) :: center
    character(len=*),intent(in) :: frame
    double precision,intent(in) :: first
    double precision,intent(in) :: last
    character(len=*),intent(in) :: segid
    integer,intent(in) :: n
    double precision,dimension(dlsize,*),intent(in) :: dlines
    double precision,dimension(*),intent(in) :: epochs
    end subroutine spkw21

    !> Surface and body ID codes to surface string
    subroutine srfc2s(code,bodyid,srfstr,isname)
    import
    implicit none
    integer,intent(in) :: code
    integer,intent(in) :: bodyid
    character(len=*),intent(out) :: srfstr
    logical,intent(out) :: isname
    end subroutine srfc2s

    !> Surface ID and body string to surface string
    subroutine srfcss(code,bodstr,srfstr,isname)
    import
    implicit none
    integer,intent(in) :: code
    character(len=*),intent(in) :: bodstr
    character(len=*),intent(out) :: srfstr
    logical,intent(out) :: isname
    end subroutine srfcss

    !> Map surface points to outward normal vectors
    subroutine srfnrm(method,target,et,fixref,npts,srfpts,normls&
        &)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    integer,intent(in) :: npts
    double precision,dimension(3,*),intent(in) :: srfpts
    double precision,dimension(3,*),intent(out) :: normls
    end subroutine srfnrm

    !> Surface to rectangular coordinates
    subroutine srfrec(body,long,lat,rectan)
    import
    implicit none
    integer,intent(in) :: body
    double precision,intent(in) :: long
    double precision,intent(in) :: lat
    double precision,dimension(3),intent(out) :: rectan
    end subroutine srfrec

    !> Surface and body strings to surface ID code
    subroutine srfs2c(srfstr,bodstr,code,found)
    import
    implicit none
    character(len=*),intent(in) :: srfstr
    character(len=*),intent(in) :: bodstr
    integer,intent(out) :: code
    logical,intent(out) :: found
    end subroutine srfs2c

    !> Surface string and body ID code to surface ID code
    subroutine srfscc(srfstr,bodyid,code,found)
    import
    implicit none
    character(len=*),intent(in) :: srfstr
    integer,intent(in) :: bodyid
    integer,intent(out) :: code
    logical,intent(out) :: found
    end subroutine srfscc

    !> Surface intercept point
    subroutine srfxpt(method,target,et,abcorr,obsrvr,dref,dvec,&
        &spoint,dist,trgepc,obspos,found)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    character(len=*),intent(in) :: dref
    double precision,dimension(3),intent(in) :: dvec
    double precision,dimension(3),intent(out) :: spoint
    double precision,intent(out) :: dist
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: obspos
    logical,intent(out) :: found
    end subroutine srfxpt

    !> Set the size of a character cell
    subroutine ssizec(size,cell)
    import
    implicit none
    integer,intent(in) :: size
    character(len=*),dimension(-5:*),intent(out) :: cell
    end subroutine ssizec

    !> Set the size of a double precision cell
    subroutine ssized(size,cell)
    import
    implicit none
    integer,intent(in) :: size
    double precision,dimension(-5:*),intent(out) :: cell
    end subroutine ssized

    !> Set the size of an integer cell
    subroutine ssizei(size,cell)
    import
    implicit none
    integer,intent(in) :: size
    integer,dimension(-5:*),intent(out) :: cell
    end subroutine ssizei

    !> STAR catalog type 1, check whether type 1
    subroutine stcc01(catfnm,tabnam,istyp1,errmsg)
    import
    implicit none
    character(len=*),intent(in) :: catfnm
    character(len=*),intent(out) :: tabnam
    logical,intent(out) :: istyp1
    character(len=*),intent(out) :: errmsg
    end subroutine stcc01

    !> STAR catalog type 1, find stars in RA-DEC box
    subroutine stcf01(catnam,westra,eastra,sthdec,nthdec,nstars)
    import
    implicit none
    character(len=*),intent(in) :: catnam
    double precision,intent(in) :: westra
    double precision,intent(in) :: eastra
    double precision,intent(in) :: sthdec
    double precision,intent(in) :: nthdec
    integer,intent(out) :: nstars
    end subroutine stcf01

    !> STAR catalog type 1, get star data
    subroutine stcg01(index,ra,dec,rasig,decsig,catnum,sptype,&
        &vmag)
    import
    implicit none
    integer,intent(in) :: index
    double precision,intent(out) :: ra
    double precision,intent(out) :: dec
    double precision,intent(out) :: rasig
    double precision,intent(out) :: decsig
    integer,intent(out) :: catnum
    character(len=*),intent(out) :: sptype
    double precision,intent(out) :: vmag
    end subroutine stcg01

    !> STAR catalog type 1, load catalog file
    subroutine stcl01(catfnm,tabnam,handle)
    import
    implicit none
    character(len=*),intent(in) :: catfnm
    character(len=*),intent(out) :: tabnam
    integer,intent(out) :: handle
    end subroutine stcl01

    !> Standard IO
    subroutine stdio(name,unit)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: unit
    end subroutine stdio

    !> Stellar Aberration
    subroutine stelab(pobj,vobs,appobj)
    import
    implicit none
    double precision,dimension(3),intent(in) :: pobj
    double precision,dimension(3),intent(in) :: vobs
    double precision,dimension(3),intent(out) :: appobj
    end subroutine stelab

    !> Stellar aberration, transmission case
    subroutine stlabx(pobj,vobs,corpos)
    import
    implicit none
    double precision,dimension(3),intent(in) :: pobj
    double precision,dimension(3),intent(in) :: vobs
    double precision,dimension(3),intent(out) :: corpos
    end subroutine stlabx

    !> String from pool
    subroutine stpool(item,nth,contin,string,size,found)
    import
    implicit none
    character(len=*),intent(in) :: item
    integer,intent(in) :: nth
    character(len=*),intent(in) :: contin
    character(len=*),intent(out) :: string
    integer,intent(out) :: size
    logical,intent(out) :: found
    end subroutine stpool

    !> String to ET
    subroutine str2et(string,et)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,intent(out) :: et
    end subroutine str2et

    !> Sub-observer point
    subroutine subpnt(method,target,et,fixref,abcorr,obsrvr,&
        &spoint,trgepc,srfvec)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(out) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    end subroutine subpnt

    !> Sub-observer point
    subroutine subpt(method,target,et,abcorr,obsrvr,spoint,alt)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(out) :: spoint
    double precision,intent(out) :: alt
    end subroutine subpt

    !> Sub-solar point
    subroutine subslr(method,target,et,fixref,abcorr,obsrvr,&
        &spoint,trgepc,srfvec)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(out) :: spoint
    double precision,intent(out) :: trgepc
    double precision,dimension(3),intent(out) :: srfvec
    end subroutine subslr

    !> Sub-solar point
    subroutine subsol(method,target,et,abcorr,obsrvr,spoint)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(out) :: spoint
    end subroutine subsol

    !> Suffix a character string
    subroutine suffix(suff,spaces,string)
    import
    implicit none
    character(len=*),intent(in) :: suff
    integer,intent(in) :: spaces
    character(len=*),intent(inout) :: string
    end subroutine suffix

    !> Sum of a double precision array
    function sumad(array,n)
    import
    implicit none
    double precision,dimension(*),intent(in) :: array
    integer,intent(in) :: n
    double precision :: sumad
    end function sumad

    !> Sum of an integer array
    function sumai(array,n)
    import
    implicit none
    integer,dimension(*),intent(in) :: array
    integer,intent(in) :: n
    integer :: sumai
    end function sumai

    !> Surface normal vector on an ellipsoid
    subroutine surfnm(a,b,c,point,normal)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(in) :: point
    double precision,dimension(3),intent(out) :: normal
    end subroutine surfnm

    !> Surface point on an ellipsoid
    subroutine surfpt(positn,u,a,b,c,point,found)
    import
    implicit none
    double precision,dimension(3),intent(in) :: positn
    double precision,dimension(3),intent(in) :: u
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(3),intent(out) :: point
    logical,intent(out) :: found
    end subroutine surfpt

    !> Surface point and velocity
    subroutine surfpv(stvrtx,stdir,a,b,c,stx,found)
    import
    implicit none
    double precision,dimension(6),intent(in) :: stvrtx
    double precision,dimension(6),intent(in) :: stdir
    double precision,intent(in) :: a
    double precision,intent(in) :: b
    double precision,intent(in) :: c
    double precision,dimension(6),intent(out) :: stx
    logical,intent(out) :: found
    end subroutine surfpv

    !> Swap array, character
    subroutine swapac(n,locn,m,locm,array)
    import
    implicit none
    integer,intent(in) :: n
    integer,intent(in) :: locn
    integer,intent(in) :: m
    integer,intent(in) :: locm
    character(len=*),dimension(*),intent(inout) :: array
    end subroutine swapac

    !> Swap elements within a DP array
    subroutine swapad(n,locn,m,locm,array)
    import
    implicit none
    integer,intent(in) :: n
    integer,intent(in) :: locn
    integer,intent(in) :: m
    integer,intent(in) :: locm
    double precision,dimension(*),intent(inout) :: array
    end subroutine swapad

    !> Swap elements within an integer array
    subroutine swapai(n,locn,m,locm,array)
    import
    implicit none
    integer,intent(in) :: n
    integer,intent(in) :: locn
    integer,intent(in) :: m
    integer,intent(in) :: locm
    integer,dimension(*),intent(inout) :: array
    end subroutine swapai

    !> Swap character values
    subroutine swapc(a,b)
    import
    implicit none
    character(len=*),intent(inout) :: a
    character(len=*),intent(inout) :: b
    end subroutine swapc

    !> Swap double precision values
    subroutine swapd(a,b)
    import
    implicit none
    double precision,intent(inout) :: a
    double precision,intent(inout) :: b
    end subroutine swapd

    !> Swap integer values
    subroutine swapi(a,b)
    import
    implicit none
    integer,intent(inout) :: a
    integer,intent(inout) :: b
    end subroutine swapi

    !> Set watch on a pool variable
    subroutine swpool(agent,nnames,names)
    import
    implicit none
    character(len=*),intent(in) :: agent
    integer,intent(in) :: nnames
    character(len=*),dimension(*),intent(in) :: names
    end subroutine swpool

    !> State Transformation Matrix
    subroutine sxform(from,to,et,xform)
    import
    implicit none
    character(len=*),intent(in) :: from
    character(len=*),intent(in) :: to
    double precision,intent(in) :: et
    double precision,dimension(6,6),intent(out) :: xform
    end subroutine sxform

    !> Delete a symbol from the symbol table
    subroutine sydelc(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine sydelc

    !> Delete a symbol from a symbol table
    subroutine sydeld(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine sydeld

    !> Delete a symbol from a symbol table
    subroutine sydeli(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine sydeli

    !> Return the dimension of a symbol
    function sydimc(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    integer :: sydimc
    end function sydimc

    !> Return the dimension of a symbol
    function sydimd(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    integer :: sydimd
    end function sydimd

    !> Return the dimension of a symbol
    function sydimi(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    integer :: sydimi
    end function sydimi

    !> Create a duplicate of a symbol
    subroutine sydupc(name,copy,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: copy
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine sydupc

    !> Create a duplicate of a symbol
    subroutine sydupd(name,copy,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: copy
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine sydupd

    !> Create a duplicate of a symbol
    subroutine sydupi(name,copy,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: copy
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine sydupi

    !> Enqueue a value onto a symbol
    subroutine syenqc(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine syenqc

    !> Enqueue a value onto a symbol
    subroutine syenqd(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    double precision,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine syenqd

    !> Enqueue a value onto a symbol
    subroutine syenqi(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine syenqi

    !> Fetch the Nth symbol in the table
    subroutine syfetc(nth,tabsym,tabptr,tabval,name,found)
    import
    implicit none
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    character(len=*),dimension(-5:*),intent(in) :: tabval
    character(len=*),intent(out) :: name
    logical,intent(out) :: found
    end subroutine syfetc

    !> Fetch the Nth symbol in the table
    subroutine syfetd(nth,tabsym,tabptr,tabval,name,found)
    import
    implicit none
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    double precision,dimension(-5:*),intent(in) :: tabval
    character(len=*),intent(out) :: name
    logical,intent(out) :: found
    end subroutine syfetd

    !> Fetch the Nth symbol in the table
    subroutine syfeti(nth,tabsym,tabptr,tabval,name,found)
    import
    implicit none
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    integer,dimension(-5:*),intent(in) :: tabval
    character(len=*),intent(out) :: name
    logical,intent(out) :: found
    end subroutine syfeti

    !> Return all components for a symbol
    subroutine sygetc(name,tabsym,tabptr,tabval,n,values,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    character(len=*),dimension(-5:*),intent(in) :: tabval
    integer,intent(out) :: n
    character(len=*),dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine sygetc

    !> Return all components for a symbol
    subroutine sygetd(name,tabsym,tabptr,tabval,n,values,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    double precision,dimension(-5:*),intent(in) :: tabval
    integer,intent(out) :: n
    double precision,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine sygetd

    !> Return all components for a symbol
    subroutine sygeti(name,tabsym,tabptr,tabval,n,values,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    integer,dimension(-5:*),intent(in) :: tabval
    integer,intent(out) :: n
    integer,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine sygeti

    !> Return Nth value associated with the symbol
    subroutine synthc(name,nth,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    character(len=*),dimension(-5:*),intent(in) :: tabval
    character(len=*),intent(out) :: value
    logical,intent(out) :: found
    end subroutine synthc

    !> Return the Nth component of a symbol
    subroutine synthd(name,nth,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    double precision,dimension(-5:*),intent(in) :: tabval
    double precision,intent(out) :: value
    logical,intent(out) :: found
    end subroutine synthd

    !> Return the Nth component of a symbol
    subroutine synthi(name,nth,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: nth
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    integer,dimension(-5:*),intent(in) :: tabval
    integer,intent(out) :: value
    logical,intent(out) :: found
    end subroutine synthi

    !> Order the components of a single symbol
    subroutine syordc(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine syordc

    !> Order the components of a single symbol
    subroutine syordd(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine syordd

    !> Order the components of a single symbol
    subroutine syordi(name,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine syordi

    !> Pop a value from a particular symbol
    subroutine sypopc(name,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    character(len=*),intent(out) :: value
    logical,intent(out) :: found
    end subroutine sypopc

    !> Pop a value from a particular symbol
    subroutine sypopd(name,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    double precision,intent(out) :: value
    logical,intent(out) :: found
    end subroutine sypopd

    !> Pop a value from a particular symbol
    subroutine sypopi(name,tabsym,tabptr,tabval,value,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    integer,intent(out) :: value
    logical,intent(out) :: found
    end subroutine sypopi

    !> Push a value onto a particular symbol
    subroutine sypshc(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine sypshc

    !> Push a value onto a particular symbol
    subroutine sypshd(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    double precision,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine sypshd

    !> Push a value onto a particular symbol
    subroutine sypshi(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine sypshi

    !> Set the values associated with a symbol
    subroutine syputc(name,values,n,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),dimension(*),intent(in) :: values
    integer,intent(in) :: n
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine syputc

    !> Set the values associated with a symbol
    subroutine syputd(name,values,n,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    double precision,dimension(*),intent(in) :: values
    integer,intent(in) :: n
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine syputd

    !> Set the values associated with a symbol
    subroutine syputi(name,values,n,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,dimension(*),intent(in) :: values
    integer,intent(in) :: n
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine syputi

    !> Rename an existing symbol
    subroutine syrenc(old,new,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: old
    character(len=*),intent(in) :: new
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine syrenc

    !> Rename an existing symbol
    subroutine syrend(old,new,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: old
    character(len=*),intent(in) :: new
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine syrend

    !> Rename an existing symbol
    subroutine syreni(old,new,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: old
    character(len=*),intent(in) :: new
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine syreni

    !> Select a subset of the values of a symbol
    subroutine syselc(name,begin,end,tabsym,tabptr,tabval,values&
        &,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: begin
    integer,intent(in) :: end
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    character(len=*),dimension(-5:*),intent(in) :: tabval
    character(len=*),dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine syselc

    !> Select a subset of the values of a symbol
    subroutine syseld(name,begin,end,tabsym,tabptr,tabval,values&
        &,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: begin
    integer,intent(in) :: end
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    double precision,dimension(-5:*),intent(in) :: tabval
    double precision,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine syseld

    !> Select a subset of the values of a symbol
    subroutine syseli(name,begin,end,tabsym,tabptr,tabval,values&
        &,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: begin
    integer,intent(in) :: end
    character(len=*),dimension(-5:*),intent(in) :: tabsym
    integer,dimension(-5:*),intent(in) :: tabptr
    integer,dimension(-5:*),intent(in) :: tabval
    integer,dimension(*),intent(out) :: values
    logical,intent(out) :: found
    end subroutine syseli

    !> Set the value associated with a symbol
    subroutine sysetc(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine sysetc

    !> Set the value associated with a symbol
    subroutine sysetd(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    double precision,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine sysetd

    !> Set the value associated with a symbol
    subroutine syseti(name,value,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: value
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine syseti

    !> Transpose two values associated with a symbol
    subroutine sytrnc(name,i,j,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: i
    integer,intent(in) :: j
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    character(len=*),dimension(-5:*),intent(inout) :: tabval
    end subroutine sytrnc

    !> Transpose two values associated with a symbol
    subroutine sytrnd(name,i,j,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: i
    integer,intent(in) :: j
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine sytrnd

    !> Transpose two values associated with a symbol
    subroutine sytrni(name,i,j,tabsym,tabptr,tabval)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(in) :: i
    integer,intent(in) :: j
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    integer,dimension(-5:*),intent(inout) :: tabval
    end subroutine sytrni

    !> Get size limitations of the kernel pool
    subroutine szpool(name,n,found)
    import
    implicit none
    character(len=*),intent(in) :: name
    integer,intent(out) :: n
    logical,intent(out) :: found
    end subroutine szpool

    !> Time components are checked
    subroutine tchckd(type)
    import
    implicit none
    character(len=*),intent(out) :: type
    end subroutine tchckd

    !> Time Check
    subroutine tcheck(tvec,type,mods,modify,ok,error)
    import
    implicit none
    double precision,dimension(*),intent(in) :: tvec
    character(len=*),intent(in) :: type
    logical,intent(in) :: mods
    character(len=*),dimension(*),intent(in) :: modify
    logical,intent(out) :: ok
    character(len=*),intent(out) :: error
    end subroutine tcheck

    !> Terminator points on an extended object
    subroutine termpt(method,ilusrc,target,et,fixref,abcorr,&
        &corloc,obsrvr,refvec,rolstp,ncuts,schstp,soltol,maxn,npts,points,&
        &epochs,trmvcs)
    import
    implicit none
    character(len=*),intent(in) :: method
    character(len=*),intent(in) :: ilusrc
    character(len=*),intent(in) :: target
    double precision,intent(in) :: et
    character(len=*),intent(in) :: fixref
    character(len=*),intent(in) :: abcorr
    character(len=*),intent(in) :: corloc
    character(len=*),intent(in) :: obsrvr
    double precision,dimension(3),intent(in) :: refvec
    double precision,intent(in) :: rolstp
    integer,intent(in) :: ncuts
    double precision,intent(in) :: schstp
    double precision,intent(in) :: soltol
    integer,intent(in) :: maxn
    integer,dimension(*),intent(out) :: npts
    double precision,dimension(3,*),intent(out) :: points
    double precision,dimension(*),intent(out) :: epochs
    double precision,dimension(3,*),intent(out) :: trmvcs
    end subroutine termpt

    !> Time --- Expand year
    subroutine texpyr(year)
    import
    implicit none
    integer,intent(inout) :: year
    end subroutine texpyr

    !> Time Software Defaults
    subroutine timdef(action,item,value)
    import
    implicit none
    character(len=*),intent(in) :: action
    character(len=*),intent(in) :: item
    character(len=*),intent(inout) :: value
    end subroutine timdef

    !> Time Output
    subroutine timout(et,pictur,output)
    import
    implicit none
    double precision,intent(in) :: et
    character(len=*),intent(in) :: pictur
    character(len=*),intent(out) :: output
    end subroutine timout

    !> Transformation, inertial position to bodyfixed
    subroutine tipbod(ref,body,et,tipm)
    import
    implicit none
    character(len=*),intent(in) :: ref
    integer,intent(in) :: body
    double precision,intent(in) :: et
    double precision,dimension(3,3),intent(out) :: tipm
    end subroutine tipbod

    !> Transformation, inertial state to bodyfixed
    subroutine tisbod(ref,body,et,tsipm)
    import
    implicit none
    character(len=*),intent(in) :: ref
    integer,intent(in) :: body
    double precision,intent(in) :: et
    double precision,dimension(6,6),intent(out) :: tsipm
    end subroutine tisbod

    !> Text kernel frame transformation
    subroutine tkfram(id,rot,frame,found)
    import
    implicit none
    integer,intent(in) :: id
    double precision,dimension(3,3),intent(out) :: rot
    integer,intent(out) :: frame
    logical,intent(out) :: found
    end subroutine tkfram

    !> Toolkit version strings
    subroutine tkvrsn(item,verstr)
    import
    implicit none
    character(len=*),intent(in) :: item
    character(len=*),intent(out) :: verstr
    end subroutine tkvrsn

    !> To Standard Output
    subroutine tostdo(line)
    import
    implicit none
    character(len=*),intent(in) :: line
    end subroutine tostdo

    !> Touch a variable
    function touchc(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=1) :: touchc
    end function touchc

    !> Touch a variable
    function touchd(dp)
    import
    implicit none
    double precision,intent(in) :: dp
    double precision :: touchd
    end function touchd

    !> Touch a variable
    function touchi(int)
    import
    implicit none
    integer,intent(in) :: int
    integer :: touchi
    end function touchi

    !> Touch a variable
    function touchl(log)
    import
    implicit none
    logical,intent(in) :: log
    logical :: touchl
    end function touchl

    !> Parse check---check format of strings
    subroutine tparch(type)
    import
    implicit none
    character(len=*),intent(in) :: type
    end subroutine tparch

    !> Parse a UTC time string
    subroutine tparse(string,sp2000,error)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,intent(out) :: sp2000
    character(len=*),intent(out) :: error
    end subroutine tparse

    !> Time string ---parse to a time vector
    subroutine tpartv(string,tvec,ntvec,type,modify,mods,yabbrv,&
        &succes,pictur,error)
    import
    implicit none
    character(len=*),intent(in) :: string
    double precision,dimension(*),intent(out) :: tvec
    integer,intent(out) :: ntvec
    character(len=*),intent(out) :: type
    character(len=*),dimension(*),intent(out) :: modify
    logical,intent(out) :: mods
    logical,intent(out) :: yabbrv
    logical,intent(out) :: succes
    character(len=*),intent(out) :: pictur
    character(len=*),intent(out) :: error
    end subroutine tpartv

    !> Create a Time Format Picture
    subroutine tpictr(sample,pictur,ok,error)
    import
    implicit none
    character(len=*),intent(in) :: sample
    character(len=*),intent(out) :: pictur
    logical,intent(out) :: ok
    character(len=*),intent(out) :: error
    end subroutine tpictr

    !> Trace of a 3x3 matrix
    function trace(matrix)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: matrix
    double precision :: trace
    end function trace

    !> Trace of a 3x3 matrix
    function traceg(matrix,ndim)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim,ndim),intent(in) :: matrix
    double precision :: traceg
    end function traceg

    !> Time --- set year expansion boundaries
    subroutine tsetyr(year)
    import
    implicit none
    integer,intent(in) :: year
    end subroutine tsetyr

    !> Time transformation
    subroutine ttrans(from,to,tvec)
    import
    implicit none
    character(len=*),intent(in) :: from
    character(len=*),intent(in) :: to
    double precision,dimension(10),intent(inout) :: tvec
    end subroutine ttrans

    !> Twice the value of pi
    function twopi()
    import
    implicit none
    double precision :: twopi
    end function twopi

    !> Two vectors defining an orthonormal frame
    subroutine twovec(axdef,indexa,plndef,indexp,mout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: axdef
    integer,intent(in) :: indexa
    double precision,dimension(3),intent(in) :: plndef
    integer,intent(in) :: indexp
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine twovec

    !> Two states defining a frame transformation
    subroutine twovxf(axdef,indexa,plndef,indexp,xform)
    import
    implicit none
    double precision,dimension(6),intent(in) :: axdef
    integer,intent(in) :: indexa
    double precision,dimension(6),intent(in) :: plndef
    integer,intent(in) :: indexp
    double precision,dimension(6,6),intent(out) :: xform
    end subroutine twovxf

    !> Seconds per tropical year
    function tyear()
    import
    implicit none
    double precision :: tyear
    end function tyear

    !> Convert to uppercase
    subroutine ucase(in,out)
    import
    implicit none
    character(len=*),intent(in) :: in
    character(len=*),intent(out) :: out
    end subroutine ucase

    !> Unitized cross product, 3x3
    subroutine ucrss(v1,v2,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(out) :: vout
    end subroutine ucrss

    !> Derivative of function less than zero, df(x)/dx < 0
    subroutine uddc(udfunc,x,dx,isdecr)
    import
    implicit none
    external udfunc
    double precision,intent(in) :: x
    double precision,intent(in) :: dx
    logical,intent(out) :: isdecr
    end subroutine uddc

    !> First derivative of a function, df(x)/dx
    subroutine uddf(udfunc,x,dx,deriv)
    import
    implicit none
    external udfunc
    double precision,intent(in) :: x
    double precision,intent(in) :: dx
    double precision,intent(out) :: deriv
    end subroutine uddf

    !> Dummy function for UDFUNS
    subroutine udf(x,value)
    import
    implicit none
    double precision,intent(inout) :: x
    double precision,intent(inout) :: value
    end subroutine udf

    !> Union two character sets
    subroutine unionc(a,b,c)
    import
    implicit none
    character(len=*),dimension(-5:*),intent(in) :: a
    character(len=*),dimension(-5:*),intent(in) :: b
    character(len=*),dimension(-5:*),intent(out) :: c
    end subroutine unionc

    !> Union two double precision sets
    subroutine uniond(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine uniond

    !> Union two integer sets
    subroutine unioni(a,b,c)
    import
    implicit none
    integer,dimension(-5:*),intent(in) :: a
    integer,dimension(-5:*),intent(in) :: b
    integer,dimension(-5:*),intent(out) :: c
    end subroutine unioni

    !> Uniform time scale transformation
    function unitim(epoch,insys,outsys)
    import
    implicit none
    double precision,intent(in) :: epoch
    character(len=*),intent(in) :: insys
    character(len=*),intent(in) :: outsys
    double precision :: unitim
    end function unitim

    !> Unload a kernel
    subroutine unload(file)
    import
    implicit none
    character(len=*),intent(in) :: file
    end subroutine unload

    !> Unit vector and norm, 3 dimensional
    subroutine unorm(v1,vout,vmag)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(out) :: vout
    double precision,intent(out) :: vmag
    end subroutine unorm

    !> Unit vector and norm, 3 dimensional
    subroutine unormg(v1,ndim,vout,vmag)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: v1
    double precision,dimension(ndim),intent(out) :: vout
    double precision,intent(out) :: vmag
    end subroutine unormg

    !> UTC to Ephemeris Time
    subroutine utc2et(utcstr,et)
    import
    implicit none
    character(len=*),intent(in) :: utcstr
    double precision,intent(out) :: et
    end subroutine utc2et

    !> Vector addition, 3 dimensional
    subroutine vadd(v1,v2,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(out) :: vout
    end subroutine vadd

    !> Vector addition, 3 dimensional
    subroutine vaddg(v1,v2,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: v1
    double precision,dimension(ndim),intent(in) :: v2
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vaddg

    !> Validate a character set
    subroutine validc(size,n,a)
    import
    implicit none
    integer,intent(in) :: size
    integer,intent(in) :: n
    character(len=*),dimension(-5:*),intent(inout) :: a
    end subroutine validc

    !> Validate a double precision set
    subroutine validd(size,n,a)
    import
    implicit none
    integer,intent(in) :: size
    integer,intent(in) :: n
    double precision,dimension(-5:*),intent(inout) :: a
    end subroutine validd

    !> Validate an integer set
    subroutine validi(size,n,a)
    import
    implicit none
    integer,intent(in) :: size
    integer,intent(in) :: n
    integer,dimension(-5:*),intent(inout) :: a
    end subroutine validi

    !> Vector cross product, 3 dimensions
    subroutine vcrss(v1,v2,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(out) :: vout
    end subroutine vcrss

    !> Vector distance
    function vdist(v1,v2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision :: vdist
    end function vdist

    !> Vector distance
    function vdistg(v1,v2,ndim)
    import
    implicit none
    double precision,dimension(*),intent(in) :: v1
    double precision,dimension(*),intent(in) :: v2
    integer,intent(in) :: ndim
    double precision :: vdistg
    end function vdistg

    !> Vector dot product, 3 dimensions
    function vdot(v1,v2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision :: vdot
    end function vdot

    !> Vector dot product, 3 dimensions
    function vdotg(v1,v2,ndim)
    import
    implicit none
    double precision,dimension(*),intent(in) :: v1
    double precision,dimension(*),intent(in) :: v2
    integer,intent(in) :: ndim
    double precision :: vdotg
    end function vdotg

    !> Vector equality, 3 dimensions
    subroutine vequ(vin,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vin
    double precision,dimension(3),intent(out) :: vout
    end subroutine vequ

    !> Vector equality, 3 dimensions
    subroutine vequg(vin,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: vin
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vequg

    !> "V-Hat", unit vector along V, 3 dimensions
    subroutine vhat(v1,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(out) :: vout
    end subroutine vhat

    !> "V-Hat", unit vector along V, 3 dimensions
    subroutine vhatg(v1,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: v1
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vhatg

    !> "V-Hat", unit vector along V, 3 dimensions
    subroutine vhatip(v)
    import
    implicit none
    double precision,dimension(3),intent(inout) :: v
    end subroutine vhatip

    !> Vector linear combination, 3 dimensions
    subroutine vlcom3(a,v1,b,v2,c,v3,sum)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,dimension(3),intent(in) :: v1
    double precision,intent(in) :: b
    double precision,dimension(3),intent(in) :: v2
    double precision,intent(in) :: c
    double precision,dimension(3),intent(in) :: v3
    double precision,dimension(3),intent(out) :: sum
    end subroutine vlcom3

    !> Vector linear combination, 3 dimensions
    subroutine vlcom(a,v1,b,v2,sum)
    import
    implicit none
    double precision,intent(in) :: a
    double precision,dimension(3),intent(in) :: v1
    double precision,intent(in) :: b
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(out) :: sum
    end subroutine vlcom

    !> Vector linear combination, 3 dimensions
    subroutine vlcomg(n,a,v1,b,v2,sum)
    import
    implicit none
    integer,intent(in) :: n
    double precision,intent(in) :: a
    double precision,dimension(n),intent(in) :: v1
    double precision,intent(in) :: b
    double precision,dimension(n),intent(in) :: v2
    double precision,dimension(n),intent(out) :: sum
    end subroutine vlcomg

    !> Minus V, "-V", general dimension
    subroutine vminug(vin,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: vin
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vminug

    !> Minus V, "-V", 3 dimensions
    subroutine vminus(v1,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(out) :: vout
    end subroutine vminus

    !> Vector norm, 3 dimensions
    function vnorm(v1)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision :: vnorm
    end function vnorm

    !> Vector norm, 3 dimensions
    function vnormg(v1,ndim)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: v1
    double precision :: vnormg
    end function vnormg

    !> Pack three scalar components into a vector
    subroutine vpack(x,y,z,v)
    import
    implicit none
    double precision,intent(in) :: x
    double precision,intent(in) :: y
    double precision,intent(in) :: z
    double precision,dimension(3),intent(out) :: v
    end subroutine vpack

    !> Perpendicular component of a 3-vector
    subroutine vperp(a,b,p)
    import
    implicit none
    double precision,dimension(3),intent(in) :: a
    double precision,dimension(3),intent(in) :: b
    double precision,dimension(3),intent(out) :: p
    end subroutine vperp

    !> Vector projection onto plane
    subroutine vprjp(vin,plane,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vin
    double precision,dimension(4),intent(in) :: plane
    double precision,dimension(3),intent(out) :: vout
    end subroutine vprjp

    !> Vector projection onto plane
    subroutine vprjpi(vin,projpl,invpl,vout,found)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vin
    double precision,dimension(4),intent(in) :: projpl
    double precision,dimension(4),intent(in) :: invpl
    double precision,dimension(3),intent(out) :: vout
    logical,intent(out) :: found
    end subroutine vprjpi

    !> Vector projection, 3 dimensions
    subroutine vproj(a,b,p)
    import
    implicit none
    double precision,dimension(3),intent(in) :: a
    double precision,dimension(3),intent(in) :: b
    double precision,dimension(3),intent(out) :: p
    end subroutine vproj

    !> Vector projection, 3 dimensions
    subroutine vprojg(a,b,ndim,p)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: a
    double precision,dimension(ndim),intent(in) :: b
    double precision,dimension(ndim),intent(out) :: p
    end subroutine vprojg

    !> Vector relative difference, 3 dimensions
    function vrel(v1,v2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision :: vrel
    end function vrel

    !> Vector relative difference, 3 dimensions
    function vrelg(v1,v2,ndim)
    import
    implicit none
    double precision,dimension(*),intent(in) :: v1
    double precision,dimension(*),intent(in) :: v2
    integer,intent(in) :: ndim
    double precision :: vrelg
    end function vrelg

    !> Vector rotation about an axis
    subroutine vrotv(v,axis,theta,r)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v
    double precision,dimension(3),intent(in) :: axis
    double precision,intent(in) :: theta
    double precision,dimension(3),intent(out) :: r
    end subroutine vrotv

    !> Vector scaling, 3 dimensions
    subroutine vscl(s,v1,vout)
    import
    implicit none
    double precision,intent(in) :: s
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(out) :: vout
    end subroutine vscl

    !> Vector scaling, 3 dimensions
    subroutine vsclg(s,v1,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,intent(in) :: s
    double precision,dimension(ndim),intent(in) :: v1
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vsclg

    !> Vector scaling, 3 dimensions
    subroutine vsclip(s,v)
    import
    implicit none
    double precision,intent(in) :: s
    double precision,dimension(3),intent(inout) :: v
    end subroutine vsclip

    !> Angular separation of vectors, 3 dimensions
    function vsep(v1,v2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision :: vsep
    end function vsep

    !> Angular separation of vectors, 3 dimensions
    function vsepg(v1,v2,ndim)
    import
    implicit none
    double precision,dimension(*),intent(in) :: v1
    double precision,dimension(*),intent(in) :: v2
    integer,intent(in) :: ndim
    double precision :: vsepg
    end function vsepg

    !> Vector subtraction, 3 dimensions
    subroutine vsub(v1,v2,vout)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3),intent(in) :: v2
    double precision,dimension(3),intent(out) :: vout
    end subroutine vsub

    !> Vector subtraction, 3 dimensions
    subroutine vsubg(v1,v2,ndim,vout)
    import
    implicit none
    integer,intent(in) :: ndim
    double precision,dimension(ndim),intent(in) :: v1
    double precision,dimension(ndim),intent(in) :: v2
    double precision,dimension(ndim),intent(out) :: vout
    end subroutine vsubg

    !> Vector transpose times matrix times vector, 3 dim
    function vtmv(v1,matrix,v2)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v1
    double precision,dimension(3,3),intent(in) :: matrix
    double precision,dimension(3),intent(in) :: v2
    double precision :: vtmv
    end function vtmv

    !> Vector transpose times matrix times vector, 3 dim
    function vtmvg(v1,matrix,v2,nrow,ncol)
    import
    implicit none
    integer,intent(in) :: ncol
    integer,intent(in) :: nrow
    double precision,dimension(nrow),intent(in) :: v1
    double precision,dimension(nrow,ncol),intent(in) :: matrix
    double precision,dimension(ncol),intent(in) :: v2
    double precision :: vtmvg
    end function vtmvg

    !> Unpack three scalar components from a vector
    subroutine vupack(v,x,y,z)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v
    double precision,intent(out) :: x
    double precision,intent(out) :: y
    double precision,intent(out) :: z
    end subroutine vupack

    !> Is a vector the zero vector?
    function vzero(v)
    import
    implicit none
    double precision,dimension(3),intent(in) :: v
    logical :: vzero
    end function vzero

    !> Is a vector the zero vector?
    function vzerog(v,ndim)
    import
    implicit none
    double precision,dimension(*),intent(in) :: v
    integer,intent(in) :: ndim
    logical :: vzerog
    end function vzerog

    !> Word Count
    function wdcnt(string)
    import
    implicit none
    character(len=*),intent(in) :: string
    integer :: wdcnt
    end function wdcnt

    !> Index of a Word Within a String
    function wdindx(string,word)
    import
    implicit none
    character(len=*),intent(in) :: string
    character(len=*),intent(in) :: word
    integer :: wdindx
    end function wdindx

    !> Cardinality of a double precision window
    function wncard(window)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: window
    integer :: wncard
    end function wncard

    !> Complement a DP window
    subroutine wncomd(left,right,window,result)
    import
    implicit none
    double precision,intent(in) :: left
    double precision,intent(in) :: right
    double precision,dimension(-5:*),intent(in) :: window
    double precision,dimension(-5:*),intent(out) :: result
    end subroutine wncomd

    !> Contract the intervals of a DP window
    subroutine wncond(left,right,window)
    import
    implicit none
    double precision,intent(in) :: left
    double precision,intent(in) :: right
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wncond

    !> Difference two DP windows
    subroutine wndifd(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine wndifd

    !> Element of a DP window
    function wnelmd(point,window)
    import
    implicit none
    double precision,intent(in) :: point
    double precision,dimension(-5:*),intent(in) :: window
    logical :: wnelmd
    end function wnelmd

    !> Expand the intervals of a DP window
    subroutine wnexpd(left,right,window)
    import
    implicit none
    double precision,intent(in) :: left
    double precision,intent(in) :: right
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wnexpd

    !> Extract the endpoints from a DP window
    subroutine wnextd(side,window)
    import
    implicit none
    character(len=1),intent(in) :: side
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wnextd

    !> Fetch an interval from a DP window
    subroutine wnfetd(window,n,left,right)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: window
    integer,intent(in) :: n
    double precision,intent(out) :: left
    double precision,intent(out) :: right
    end subroutine wnfetd

    !> Fill small gaps in a DP window
    subroutine wnfild(small,window)
    import
    implicit none
    double precision,intent(in) :: small
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wnfild

    !> Filter small intervals from a DP window
    subroutine wnfltd(small,window)
    import
    implicit none
    double precision,intent(in) :: small
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wnfltd

    !> Included in a double precision window
    function wnincd(left,right,window)
    import
    implicit none
    double precision,intent(in) :: left
    double precision,intent(in) :: right
    double precision,dimension(-5:*),intent(in) :: window
    logical :: wnincd
    end function wnincd

    !> Insert an interval into a DP window
    subroutine wninsd(left,right,window)
    import
    implicit none
    double precision,intent(in) :: left
    double precision,intent(in) :: right
    double precision,dimension(-5:*),intent(inout) :: window
    end subroutine wninsd

    !> Intersect two DP windows
    subroutine wnintd(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine wnintd

    !> Compare two DP windows
    function wnreld(a,op,b)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    character(len=*),intent(in) :: op
    double precision,dimension(-5:*),intent(in) :: b
    logical :: wnreld
    end function wnreld

    !> Summary of a double precision window
    subroutine wnsumd(window,meas,avg,stddev,short,long)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: window
    double precision,intent(out) :: meas
    double precision,intent(out) :: avg
    double precision,intent(out) :: stddev
    integer,intent(out) :: short
    integer,intent(out) :: long
    end subroutine wnsumd

    !> Union two DP windows
    subroutine wnunid(a,b,c)
    import
    implicit none
    double precision,dimension(-5:*),intent(in) :: a
    double precision,dimension(-5:*),intent(in) :: b
    double precision,dimension(-5:*),intent(out) :: c
    end subroutine wnunid

    !> Validate a DP window
    subroutine wnvald(size,n,a)
    import
    implicit none
    integer,intent(in) :: size
    integer,intent(in) :: n
    double precision,dimension(-5:*),intent(inout) :: a
    end subroutine wnvald

    !> Write encoded d.p. numbers to text file
    subroutine wrencd(unit,n,data)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: n
    double precision,dimension(*),intent(in) :: data
    end subroutine wrencd

    !> Write encoded integers to text file
    subroutine wrenci(unit,n,data)
    import
    implicit none
    integer,intent(in) :: unit
    integer,intent(in) :: n
    integer,dimension(*),intent(in) :: data
    end subroutine wrenci

    !> Write array of lines to a logical unit
    subroutine writla(numlin,array,unit)
    import
    implicit none
    integer,intent(in) :: numlin
    character(len=*),dimension(*),intent(in) :: array
    integer,intent(in) :: unit
    end subroutine writla

    !> Write a variable to a kernel file
    subroutine wrkvar(unit,name,dirctv,tabsym,tabptr,tabval)
    import
    implicit none
    integer,intent(in) :: unit
    character(len=*),intent(in) :: name
    character(len=*),intent(in) :: dirctv
    character(len=*),dimension(-5:*),intent(inout) :: tabsym
    integer,dimension(-5:*),intent(inout) :: tabptr
    double precision,dimension(-5:*),intent(inout) :: tabval
    end subroutine wrkvar

    !> Write the variables in pool to a specified unit
    subroutine wrpool(unit)
    import
    implicit none
    integer,intent(in) :: unit
    end subroutine wrpool

    !> list voxels intersected by a ray
    subroutine xdda(vertex,raydir,grdext,maxnvx,nvx,voxlst)
    import
    implicit none
    double precision,dimension(3),intent(in) :: vertex
    double precision,dimension(3),intent(in) :: raydir
    integer,dimension(3),intent(in) :: grdext
    integer,intent(in) :: maxnvx
    integer,intent(out) :: nvx
    integer,dimension(3,*),intent(out) :: voxlst
    end subroutine xdda

    !> State transformation to Euler angles
    subroutine xf2eul(xform,axisa,axisb,axisc,eulang,unique)
    import
    implicit none
    double precision,dimension(6,6),intent(in) :: xform
    integer,intent(in) :: axisa
    integer,intent(in) :: axisb
    integer,intent(in) :: axisc
    double precision,dimension(6),intent(out) :: eulang
    logical,intent(out) :: unique
    end subroutine xf2eul

    !> Transform to rotation and angular velocity
    subroutine xf2rav(xform,rot,av)
    import
    implicit none
    double precision,dimension(6,6),intent(in) :: xform
    double precision,dimension(3,3),intent(out) :: rot
    double precision,dimension(3),intent(out) :: av
    end subroutine xf2rav

    !> Transform state between coordinate systems
    subroutine xfmsta(istate,icosys,ocosys,body,ostate)
    import
    implicit none
    double precision,dimension(6),intent(in) :: istate
    character(len=*),intent(in) :: icosys
    character(len=*),intent(in) :: ocosys
    character(len=*),intent(in) :: body
    double precision,dimension(6),intent(out) :: ostate
    end subroutine xfmsta

    !> Transpose a matrix by blocks
    subroutine xposbl(bmat,nrow,ncol,bsize,btmat)
    import
    implicit none
    integer,intent(in) :: ncol
    integer,intent(in) :: nrow
    double precision,dimension(nrow,ncol),intent(in) :: bmat
    integer,intent(in) :: bsize
    double precision,dimension(nrow,ncol),intent(out) :: btmat
    end subroutine xposbl

    !> Transpose a matrix, 3x3
    subroutine xpose(m1,mout)
    import
    implicit none
    double precision,dimension(3,3),intent(in) :: m1
    double precision,dimension(3,3),intent(out) :: mout
    end subroutine xpose

    !> Transpose a matrix, 3x3
    subroutine xposeg(matrix,nrow,ncol,xposem)
    import
    implicit none
    double precision,dimension(0:*),intent(in) :: matrix
    integer,intent(in) :: nrow
    integer,intent(in) :: ncol
    double precision,dimension(0:*),intent(out) :: xposem
    end subroutine xposeg

    !> Transpose a matrix, general dimension, in place
    subroutine xpsgip(nrow,ncol,matrix)
    import
    implicit none
    integer,intent(in) :: nrow
    integer,intent(in) :: ncol
    double precision,dimension(0:*),intent(inout) :: matrix
    end subroutine xpsgip
    end interface

    end module spicelib_module