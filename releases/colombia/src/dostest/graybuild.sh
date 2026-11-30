#!/usr/bin/env bash

set -e

make clean
make
mkdir -p ../gray486/_install/dos
cp BENCH.COM VIDEO.COM CPU386.COM HELLO.EXE ../gray486/_install/dos/
make clean
