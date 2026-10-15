onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Literal -height 20 /TwoToOneMUX_B/I0
add wave -noupdate -format Literal -height 20 /TwoToOneMUX_B/I1
add wave -noupdate -format Literal -height 20 /TwoToOneMUX_B/S0
add wave -noupdate -color {Orange Red} -format Literal -height 20 /TwoToOneMUX_B/S0_Bar
add wave -noupdate -color Yellow -format Literal -height 20 /TwoToOneMUX_B/T1
add wave -noupdate -color Yellow -format Literal -height 20 /TwoToOneMUX_B/T2
add wave -noupdate -color {Spring Green} -format Literal -height 20 /TwoToOneMUX_B/Y
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 196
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
WaveRestoreZoom {0 ns} {1008 ns}
