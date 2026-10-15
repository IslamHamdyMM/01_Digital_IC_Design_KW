onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 20 -expand -subitemconfig {{/TwoToFour_Decoder/A[1]} {-color Green -format Literal -height 20} {/TwoToFour_Decoder/A[0]} {-color Green -format Literal -height 20}} /TwoToFour_Decoder/A
add wave -noupdate -height 20 -expand -subitemconfig {{/TwoToFour_Decoder/D[3]} {-color Red -format Literal -height 20} {/TwoToFour_Decoder/D[2]} {-color Red -format Literal -height 20} {/TwoToFour_Decoder/D[1]} {-color Red -format Literal -height 20} {/TwoToFour_Decoder/D[0]} {-color Red -format Literal -height 20}} /TwoToFour_Decoder/D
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
WaveRestoreZoom {0 ns} {1413 ns}
bookmark add wave bookmark0 {{0 ns} {701 ns}} 0
