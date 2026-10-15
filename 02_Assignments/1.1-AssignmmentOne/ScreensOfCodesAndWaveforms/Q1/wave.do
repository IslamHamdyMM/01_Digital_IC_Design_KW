onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Literal -height 20 /CircuitOne/A
add wave -noupdate -format Literal -height 20 /CircuitOne/B
add wave -noupdate -format Literal -height 20 /CircuitOne/C
add wave -noupdate -color {Orange Red} -format Literal -height 20 /CircuitOne/t1
add wave -noupdate -format Literal -height 20 /CircuitOne/D
add wave -noupdate -format Literal -height 20 /CircuitOne/E
add wave -noupdate -format Literal -height 20 /CircuitOne/F
add wave -noupdate -color {Orange Red} -format Literal -height 20 /CircuitOne/t2
add wave -noupdate -format Literal -height 20 /CircuitOne/Sel
add wave -noupdate -color Red -format Literal -height 20 /CircuitOne/Out
add wave -noupdate -color Red -format Literal -height 20 /CircuitOne/Out_Bar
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
WaveRestoreZoom {0 ns} {1225 ns}
