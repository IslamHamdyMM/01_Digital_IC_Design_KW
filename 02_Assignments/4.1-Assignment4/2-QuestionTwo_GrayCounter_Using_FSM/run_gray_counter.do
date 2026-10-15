vlib work
vlog Gray_Counter_FSM.v GC_FSM_TB.v 
vsim -voptargs=+acc work.Gray_Counter_FSM_TB
add wave *
run -all
#quit -sim