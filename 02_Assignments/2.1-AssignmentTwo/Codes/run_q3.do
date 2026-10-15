vlib work
vlog Q3_Data_Latch_active_low_Clear.v
vsim -voptargs=+acc work.Data_Latch_active_low_Clear
add wave *
run -all
#quit -sim