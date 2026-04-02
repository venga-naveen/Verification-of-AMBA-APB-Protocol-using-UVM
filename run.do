vlib work
vlog tb.sv 
vsim tb
#vsim work.tb +UVM_VERBOSITY -l run.log
#vsim top +UVM_TESTNAME=test +count=44 -l run.log
add wave -r sim:/tb/*
run -all
