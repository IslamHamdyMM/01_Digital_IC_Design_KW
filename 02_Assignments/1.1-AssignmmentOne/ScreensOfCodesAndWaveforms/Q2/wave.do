onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 20 /CircuitTwo/D
add wave -noupdate -color Orange -format Literal -height 20 /CircuitTwo/t1
add wave -noupdate -color Orange -format Literal -height 20 /CircuitTwo/t2
add wave -noupdate -format Literal -height 20 /CircuitTwo/A
add wave -noupdate -format Literal -height 20 /CircuitTwo/B
add wave -noupdate -format Literal -height 20 /CircuitTwo/C
add wave -noupdate -color Orange -format Literal -height 20 /CircuitTwo/t3
add wave -noupdate -color {Medium Blue} -format Literal -height 20 /CircuitTwo/Sel
add wave -noupdate -color Red -format Literal -height 20 /CircuitTwo/Out
add wave -noupdate -color Red -format Literal -height 20 /CircuitTwo/Out_Bar
TreeUpdate [SetDefaultTree]
WaveRestoreCursors
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {1254 ns}
bookmark add wave bookmark0 {{0 ns} {701 ns}} 0
