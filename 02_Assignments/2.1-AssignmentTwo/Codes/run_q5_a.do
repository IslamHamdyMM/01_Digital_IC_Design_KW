vlib work
vlog Q5_A_TFF.v
vsim -voptargs=+acc work.T_FF
add wave *
run -all
#quit -sim