#!/usr/bin/env bash

set -e

. ./lib/userspace.sh
. ./lib/kernel.sh

# --test also builds the test programs (USERSPACE_TEST), the default is
# the release build without them.
TESTBUILD=0
if [ "$1" = "--test" ]; then
    TESTBUILD=1
fi

# Install kernel headers
pushd ./build-env-with-nix/
	nix-shell --pure --command "pushd ./${KERNEL_VERSION} && make headers_install ARCH=i386 INSTALL_HDR_PATH=../gray486 && popd"
popd

for U in ${USERSPACE[*]}; do
    pushd ./build-env-with-nix/
        nix-shell --pure --command "pushd ./${U}/ && ./graybuild.sh && popd"
    popd
done

# The initramfs takes the whole _install, drop test programs left there
# by an earlier test build.
rm -rf ./gray486/_install/dos
if [ "$TESTBUILD" = 1 ]; then
    for U in ${USERSPACE_TEST[*]}; do
        pushd ./build-env-with-nix/
            nix-shell --pure --command "pushd ./${U}/ && ./graybuild.sh && popd"
        popd
    done
fi

# Build Linux kernel
pushd ./build-env-with-nix/
	nix-shell --pure --command "pushd ./${KERNEL_VERSION}/ && ./graybuild.sh && popd"
popd

rm -rf ./results
mkdir ./results
pushd "${KERNEL_VERSION}"
	cp ./arch/i386/boot/bzImage ../results/
popd
