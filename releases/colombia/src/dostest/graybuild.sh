#!/usr/bin/env bash

set -e

make clean
make
mkdir -p ../gray486/_install/dos
cp BENCH.COM VIDEO.COM CPU386.COM HELLO.EXE VGA13.COM KEYS.COM PIT.COM ../gray486/_install/dos/
# Executable, so that they run directly through binfmt_misc.
chmod 755 ../gray486/_install/dos/*
make clean
