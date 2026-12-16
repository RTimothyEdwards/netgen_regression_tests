#!/bin/bash
#
# Values and parameters of V, I, and E sources.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.337

cd ${WORK}

# Unchanged copy
cp ${TESTDIR}/input.spice same.spice
# Copy with each value and first parameter changed
sed -e '/^[VIE]/s/ 1.8/ 2.5/' -e '/^[VIE]/s/ 1m/ 5m/' \
	-e '/^[VIE]/s/ 10$/ 50/' -e 's/foo=1/foo=2/' \
	${TESTDIR}/input.spice > changed.spice
# Copy with only the AC values changed
sed 's/AC 1/AC 2/' ${TESTDIR}/input.spice > ac.spice

run_netgen ${TESTDIR}/lvs.tcl > lvs.log

expect_line same.out "^Final result: Circuits match uniquely" \
	"unchanged copy matches"
expect_no_line same.out "[Pp]roperty errors" \
	"unchanged copy has no property errors"
expect_no_line same.out "disconnected node" \
	"control nets of an E source are connected"
expect_count changed.out "^ value circuit1: 1.8 +circuit2: 2.5 " 2 \
	"changed value is an error for V (with and without DC)"
expect_count changed.out "^ value circuit1: 0.001 +circuit2: 0.005 " 2 \
	"changed value is an error for I (with and without DC)"
expect_count changed.out "^ value circuit1: 10 +circuit2: 50 " 2 \
	"changed value is an error for E"
expect_count changed.out "^ foo circuit1: 1 +circuit2: 2 " 3 \
	"changed first parameter is an error for V, I, and E"
expect_no_line ac.out "[Pp]roperty errors" \
	"AC value is not read as the source value"

finish ${status}
