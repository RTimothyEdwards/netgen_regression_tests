#!/bin/bash
# See README.md for the tolerance and order controls.

TESTDIR=$(cd "$(dirname "$0")" && pwd)
source "${TESTDIR}/../../common/common.sh"
require_netgen_version 1.5.336

check() {
    local name=$1 verdict=$2
    export SORT_TOL=$3 SORT_LEFT=$4 SORT_RIGHT=$5
    mkdir -p "${WORK}/${SORT_MODE}_${name}"
    cd "${WORK}/${SORT_MODE}_${name}" || exit 1
    if ! run_netgen "${TESTDIR}/lvs.tcl" > lvs.log; then
        echo "  FAIL: netgen failed for ${SORT_MODE}/${name}"
        status=1
    fi
    expect_line comp.out "Merged [0-9]+ ${SORT_MODE} devices" \
        "${SORT_MODE}/${name} exercises reduction"
    expect_line comp.out '^Final result: Circuits match uniquely' \
        "${SORT_MODE}/${name} has matching topology"
    if [ "${verdict}" = match ]; then
        expect_no_line comp.out '[Pp]roperty errors' \
            "${SORT_MODE}/${name} has matching properties"
    else
        expect_line comp.out '^Property errors were found' \
            "${SORT_MODE}/${name} detects the dimension mismatch"
    fi
}

export SORT_MODE
for SORT_MODE in parallel series; do
    check reversed match .01 '{.300 1} {.305 1}' '{.305 1} {.300 1}'
    check unequal mismatch .01 '{.300 1} {.305 1}' '{.300 1} {.310 1}'
    check secondary match .01 '{.300 1} {.302 3}' '{.302 1} {.300 3}'
    check exact mismatch 0 '{.300 1} {.302 3}' '{.302 1} {.300 3}'
    check overlap match .01 '{.300 2} {.305 1}' '{.302 2} {.303 1}'
    check reassign match .01 '{.302 1} {.300 1}' '{.300 1} {.304 1}'
    check no_reuse mismatch .01 '{.302 1} {.300 1}' '{.301 1} {.315 1}'
    check chain_equal match .01 '{.300 1} {.302 1} {.304 1}' '{.304 1} {.302 1} {.300 1}'
    check chain match .01 '{.300 3} {.302 1} {.304 2}' '{.304 2} {.300 3} {.302 1}'
done

SORT_MODE=parallel
check split match .01 '{.300 1} {.305 2} {.300 3}' '{.300 4} {.305 2}'
check redistributed mismatch .01 '{.300 1} {.305 2} {.300 3}' '{.300 2} {.305 4}'

finish ${status}
