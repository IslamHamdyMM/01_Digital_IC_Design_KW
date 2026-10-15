vlib work
vlog  Parameterized_Shift_register_TB.v Parameterized_Shift_register.v
vsim -voptargs=+acc work.Parameterized_Shift_register_TB
add wave *
run -all
#quit -sim