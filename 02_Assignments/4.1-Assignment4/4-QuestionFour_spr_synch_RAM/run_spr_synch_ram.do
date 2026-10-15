vlib work
vlog spr_synch_ram.v spr_synch_ram_tb.v 
vsim -voptargs=+acc work.spr_synch_ram_tb
add wave *
add wave -position insertpoint  \
sim:/spr_synch_ram_tb/DUT_m1/mem
run -all
#quit -sim