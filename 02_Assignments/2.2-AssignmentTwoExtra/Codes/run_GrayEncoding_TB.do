vlib work
vlog Encoding.v GrayEncoding_TB.v
vsim -voptargs=+acc work.GrayEncoding_TB
add wave *
run -all
#quit -sim