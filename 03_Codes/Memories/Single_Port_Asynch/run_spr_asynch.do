vlib work
vlog Spr_asynch.v spr_asynch_tb.v 
vsim -voptargs=+acc work.spr_asynch_tb
add wave *
run -all
#quit -sim