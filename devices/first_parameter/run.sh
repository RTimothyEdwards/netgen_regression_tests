#!/bin/bash
#
# First parameter after the nodes or value of a device.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.337

cd ${WORK}

# Copies with the first parameter of each device changed
sed -e 's/w=1/w=5/' -e 's/M=2/M=3/' ${TESTDIR}/schematic.spice > changed.spice
sed -e 's/w=1/w=5/' -e 's/z0=50/z0=75/' ${TESTDIR}/nomodel.spice > nomodel_changed.spice
# Copy with no value for R1
sed 's/rm 10/rm/' ${TESTDIR}/layout.spice > novalue.spice

run_netgen ${TESTDIR}/lvs.tcl > lvs.log

expect_line same.out "^Final result: Circuits match uniquely" \
	"model name first or last:  netlists match"
expect_no_line same.out "[Pp]roperty errors" \
	"model name first or last:  no property errors"
expect_count changed.out "^ w circuit1: 1 +circuit2: 5 " 4 \
	"changed w is an error for R (with and without a value), C, and L"
expect_count changed.out "^ M circuit1: 2 +circuit2: 3 " 1 \
	"changed M is an error for C"
expect_count nomodel.out "^ w circuit1: 1 +circuit2: 5 " 4 \
	"no model name:  changed w is an error for R, C, and L"
expect_count nomodel.out "^ z0 circuit1: 50 +circuit2: 75 " 1 \
	"no model name:  changed z0 is an error for T"
expect_line novalue.out "^Final result: Circuits match uniquely" \
	"value deleted in the setup file:  netlists match"
expect_no_line novalue.out "[Pp]roperty errors" \
	"value deleted in the setup file:  no property errors"

finish ${status}
