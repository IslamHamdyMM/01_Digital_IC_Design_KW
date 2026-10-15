vlib work
vlog Sequence_010_Detector.v Sequence_010_Detector_tb.v 
vsim -voptargs=+acc work.Sequence_010_Detector_tb
add wave *
run -all
#quit -sim