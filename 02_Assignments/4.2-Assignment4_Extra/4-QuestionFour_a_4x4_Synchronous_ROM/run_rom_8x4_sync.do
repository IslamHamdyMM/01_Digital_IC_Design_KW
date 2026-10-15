vlib work
vlog rom_8x4_sync.v rom_8x4_sync_tb.v 
vsim -voptargs=+acc work.rom_8x4_sync_tb
add wave *
run -all
#quit -sim