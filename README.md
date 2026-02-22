

### Building

Building this example requires FPM (the Fortran Package Manager) v0.13.0 or later. It has only been tested with `gfortran` on a Mac.

First, install the `spicelib` code (N67) in the `src` directory (so `/src/spicelib`).

Download URL is: https://naif.jpl.nasa.gov/naif/toolkit_FORTRAN_MacIntel_OSX_gfortran_64bit.html

Then run the `patch.sh` script to patch the code to modify it to use the new features.

To run the test application:

```
fpm run --profile release --compiler gfortran
```


```
fpm run --flag "-m64 -std=legacy -Wno-character-truncation"
```

### Modifications to SPICELIB

This modification allows you to register SPICE body IDs for programmatic
ephemeris generation via callback, completely bypassing the need for SPK
kernel files. It also allows you to register SPICE frame IDs for programmatic
frame definitions, bypassing the need for frame kernel (FK) files.

#### Ephemeris Modifications

Two SPICELIB routines have been modifed:

* `SPKBSR` - SPK buffered segment reader
* `SPKPVN` - SPK position and velocity evaluator

#### Frame Modifications

One SPICELIB routine has been modified:

* `ZZDYNFRM` - Frame transformation interface

#### New Modules

Two new modules are added:

* `spice_programmatic_interface` - main code for both ephemeris and frames.
* `spicelib_module` - just an interface module for SPICELIB, used by the previous module.