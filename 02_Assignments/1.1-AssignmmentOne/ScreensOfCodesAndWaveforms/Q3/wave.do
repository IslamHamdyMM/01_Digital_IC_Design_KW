onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 25 /Four_Bit_Adder/A
add wave -noupdate -height 25 /Four_Bit_Adder/B
add wave -noupdate -color Red -height 25 -subitemconfig {{/Four_Bit_Adder/C[3]} {-color Red} {/Four_Bit_Adder/C[2]} {-color Red} {/Four_Bit_Adder/C[1]} {-color Red} {/Four_Bit_Adder/C[0]} {-color Red}} /Four_Bit_Adder/C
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
WaveRestoreZoom {0 ns} {1624 ns}
bookmark add wave bookmark0 {{0 ns} {701 ns}} 0
