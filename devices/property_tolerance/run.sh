#!/bin/bash
#
# Property tolerances given as integers, negative and zero property
# values, and the reported difference between property values.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.336

cd ${WORK}
run_netgen ${TESTDIR}/lvs.tcl > lvs.log

expect_line comp.out "^Final result: Circuits match uniquely" \
	"netlists match (apart from properties)"
expect_no_line comp.out "unit_int:int vs\. " \
	"integer tolerance \"1\" on a double property is 100%"
expect_line comp.out "unit_zero:zero vs\. " \
	"integer tolerance \"0\" on a double property is exact"
expect_line comp.out "cutoff=0%\)" \
	"integer tolerance \"0\" is reported as 0%"
expect_line comp.out "unit_neg:neg vs\. " \
	"negative values -1 and -2 do not match within 1%"
expect_line comp.out "circuit2 = 200% of circuit1; delta=66\.7%, cutoff=1%" \
	"difference reported relative to circuit 1 and as delta"
expect_no_line comp.out "unit_zpar:zpar[0-9]* vs\. |network does not match" \
	"parallel devices with value 0 merge and match"
expect_line comp.out "w circuit1: 0   circuit2: 0\.5   \(delta=200%, cutoff=1%\)" \
	"value 0 does not match a non-zero value"

finish ${status}
