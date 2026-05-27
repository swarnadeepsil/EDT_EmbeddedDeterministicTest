cd EDT4

build_model \
-workdir work \
-source outputs/s5378_dft.v \
-techlib tsl18fs120_scl.v \
-designtop s5378

set_db workdir work


build_testmode -testmode FULLSCAN -assignfile outputs/modus_setup/s5378.FULLSCAN.pinassign

verify_test_structures -testmode FULLSCAN

report_test_structures -testmode FULLSCAN


build_faultmodel


#
#create_logic_tests -testmode FULLSCAN -experiment logic
#gemni
create_logic_tests -testmode FULLSCAN -experiment logic_tests
#
#commit_tests -testmode FULLSCAN -inexperiment logic
#
#write_vectors -testmode FULLSCAN -inexperiment logic -language stil
#gemni

write_vectors -testmode FULLSCAN -inexperiment logic_tests -language stil
write_vectors -testmode FULLSCAN -inexperiment logic_tests -language verilog

#To view the overall coverage (including Test Coverage, Fault Coverage, total faults, and number of patterns generated), run
report_faults -experiment logic_tests -summary > outputs/s5378_coverage_summary.rpt

#To report all un-detected faults (e.g., untestable, AU - ATPG Untestable, ND - Not Detected):
report_faults -experiment logic_tests -class undetected > outputs/s5378_undetected_faults.rpt

report_faults -experiment logic_tests -class detected > outputs/s5378_detected_faults.rpt

