vlib work
vlog FIFO.v FIFO_TB.v 
vsim -voptargs=+acc work.FIFO_TB
add wave *
add wave -position insertpoint  \
sim:/FIFO_TB/DUT_m1/mem
add wave -position insertpoint  \
sim:/FIFO_TB/DUT_m1/rd_counter \
sim:/FIFO_TB/DUT_m1/wr_counter
run -all
#quit -sim