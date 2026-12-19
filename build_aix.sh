#!/bin/sh
#
# Example of how to build the XWindows version of Mini vMac
# on AIX 4.1.5 with gcc.
# This enables LocalTalk over UDP for LocalTalk networking.

# always rebuild the setup tool during development
rm -f setup_t

# we need to build the setup tool first
if [ ! -x ./setup_t ] ; then
	gcc -o setup_t setup/tool.c
fi

# run setup tool to generate makefile generator
./setup_t \
	-n "minivmac-37.03-aix" \
	-e bgc \
	-t slrs \
	-m II \
	-hres 640 -vres 480 \
	-depth 3 \
	-lt -lto udp \
	-api xwn \
	> setup.sh

# generate makefile and build specific targets
. ./setup.sh
make clean
make minivmac

