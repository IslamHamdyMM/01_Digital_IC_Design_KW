vlib work
vlog Four_bit_Ripple_counter.v Four_bit_Ripple_counter_TB.v Q5_B_DFF.v
vsim -voptargs=+acc work.Four_bit_Ripple_counter_TB
add wave *
run -all
#quit -sim