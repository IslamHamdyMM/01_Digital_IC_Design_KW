vlib work
vlog N_Bit_Up_Down_Counter.v
vsim -voptargs=+acc work.N_Bit_Up_Down_Counter
add wave *
run -all
#quit -sim