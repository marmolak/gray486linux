#!/usr/bin/env bash

set -e

CC="$(realpath $PWD/../gray486/bin/musl-gcc)"

# CFLAGS come from the environment (build-env-with-nix), so that
# platform.mk can still append to them.

# emu2: CPU interpreter.
make clean
LDFLAGS="-static" make -j"$GR_CPUS" CC="$CC"
strip emu2
mv emu2 ../gray486/_install/bin/emu2

# emu2-vm86: runs the DOS program natively in the vm86 mode.
make clean
LDFLAGS="-static" make -j"$GR_CPUS" CC="$CC" CPU=vm86
strip emu2
mv emu2 ../gray486/_install/bin/emu2-vm86

make clean
