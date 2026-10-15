vlib work
vlog Q5_A_TFF.v Testbench_2.v
vsim -voptargs=+acc work.Testbench_2
add wave *
run -all
#quit -sim