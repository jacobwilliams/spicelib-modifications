#!/bin/bash

#
# This script patches SPICELIB with the modifications in this repository.
#

patch -p1 < spkbsr.patch
patch -p1 < spkpvn.patch
patch -p1 < zzdynfrm.patch