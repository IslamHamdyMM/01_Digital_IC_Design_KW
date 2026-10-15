vlib work
vlog Q5_B_DFF.v
vsim -voptargs=+acc work.D_FF
add wave *
run -all
#quit -sim