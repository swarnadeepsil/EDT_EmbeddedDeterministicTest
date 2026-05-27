cd EDT4
#set_db workdir work
set_db library tsl18fs120_scl_ss.lib
read_hdl s5378.v
elaborate s5378
current_design s5378
check_design
read_sdc sdc.sdc
set total_ffs [sizeof_collection [all_registers]]

set_db dft_scan_style muxed_scan
set_db dft_prefix dft_

define_test_signal -function shift_enable -name SE -active high -create_port SE

define_test_clock -name test_clk -domain s5378 -period 10 [get_ports CK]

check_dft_rules -advanced

set_db syn_generic_effort medium
syn_generic
set_db syn_map_effort medium
syn_map
set_db syn_opt_effort medium

check_dft_rules

#from gpt
set_db design:s5378 .dft_mix_clock_edges_in_scan_chains true

set_db design:s5378 .dft_min_number_of_scan_chains 8
define_scan_chain -name top_chain -sdi scan_in -sdo scan_out -create_ports
connect_scan_chains -auto_create_chains


syn_opt
mkdir outputs
report_scan_chains > outputs/s5378_scan_chain.rpt
report_gates > outputs/s5378_gates.rpt
report_area > outputs/s5378_area.rpt
report_timing > outputs/s5378_timing.rpt
report_qor > outputs/s5378_qor.rpt
write_dft_atpg -directory outputs/modus_setup -library ../lib/slow_vddlv0_basicCells.v
write_hdl > outputs/s5378_dft.v
write_sdc > outputs/s5378_dft.sdc
write_sdf -nonegchecks -edges check_edge -timescale ns -recrem split -setuphold split > outputs/s5378_dft.sdf
write_scandef > outputs/s5378_scanDEF.scandef
report_scan_chains
