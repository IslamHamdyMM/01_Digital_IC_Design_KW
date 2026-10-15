vlib work
vlog Four_bit_Ripple_counter.v Four_bit_synchronous_counter_TB.v Four_bit_synchronous_counter.v Q5_B_DFF.v
vsim -voptargs=+acc work.Four_bit_synchronous_counter_TB
add wave *
run -all
#quit -sim