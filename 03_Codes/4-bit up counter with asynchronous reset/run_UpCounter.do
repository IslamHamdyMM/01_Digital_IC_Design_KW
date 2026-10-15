vlib work
vlog FourBit_UpCounter.v
vsim -voptargs=+acc work.FourBit_UpCounter
add wave *
run -all
#quit -sim