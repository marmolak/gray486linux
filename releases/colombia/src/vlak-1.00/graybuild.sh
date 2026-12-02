#!/usr/bin/env bash

set -e

# Prebuilt DOS program, see README.md.
mkdir -p ../gray486/_install/dos/vlak
cp VLAK.COM ../gray486/_install/dos/vlak/
chmod 755 ../gray486/_install/dos/vlak/VLAK.COM
