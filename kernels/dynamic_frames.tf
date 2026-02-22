KPL/FK

Frame Kernel for Programmatically-Computed Dynamic Frames
===========================================================

This kernel defines the metadata for dynamic frames whose rotation
matrices are computed programmatically via user callbacks.

\begindata

   FRAME_DYNAMIC_TEST            = 2999999
   FRAME_2999999_NAME            = 'DYNAMIC_TEST'
   FRAME_2999999_CLASS           = 5
   FRAME_2999999_CLASS_ID        = 2999999
   FRAME_2999999_CENTER          = 399

\begintext

Minimal kernel for programmatic dynamic frame:
- FRAME_<name> / FRAME_<id>_NAME: Bidirectional name/ID mapping (required by NAMFRM/FRMNAM)
- FRAME_<id>_CLASS: Must be 5 for dynamic frames (required by FRINFO)
- FRAME_<id>_CLASS_ID: Frame ID within the class (required by FRINFO)
- FRAME_<id>_CENTER: The central body (required by FRINFO)

These 4 parameters are the absolute minimum. FRINFO validates the frame exists
using these before ZZDYNFRM is called. Our modification to ZZDYNFRM intercepts
at the beginning and returns immediately if found in the programmatic registry,
so no DEF_STYLE, FAMILY, or vector parameters are needed.

