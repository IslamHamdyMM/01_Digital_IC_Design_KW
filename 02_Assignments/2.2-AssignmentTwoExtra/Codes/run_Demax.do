vlib work
vlog OneToFourDemultiplexer.v OneToFourDemultiplexer_TB.v
vsim -voptargs=+acc work.Demax_TB
add wave *
run -all
#quit -sim