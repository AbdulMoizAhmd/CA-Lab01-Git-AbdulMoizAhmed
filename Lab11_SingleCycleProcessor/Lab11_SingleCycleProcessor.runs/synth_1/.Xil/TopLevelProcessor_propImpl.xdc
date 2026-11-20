set_property SRC_FILE_INFO {cfile:c:/Users/aa08811/Lab11_SingleCycleProcessor/Lab11_SingleCycleProcessor.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0/clk_wiz_0_in_context.xdc rfile:../../../Lab11_SingleCycleProcessor.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0/clk_wiz_0_in_context.xdc id:1 order:EARLY scoped_inst:clock_generator} [current_design]
set_property SRC_FILE_INFO {cfile:C:/Users/aa08811/Lab11_SingleCycleProcessor/Lab11_SingleCycleProcessor.srcs/constrs_1/new/Lab11_Basys3.xdc rfile:../../../Lab11_SingleCycleProcessor.srcs/constrs_1/new/Lab11_Basys3.xdc id:2} [current_design]
current_instance clock_generator
set_property src_info {type:SCOPED_XDC file:1 line:1 export:INPUT save:INPUT read:READ} [current_design]
create_clock -period 10.000 [get_ports -no_traverse {}]
set_property src_info {type:SCOPED_XDC file:1 line:4 export:INPUT save:INPUT read:READ} [current_design]
create_generated_clock -source [get_ports clk_in1] -edges {1 2 3} -edge_shift {0.000 45.000 90.000} [get_ports {}]
current_instance
set_property src_info {type:XDC file:2 line:1 export:INPUT save:INPUT read:READ} [current_design]
set_property PACKAGE_PIN W5 [get_ports clk]
