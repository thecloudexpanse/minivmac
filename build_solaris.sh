#!/bin/sh
#
# Example of how to build the XWindows version of Mini vMac
# on Solaris SPARC with gcc.
# This enables LocalTalk over UDP for LocalTalk networking.

# always rebuild the setup tool during development
rm -f setup_t

# we need to build the setup tool first
if [ ! -x ./setup_t ] ; then
	gcc -o setup_t setup/tool.c
fi

# run setup tool to generate makefile generator
./setup_t \
	-n "minivmac-37.03-sparc" \
	-e bgc \
	-t slrs \
	-m II \
	-hres 640 -vres 480 \
	-depth 5 \
	-lt -lto udp \
	-api xwn \
	> setup.sh

# generate makefile and build
. ./setup.sh
make clean
make

