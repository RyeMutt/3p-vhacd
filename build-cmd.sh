#!/usr/bin/env bash

cd "$(dirname "$0")"

# turn on verbose debugging output for parabuild logs.
exec 4>&1; export BASH_XTRACEFD=4; set -x

# make errors fatal
set -e

# complain about unreferenced environment variables
set -u

if [ -z "$AUTOBUILD" ] ; then
    exit 1
fi

if [[ "$OSTYPE" == "cygwin" || "$OSTYPE" == "msys" ]] ; then
    autobuild="$(cygpath -u $AUTOBUILD)"
else
    autobuild="$AUTOBUILD"
fi

top="$(pwd)"
stage="$top/stage"

# load autobuild provided shell functions and variables
VHACD_SOURCE_DIR="v-hacd"

mkdir -p "$stage/include/vhacd"
cp -a $VHACD_SOURCE_DIR/include/* "$stage/include/vhacd"
mkdir -p "$stage/LICENSES"
cp -a "$VHACD_SOURCE_DIR/LICENSE" "$stage/LICENSES/vhacd.txt"
