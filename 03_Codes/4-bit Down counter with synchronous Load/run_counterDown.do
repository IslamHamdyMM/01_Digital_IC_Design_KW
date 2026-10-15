vlib work
vlog FourBit_DownCounter.v
vsim -voptargs=+acc work.FourBit_DownCounter
add wave *
run -all
#quit -sim