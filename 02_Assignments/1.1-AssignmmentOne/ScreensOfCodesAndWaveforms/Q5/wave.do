onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 20 -expand -subitemconfig {{/EvenParity/A[7]} {-format Literal -height 20} {/EvenParity/A[6]} {-format Literal -height 20} {/EvenParity/A[5]} {-format Literal -height 20} {/EvenParity/A[4]} {-format Literal -height 20} {/EvenParity/A[3]} {-format Literal -height 20} {/EvenParity/A[2]} {-format Literal -height 20} {/EvenParity/A[1]} {-format Literal -height 20} {/EvenParity/A[0]} {-format Literal -height 20}} /EvenParity/A
add wave -noupdate -color Red -format Literal -height 20 /EvenParity/Parity_Bit
add wave -noupdate -color Yellow -height 20 -expand -subitemconfig {{/EvenParity/Out_With_Parity[8]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[7]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[6]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[5]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[4]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[3]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[2]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[1]} {-color Yellow -format Literal -height 20} {/EvenParity/Out_With_Parity[0]} {-color Yellow -format Literal -height 20}} /EvenParity/Out_With_Parity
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
WaveRestoreZoom {0 ns} {866 ns}
bookmark add wave bookmark0 {{0 ns} {701 ns}} 0
