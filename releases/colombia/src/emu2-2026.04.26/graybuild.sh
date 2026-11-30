#!/usr/bin/env bash

set -e

CC="$(realpath $PWD/../gray486/bin/musl-gcc)"

# CFLAGS come from the environment (build-env-with-nix), so that
# platform.mk can still append to them.
make clean
LDFLAGS="-static" make -j"$GR_CPUS" CC="$CC"

strip emu2

mv emu2 ../gray486/_install/bin
