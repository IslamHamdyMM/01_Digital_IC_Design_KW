vlib work
vlog TwoToOneMUX_NAND.v TwoToOneMUX_TB.v
vsim -voptargs=+acc work.MUX_TB
add wave *
run -all
#quit -sim