vlib work
vlog Encoding.v
vsim -voptargs=+acc work.Encoding
add wave *
run -all
#quit -sim