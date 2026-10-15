vlib work
vlog Q1_N_Bit_ALU.v Q1_N_Bit_Alu_TB1.v
vsim -voptargs=+acc work.N_Bit_Alu_tb1_Randomized
add wave *
add wave -position insertpoint  \
sim:/N_Bit_Alu_tb1_Randomized/OPCODE_tb
run -all
#quit -sim