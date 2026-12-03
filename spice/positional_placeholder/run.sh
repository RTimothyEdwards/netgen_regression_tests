#!/bin/bash
#
# SPICE instance of a cell that has a placeholder made from a verilog
# instance.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_netgen_version 1.5.335

cd ${WORK}
run_netgen ${TESTDIR}/lvs_spice_first.tcl > spice_first.log
expect_line spice_first.log "^LVS Done" \
	"SPICE read first: netgen ran to the end"
expect_line spice_first.out "^Final result: Circuits match uniquely" \
	"SPICE read first: netlists match"

run_netgen ${TESTDIR}/lvs_verilog_first.tcl > verilog_first.log
expect_line verilog_first.log "^LVS Done" \
	"verilog read first: netgen ran to the end"
expect_line verilog_first.log "Verilog placeholder sub replaced by SPICE definition" \
	"verilog read first: placeholder replaced by the SPICE definition"
expect_line verilog_first.out "^Final result: Circuits match uniquely" \
	"verilog read first: netlists match"

finish ${status}
