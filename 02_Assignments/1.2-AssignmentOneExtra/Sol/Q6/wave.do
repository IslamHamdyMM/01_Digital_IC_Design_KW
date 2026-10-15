onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -color {Spring Green} -format Literal -height 20 /TwoToOneMUX/I0
add wave -noupdate -color Orange -format Literal -height 20 /TwoToOneMUX/I1
add wave -noupdate -color {Lime Green} -format Literal -height 20 /TwoToOneMUX/S0
add wave -noupdate -format Literal -height 20 /TwoToOneMUX/S0_Bar
add wave -noupdate -format Literal -height 20 /TwoToOneMUX/T1
add wave -noupdate -format Literal -height 20 /TwoToOneMUX/T2
add wave -noupdate -color Red -format Literal -height 20 /TwoToOneMUX/Y
TreeUpdate [SetDefaultTree]
WaveRestoreCursors
quietly wave cursor active 0
configure wave -namecolwidth 205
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
WaveRestoreZoom {0 ns} {1 us}
