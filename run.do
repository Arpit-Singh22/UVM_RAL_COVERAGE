vlog \
	+incdir+C:/questasim64_2024.1/verilog_src/uvm-1.2/src \
	list.svh

vsim -voptargs=+acc work.top_tb -sv_lib C:/questasim64_2024.1/uvm-1.2/win64/uvm_dpi \
-uvmcontrol=all 

add wave -position insertpoint sim:/top_tb/dut/*
run -all
