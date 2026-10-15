vlib work
vlog Clock_Division_Counter.v Clock_Division_Counter_TB.v 
vsim -voptargs=+acc work.Clock_Division_Counter_TB
add wave *
run -all
#quit -sim