vlib work
vlog Parameterized_Clock_Divider.v Parameterized_Clock_Divider_TB.v 
vsim -voptargs=+acc work.Parameterized_Clock_Divider_TB
add wave *
run -all
#quit -sim