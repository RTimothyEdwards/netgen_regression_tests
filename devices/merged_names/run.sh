#!/bin/bash
#
# Names of devices merged in series or parallel.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.337

cd ${WORK}
run_netgen ${TESTDIR}/lvs.tcl > lvs.log

expect_line errors.out "^nmos:3 vs\. nmos:b:" \
	"parallel:  error names the devices that differ"
expect_line errors.out "^rm:3 vs\. rm:c:" \
	"series:  error names the devices that differ"
expect_line errors.out "^ circuit1 pmos:10 is 10 merged devices: 6, 7, 8, 9, 10, 11, 12, 13, and 2 more$" \
	"list of merged devices is sorted and limited to 8"
expect_line errors.out "^sub:1/nmos:1 vs\. nmos:d:" \
	"flattened:  error names the device"
expect_line errors.out "^ circuit1 sub:1/nmos:1 is 2 merged devices: 1, 2$" \
	"flattened:  merged devices are listed"
expect_count errors.out "merged devices" 2 \
	"devices that were not combined are not listed as merged"
expect_line unmatched.out "^Instance: sub:1/nmos:1 \(2 merged\) " \
	"unmatched instance shows the number of devices merged"
expect_line errors.json '\["nmos:1", "nmos:2"\],' \
	"JSON:  devices with combined properties are in one group"
expect_line errors.json '\["nmos:3"\]' \
	"JSON:  merged device with different properties is listed"
expect_line errors.json '"pmos:13", "pmos:14", "pmos:15"\]' \
	"JSON:  list of merged devices is complete"
if command -v python3 > /dev/null 2>&1; then
    if python3 -m json.tool errors.json > /dev/null 2>&1; then
	echo "  ok:  JSON file is valid"
    else
	echo "  FAIL:  JSON file is not valid"
	status=1
    fi
fi

finish ${status}
