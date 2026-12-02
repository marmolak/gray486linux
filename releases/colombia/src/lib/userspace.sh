#!/usr/bin/env bash

declare -a -r USERSPACE=("musl-1.2.6" "busybox-1.36.1" "dropbear-2026.94" "emu2-2026.04.26" "ncurses-6.6" "libevent-2.1.13-stable" "tmux-3.8")

# Test programs, built only by "make testbuild" (graybuild.sh --test).
# They install into gray486/_install/dos.
declare -a -r USERSPACE_TEST=("dostest" "im4gez-dos-vga" "vlak-1.00")
