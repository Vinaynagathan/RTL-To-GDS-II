
    create_library_set -name slow_lib  -timing {/tech/libraries/RAK_LIBS/lib/max/slow.lib}




    create_library_set -name fast_lib  -timing {/tech/libraries/RAK_LIBS/lib/min/fast.lib}




    # For calibrated post-route RC extraction, configure a
    # technology-specific cap table or Quantus tech file here.
    create_rc_corner -name rc




    create_delay_corner -name slow_corner  -library_set slow_lib -rc_corner rc




    create_delay_corner -name fast_corner  -library_set fast_lib -rc_corner rc




    create_constraint_mode -name functional  -sdc_files {outputs/alu32_top_mapped.sdc}




    create_analysis_view -name setup_view  -constraint_mode functional -delay_corner slow_corner




    create_analysis_view -name hold_view  -constraint_mode functional -delay_corner fast_corner




    set_analysis_view -setup {setup_view} -hold {hold_view}

