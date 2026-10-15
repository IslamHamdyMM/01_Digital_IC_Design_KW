vlib work
vlog Sequence_DIV3_Detector.v Sequence_DIV3_Detector_TB.v 
vsim -voptargs=+acc work.Sequence_DIV3_Detector_TB
add wave *
run -all
#quit -sim