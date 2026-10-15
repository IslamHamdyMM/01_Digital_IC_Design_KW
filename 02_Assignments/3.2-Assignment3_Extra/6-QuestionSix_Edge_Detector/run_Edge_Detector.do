vlib work
vlog Negative_Edge_Detector.v Positive_Edge_Detector.v Edge_Detector.v Edge_Detector_TB.v
vsim -voptargs=+acc work.Edge_Detector_TB
add wave *
run -all
#quit -sim