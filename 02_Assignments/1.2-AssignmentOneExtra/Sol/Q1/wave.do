onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 20 -expand -subitemconfig {{/Range_Detector/A[3]} {-format Literal -height 20} {/Range_Detector/A[2]} {-format Literal -height 20} {/Range_Detector/A[1]} {-format Literal -height 20} {/Range_Detector/A[0]} {-format Literal -height 20}} /Range_Detector/A
add wave -noupdate -color Pink -format Literal -height 20 /Range_Detector/Out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors
quietly wave cursor active 0
configure wave -namecolwidth 166
configure wave -valuecolwidth 40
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
WaveRestoreZoom {0 ns} {1102 ns}
