vlib work
vlog BCD_up_counter.v BCD_up_counter_TB.v 
vsim -voptargs=+acc work.BCD_up_counter_TB
add wave *
run -all
#quit -sim