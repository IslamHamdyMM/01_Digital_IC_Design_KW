vlib work
vlog Monitor_Serial_Bit_Stream.v Monitor_Serial_Bit_Stream_tb.v 
vsim -voptargs=+acc work.Monitor_Serial_Bit_Stream_tb
add wave *
run -all
#quit -sim