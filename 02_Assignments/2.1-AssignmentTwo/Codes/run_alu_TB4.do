vlib work
vlog Q1_N_Bit_ALU.v Q1_N_Bit_Alu_TB4.v
vsim -voptargs=+acc work.N_Bit_Alu_tb4_Randomized
add wave *
add wave -position insertpoint  \
sim:/N_Bit_Alu_tb4_Randomized/OPCODE_tb
run -all
#quit -sim