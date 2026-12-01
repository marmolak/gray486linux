#!/usr/bin/env bash

set -e

# Prebuilt DOS program, see README.md.
mkdir -p ../gray486/_install/dos/im4gez
cp MAIN.EXE image.raw ../gray486/_install/dos/im4gez/
chmod 755 ../gray486/_install/dos/im4gez/MAIN.EXE
chmod 644 ../gray486/_install/dos/im4gez/image.raw
