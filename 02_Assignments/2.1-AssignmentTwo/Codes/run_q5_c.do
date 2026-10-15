vlib work
vlog Q5_C_FF.v
vsim -voptargs=+acc work.FlipFlop
add wave *
run -all
#quit -sim