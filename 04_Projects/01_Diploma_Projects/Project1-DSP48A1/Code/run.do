vlib work
vlog Spartan6_DSP48A1.v TB.v pipe_reg.v
vsim -voptargs=+acc work.TB
add wave *
run -all
#quit -sim