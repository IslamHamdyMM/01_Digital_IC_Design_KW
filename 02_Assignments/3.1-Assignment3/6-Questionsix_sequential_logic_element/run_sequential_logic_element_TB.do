vlib work
vlog  sequential_logic_element_TB.v sequential_logic_element.v
vsim -voptargs=+acc work.sequential_logic_element_TB
add wave *
run -all
#quit -sim