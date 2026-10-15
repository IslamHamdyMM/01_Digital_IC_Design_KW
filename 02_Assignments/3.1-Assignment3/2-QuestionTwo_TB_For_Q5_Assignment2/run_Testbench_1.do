vlib work
vlog Q5_B_DFF.v Testbench_1.v
vsim -voptargs=+acc work.Testbench_1
add wave *
run -all
#quit -sim