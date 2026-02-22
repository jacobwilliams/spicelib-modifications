#!/bin/bash

# generate a patch of the SPICELIB modifications
#
# the orignal code is in ./spicelib-original

diff -u ./spicelib-original/spkbsr.f ./src/spicelib/spkbsr.f > spkbsr.patch
diff -u ./spicelib-original/spkpvn.f ./src/spicelib/spkpvn.f > spkpvn.patch
diff -u ./spicelib-original/zzdynfrm.f ./src/spicelib/zzdynfrm.f > zzdynfrm.patch


