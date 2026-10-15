onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Literal -height 20 /OneBitALU/A
add wave -noupdate -format Literal -height 20 /OneBitALU/A_Invert
add wave -noupdate -format Literal -height 20 /OneBitALU/A_Out
add wave -noupdate -format Literal -height 20 /OneBitALU/B
add wave -noupdate -format Literal -height 20 /OneBitALU/B_Invert
add wave -noupdate -format Literal -height 20 /OneBitALU/B_Out
add wave -noupdate -color {Spring Green} -format Literal -height 20 /OneBitALU/CarryIn
add wave -noupdate -height 20 /OneBitALU/Operation
add wave -noupdate -color Red -format Literal -height 20 /OneBitALU/Result
add wave -noupdate -color Red -format Literal -height 20 /OneBitALU/CarryOut
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {99 ns} 0} {{Cursor 2} {200 ns} 0} {{Cursor 3} {298 ns} 0} {{Cursor 4} {397 ns} 0} {{Cursor 5} {500 ns} 0} {{Cursor 6} {602 ns} 0} {{Cursor 7} {699 ns} 0} {{Cursor 8} {800 ns} 0} {{Cursor 9} {899 ns} 0} {{Cursor 10} {999 ns} 0}
quietly wave cursor active 10
configure wave -namecolwidth 163
configure wave -valuecolwidth 80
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
WaveRestoreZoom {0 ns} {2619 ns}
