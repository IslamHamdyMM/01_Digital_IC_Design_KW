onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 18 /Seven_Segment_Display/A
add wave -noupdate -height 18 /Seven_Segment_Display/B
add wave -noupdate -height 18 /Seven_Segment_Display/OpCode
add wave -noupdate -color Yellow -height 18 /Seven_Segment_Display/Result
add wave -noupdate -color {Orange Red} -format Literal -height 18 /Seven_Segment_Display/Enable
add wave -noupdate -color Red -height 18 -expand -subitemconfig {{/Seven_Segment_Display/Out[6]} {-color Red -format Literal} {/Seven_Segment_Display/Out[5]} {-color Red -format Literal} {/Seven_Segment_Display/Out[4]} {-color Red -format Literal} {/Seven_Segment_Display/Out[3]} {-color Red -format Literal} {/Seven_Segment_Display/Out[2]} {-color Red -format Literal} {/Seven_Segment_Display/Out[1]} {-color Red -format Literal} {/Seven_Segment_Display/Out[0]} {-color Red -format Literal}} /Seven_Segment_Display/Out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors
quietly wave cursor active 0
configure wave -namecolwidth 221
configure wave -valuecolwidth 56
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
WaveRestoreZoom {0 ns} {2048 ns}
bookmark add wave bookmark0 {{0 ns} {701 ns}} 0
