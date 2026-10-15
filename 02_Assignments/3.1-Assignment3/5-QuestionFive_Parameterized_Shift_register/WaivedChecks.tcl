# ==========================================================================
# Status Commands 
# Version 2021.1 4558100 win64 28-Jan-2021
# Timestamp     : ٢٠٢٦-٠٢-١٩ ١٥:٠١:٢٥
# Description   : Provides list of commands associated with the status(s) that are exported from GUI.
# Design        : Parameterized_Shift_register
# Database      : E:/Digital_IC_Design_Doploma_By_Kareem_W/Week3/Assignment3/5-QuestionFive_Parameterized_Shift_register/lint.db
# ==========================================================================


lint report item  -arg module=Parameterized_Shift_register  -arg file=Parameterized_Shift_register.v  -check {multi_ports_in_single_line} -message {Waived} -owner {Islam} -reviewer {Islam} -status {waived}
lint report item  -arg module=Parameterized_Shift_register  -arg reset=aclr  -arg file=Parameterized_Shift_register.v  -check {async_reset_active_high} -message {Waived} -owner {Islam} -reviewer {Islam} -status {waived}
lint report item  -arg module=Parameterized_Shift_register  -arg reset=aset  -arg file=Parameterized_Shift_register.v  -check {async_reset_active_high} -message {Waived} -owner {Islam} -reviewer {Islam} -status {waived}

# Completed writing status commands 
# ==========================================================================

