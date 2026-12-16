#!/bin/bash
#
# Groups of devices in series and parallel.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.337

cd ${WORK}

run_netgen ${TESTDIR}/lvs_count.tcl > count.log
expect_line count.out "^Final result: " \
	"count:  comparison finished"
expect_no_line count.out "M circuit1: 4 " \
	"count:  no more devices are reported than exist"

run_netgen ${TESTDIR}/lvs_nested.tcl > nested.log
expect_line nested.out "^Final result: " \
	"nested:  comparison finished"

run_netgen ${TESTDIR}/lvs_order.tcl > order.log
expect_line order.out "^Final result: Circuits match uniquely" \
	"order:  netlists match"
expect_no_line order.out "[Pp]roperty errors" \
	"order:  no property errors"
expect_line swap.out "^Property errors were found" \
	"swap:  values in the wrong place are an error"
expect_line reduce2.out "^Final result: Circuits match uniquely" \
	"reduce2:  netlists match"
expect_no_line reduce2.out "[Pp]roperty errors" \
	"reduce2:  values in series are added"
expect_line reduce3.out "^ value circuit1: 30 +circuit2: 31 " \
	"reduce3:  devices are combined only as far as needed"
expect_line reduce4.out "^Property errors were found" \
	"reduce4:  series and parallel are different"

finish ${status}
