vlib work
vlog D_FF.v TB_DFF.v
vsim -voptargs=+acc work.TB_DFF
add wave *
run -all
#quit -sim