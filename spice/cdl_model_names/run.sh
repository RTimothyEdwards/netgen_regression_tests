#!/bin/bash
#
# CDL model names written as "$[model]".  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.337

cd ${WORK}

# Copies with one model name (or the inductor value) changed
sed 's/rpoly/other/' ${TESTDIR}/wrapped.spice > other_r.spice
sed 's/cmetal/other/' ${TESTDIR}/wrapped.spice > other_c.spice
sed 's/lspiral/other/' ${TESTDIR}/wrapped.spice > other_l.spice
sed 's/ 1n/ 2n/' ${TESTDIR}/wrapped.spice > value_l.spice

run_netgen ${TESTDIR}/lvs.tcl > lvs.log

for name in wrapped value_first override; do
    expect_line ${name}.out "^Final result: Circuits match uniquely" \
	"${name}:  netlists match"
    expect_no_line ${name}.out "[Pp]roperty errors" \
	"${name}:  no property errors"
done
for name in other_r other_c other_l; do
    expect_line ${name}.out "^Final result: Netlists do not match" \
	"${name}:  a different model name does not match"
done
expect_line value_l.out "^Property errors were found" \
	"value_l:  a different inductor value is a property error"

finish ${status}
