vlib work
vlog Encoding.v OneHotEncoding_TB.v
vsim -voptargs=+acc work.OneHotEncoding_TB
add wave *
run -all
#quit -sim