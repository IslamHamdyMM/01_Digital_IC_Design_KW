vlib work
vlog Gray_Counter_TB.v Gray_Counter.v 
vsim -voptargs=+acc work.Gray_Counter_TB
add wave *
run -all
#quit -sim