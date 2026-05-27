create_clock -name vclk -period 10 [get_ports CK]

set_input_delay 2 -clock vclk \
  [remove_from_collection [all_inputs] [get_ports CK]]

set_output_delay 2 -clock vclk [all_outputs]