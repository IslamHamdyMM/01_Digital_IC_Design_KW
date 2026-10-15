vlib work
vlog Control_Unit.v Control_Unit_tb.v 
vsim -voptargs=+acc work.Control_Unit_tb
add wave *
run -all
#quit -sim