vlib work
vlog Q2_N_Bit_ALU_Modified.v
vsim -voptargs=+acc work.N_Bit_ALU_Modified
add wave *
run -all
#quit -sim