# SpyGlass 命令手册索引

来源: `$SPYGLASS_HOME/auxi/help_doc/man/man1`（SpyGlass X-2025.06）
共 769 个 sg_shell 命令。

> 约束相关先看：`sgdc` `read_file` `waive` `clock` `reset`
> `set_parameter` `set_goal_option` `addpolicy` `define_goal`
> `current_goal` `current_methodology` `overloadrules` `define_severity`

| 命令 | 说明 |
| --- | --- |
| [87](./cmds/87.txt) | BOOLEAN |
| [DEBUG](./cmds/DEBUG.txt) | DEBUG    -    Decompiles debug information about various stages during |
| [I](./cmds/I.txt) | I    -    Specifies the directories search path. |
| [LICENSEDEBUG](./cmds/LICENSEDEBUG.txt) | LICENSEDEBUG    -    Prints license debug information on the screen. |
| [WAIVE_DEBUG](./cmds/WAIVE_DEBUG.txt) | WAIVE_DEBUG    -    Decompiles debug information about various flows of |
| [abstract_file_name_style](./cmds/abstract_file_name_style.txt) | abstract_file_name_style   -    The option generates file name parallel |
| [abstract_instance](./cmds/abstract_instance.txt) | specifies abstract_instance constraint |
| [abstract_port](./cmds/abstract_port.txt) | specifies abstract_port constraint |
| [abstract_port_clk_backref_off](./cmds/abstract_port_clk_backref_off.txt) | abstract_port_clk_backref_off    -    for not showing cross probe data |
| [abstract_searchpath](./cmds/abstract_searchpath.txt) | abstract_searchpath    -    In SoC flow specify this option to locate |
| [activity](./cmds/activity.txt) | specifies activity constraint |
| [activity_data](./cmds/activity_data.txt) | Specifies a simulation file for the SpyGlass Power Estimation and |
| [add_to_collection](./cmds/add_to_collection.txt) | Add object(s) to a base collection and form a new collection. The |
| [addpolicy](./cmds/addpolicy.txt) | Adds policies to an existing goal |
| [addrules](./cmds/addrules.txt) | addrules    -    Selectively adds a rule in Current Goal. |
| [aggregate_report](./cmds/aggregate_report.txt) | aggregate_report    -    Specifies the aggregate report format type(s) |
| [aggregate_report_config_file](./cmds/aggregate_report_config_file.txt) | aggregate_report_config_file    -    Specifies the aggregate report |
| [aggregate_reportdir](./cmds/aggregate_reportdir.txt) | aggregate_reportdir    -    Specifies the directory aggregate report to |
| [alias](./cmds/alias.txt) | Creates an alias for a group of word(s) |
| [allow_celldefine_as_top](./cmds/allow_celldefine_as_top.txt) | allow_celldefine_as_top    -    Specifies to perform rule-checking on |
| [allow_combo_logic](./cmds/allow_combo_logic.txt) | specifies allow_combo_logic constraint |
| [allow_constraints_override](./cmds/allow_constraints_override.txt) | allow_constraints_override    -    Allowing constraints override based |
| [allow_duplicate_files](./cmds/allow_duplicate_files.txt) | BOOLEAN |
| [allow_fatal_downgrade](./cmds/allow_fatal_downgrade.txt) | The option allows overloading of FATAL sgdc rules which is now off by |
| [allow_module_override](./cmds/allow_module_override.txt) | allow_module_override    -    Allows duplicate module/UDP definitions. |
| [allow_non_lrm](./cmds/allow_non_lrm.txt) | enableSV    -    Enables certain non standard features in Verilog |
| [allow_param_mismatch_file](./cmds/allow_param_mismatch_file.txt) | allow_param_mismatch_file    -    for providing the file list on which |
| [allow_recursion_limit](./cmds/allow_recursion_limit.txt) | allow_recursion_limit    -    Specifies a limit set in jaguar for |
| [allowed_path](./cmds/allowed_path.txt) | specifies allowed_path constraint |
| [allowed_value](./cmds/allowed_value.txt) | specifies allowed_value constraint |
| [antenna_cell](./cmds/antenna_cell.txt) | specifies antenna_cell constraint |
| [aon_buffered_signals](./cmds/aon_buffered_signals.txt) | specifies aon_buffered_signals constraint |
| [append_to_collection](./cmds/append_to_collection.txt) | Add object(s) to a collection, modifying the variable containing it |
| [assume_path](./cmds/assume_path.txt) | specifies assume_path constraint |
| [async_disable](./cmds/async_disable.txt) | specifies async_disable constraint |
| [atspeed_clock_frequency](./cmds/atspeed_clock_frequency.txt) | specifies atspeed_clock_frequency constraint |
| [auto_restore](./cmds/auto_restore.txt) | auto_restore    -    Enables restore of design query data as part of |
| [auto_save](./cmds/auto_save.txt) | auto_save    -    Enables save of design query data as part of run_goal |
| [avf_statistical_analysis_dir](./cmds/avf_statistical_analysis_dir.txt) | STRING |
| [backCompatTags](./cmds/backCompatTags.txt) | backCompatTags    -    disable enhancements done as per internal |
| [balanced_clock](./cmds/balanced_clock.txt) | specifies balanced_clock constraint |
| [benchmark](./cmds/benchmark.txt) | Used for inspecting run-time and memory usage between two |
| [bifurcate_goals](./cmds/bifurcate_goals.txt) | gen_nglint_tcl    -    bifurcate_goals option |
| [blackbox_power](./cmds/blackbox_power.txt) | specifies blackbox_power constraint |
| [block](./cmds/block.txt) | specifies block constraint |
| [block_abstract](./cmds/block_abstract.txt) | block_abstract    -    To enable generation of abstract model during |
| [block_abstract_directory](./cmds/block_abstract_directory.txt) | block_abstract_directory    -    Specify directory name where products |
| [block_level_sanity](./cmds/block_level_sanity.txt) | block_level_sanity    -    If this option is given and if value |
| [blocksize](./cmds/blocksize.txt) | specifies blocksize constraint |
| [breakpoint](./cmds/breakpoint.txt) | specifies breakpoint constraint |
| [buffer_decompile_sgdc](./cmds/buffer_decompile_sgdc.txt) | buffer_decompile_sgdc    -    for decompiling sgdc in DesignWaiver.sgdc |
| [buildtop](./cmds/buildtop.txt) | buildtop    -    for specifying top module for language check rules. |
| [bypass](./cmds/bypass.txt) | specifies bypass constraint |
| [cachedir](./cmds/cachedir.txt) | cachedir    -     Specifies the directory where library compilation |
| [capture](./cmds/capture.txt) | Captures output (stdout/stderr) of script to a file |
| [cdc_false_path](./cmds/cdc_false_path.txt) | specifies cdc_false_path constraint |
| [cdpl_logdir](./cmds/cdpl_logdir.txt) | cdpl_logdir    -    for specifying directory where CDPL log files will |
| [cell_hookup](./cmds/cell_hookup.txt) | specifies cell_hookup constraint |
| [cell_library](./cmds/cell_library.txt) | cell_library    -    Skip rule-checking on design units loaded from |
| [check_celldefine](./cmds/check_celldefine.txt) | check_celldefine    -    Turns on the rule-checking on all the |
| [check_if_else_reset](./cmds/check_if_else_reset.txt) | check_if_else_reset    -    Detecting "sync preset" if "sync clear" is |
| [checkdu](./cmds/checkdu.txt) | checkdu    -    Specifies the design hierarchy (level) for |
| [checkip](./cmds/checkip.txt) | checkip    -    Specifies the design units for rule-checking. |
| [clock_buffer](./cmds/clock_buffer.txt) | specifies clock_buffer constraint |
| [clock_gating](./cmds/clock_gating.txt) | specifies clock_gating constraint |
| [clock_group](./cmds/clock_group.txt) | specifies clock_group constraint |
| [clock_pin](./cmds/clock_pin.txt) | specifies clock_pin constraint |
| [clock_root](./cmds/clock_root.txt) | specifies clock_root constraint |
| [clock_shaper](./cmds/clock_shaper.txt) | specifies clock_shaper constraint |
| [close_project](./cmds/close_project.txt) | Closes the active project |
| [collection_display_limit](./cmds/collection_display_limit.txt) | collection_display_limit - Specifies the maximum number of objects that |
| [compare_collections](./cmds/compare_collections.txt) | Used to compare two collections, returning 0 if they match |
| [compat_opts](./cmds/compat_opts.txt) | compat_opts    -     Specify the compatible options |
| [compile_design](./cmds/compile_design.txt) | Used to synthesize and flatten the design to check synthesis errors |
| [compile_dw_with_dc](./cmds/compile_dw_with_dc.txt) | compile_dw_with_dc    -    Compile DW module through DC |
| [complex_cell](./cmds/complex_cell.txt) | specifies complex_cell constraint |
| [compressed_abstract](./cmds/compressed_abstract.txt) | compressed_abstract    -    for generating and reading compressed |
| [compressor](./cmds/compressor.txt) | specifies compressor constraint |
| [configure_lint_multidim_busmerge](./cmds/configure_lint_multidim_busmerge.txt) | configure_lint_multidim_busmerge    -     Specify the compatible |
| [connect_chain](./cmds/connect_chain.txt) | specifies connect_chain constraint |
| [connect_gate](./cmds/connect_gate.txt) | specifies connect_gate constraint |
| [consolidate_reportdir](./cmds/consolidate_reportdir.txt) | consolidate_reportdir    -    This option may be used to specify a |
| [convert_clock_period](./cmds/convert_clock_period.txt) | convert_clock_period    -    (Optional) |
| [convert_sgdc2adc](./cmds/convert_sgdc2adc.txt) | converts sgdc commands specified in an input file to corresponding |
| [convert_swl2awl](./cmds/convert_swl2awl.txt) | converts waiver commands specified in an input file to |
| [create_clock](./cmds/create_clock.txt) | specifies create_clock constraint |
| [create_clock_attribute](./cmds/create_clock_attribute.txt) | specifies create_clock_attribute constraint |
| [create_generated_clock](./cmds/create_generated_clock.txt) | specifies create_generated_clock constraint |
| [current_design](./cmds/current_design.txt) | Used to select a current_design for interactive constraint and |
| [current_goal](./cmds/current_goal.txt) | Used to select a goal |
| [current_instance](./cmds/current_instance.txt) | Used to select a scope (instance) for design query on |
| [current_methodology](./cmds/current_methodology.txt) | Selects a methodology |
| [current_project](./cmds/current_project.txt) | Shows data of current_project |
| [dbist](./cmds/dbist.txt) | specifies dbist constraint |
| [dc_dw_files_path](./cmds/dc_dw_files_path.txt) | dc_dw_files_path     -    This option is used to specify path for dw |
| [dc_dware_files_path](./cmds/dc_dware_files_path.txt) | dc_dware_files_path     -    This option is used to specify path for |
| [debug_comments](./cmds/debug_comments.txt) | LIST |
| [debug_nom_editing_rule](./cmds/debug_nom_editing_rule.txt) |  |
| [decompile_block_constraints](./cmds/decompile_block_constraints.txt) | decompile_block_constraints -  This is a boolean switch and requires no |
| [decompile_expanded_constraints](./cmds/decompile_expanded_constraints.txt) | decompile_expanded_constraints    -    If this option is given, |
| [decompile_mod_names](./cmds/decompile_mod_names.txt) | decompile_mod_names    -    decompile_mod_names option |
| [decompile_nested_sgdc_constraints](./cmds/decompile_nested_sgdc_constraints.txt) | decompile_nested_sgdc_constraints -  This is a boolean switch and |
| [decompressor](./cmds/decompressor.txt) | specifies decompressor constraint |
| [default_adc_file](./cmds/default_adc_file.txt) | default_adc_file    -    Specifies the default file to save adc |
| [default_waiver_file](./cmds/default_waiver_file.txt) | default_waiver_file    -    Specifies the default waiver file for |
| [define](./cmds/define.txt) | define    -    Adds the specified macro definitions. |
| [define_cell_sim_depth](./cmds/define_cell_sim_depth.txt) | define_cell_sim_depth    -    Specifies the threshold limit for logic |
| [define_filter](./cmds/define_filter.txt) | Used for defining the criteria to filter a set of messages from the |
| [define_goal](./cmds/define_goal.txt) | Used to define custom goal in current selected methodology |
| [define_illegal_input_values](./cmds/define_illegal_input_values.txt) | specifies define_illegal_input_values constraint |
| [define_incr_dirmap](./cmds/define_incr_dirmap.txt) | define_incr_dirmap    -    Provides mapping for different locations of |
| [define_legal_input_values](./cmds/define_legal_input_values.txt) | specifies define_legal_input_values constraint |
| [define_library_group](./cmds/define_library_group.txt) | Defines the groups of synopsys technology libraries at different PVT |
| [define_regression](./cmds/define_regression.txt) | Used to define a regression setup containing goal(s) |
| [define_report](./cmds/define_report.txt) | Used to define a new report with given name |
| [define_reset_order](./cmds/define_reset_order.txt) | specifies define_reset_order constraint |
| [define_rule_group](./cmds/define_rule_group.txt) | specifies define_rule_group constraint |
| [define_runflow](./cmds/define_runflow.txt) | specifies define_runflow constraint |
| [define_severity](./cmds/define_severity.txt) | define_severity    -    Defines a user-specified severity label. |
| [define_sgdc_severity_class](./cmds/define_sgdc_severity_class.txt) | Marks the begin of set of constraints with specified severity |
| [define_sl_module](./cmds/define_sl_module.txt) | specifies define_sl_module constraint |
| [define_tag](./cmds/define_tag.txt) | specifies define_tag constraint |
| [define_user_attribute](./cmds/define_user_attribute.txt) | Used to define a new user-defined attribute. |
| [define_view](./cmds/define_view.txt) | Used to define how the messages selected via define_filter should |
| [deltacheck_ignore_instance](./cmds/deltacheck_ignore_instance.txt) | specifies deltacheck_ignore_instance constraint |
| [deltacheck_ignore_module](./cmds/deltacheck_ignore_module.txt) | specifies deltacheck_ignore_module constraint |
| [deltacheck_start](./cmds/deltacheck_start.txt) | specifies deltacheck_start constraint |
| [deltacheck_stop_instance](./cmds/deltacheck_stop_instance.txt) | specifies deltacheck_stop_instance constraint |
| [deltacheck_stop_module](./cmds/deltacheck_stop_module.txt) | specifies deltacheck_stop_module constraint |
| [deltacheck_stop_signal](./cmds/deltacheck_stop_signal.txt) | specifies deltacheck_stop_signal constraint |
| [design_map_info](./cmds/design_map_info.txt) | The design_map_info constraint is used to specify a mapping |
| [designread_disable_flatten](./cmds/designread_disable_flatten.txt) | designread_disable_flatten    -    To disable flattening during |
| [designread_enable_synthesis](./cmds/designread_enable_synthesis.txt) | designread_enable_synthesis    -    To enable synthesis during design |
| [designread_synthesis_mode](./cmds/designread_synthesis_mode.txt) | designread_synthesis_mode    -    Specifies mode in which synthesis |
| [destroy_user_attribute](./cmds/destroy_user_attribute.txt) | Used to destroy an attribute. |
| [diamond_operator](./cmds/diamond_operator.txt) | enableSV    -    Enables diamond operator support in instances in |
| [disable_Vlog2005_lrm_naming](./cmds/disable_Vlog2005_lrm_naming.txt) | disable_Vlog2005_lrm_naming       -       (Optional) Disables |
| [disable_amg](./cmds/disable_amg.txt) | disable_amg    -    Disables AMG flow in optimized synthesis |
| [disable_auto_migrate_waiver](./cmds/disable_auto_migrate_waiver.txt) | disable_auto_migrate_waiver    -     Disables the auto migration of |
| [disable_block_file](./cmds/disable_block_file.txt) | disable_block_file    -    to disable generation of block_file in |
| [disable_bp_cache](./cmds/disable_bp_cache.txt) | disable_bp_cache    -    disables caching of blocked path value for |
| [disable_bus_merge](./cmds/disable_bus_merge.txt) | disable_bus_merge    -    Disable bus merge for specified rules. |
| [disable_cached_file_match](./cmds/disable_cached_file_match.txt) | disable_cached_file_match    -    disable_cached_file_match option |
| [disable_comments_span](./cmds/disable_comments_span.txt) | L<> |
| [disable_deferred_disk_write](./cmds/disable_deferred_disk_write.txt) | BOOLEAN |
| [disable_encrypted_hdl_checks](./cmds/disable_encrypted_hdl_checks.txt) | disable_encrypted_hdl_checks    -     Disables RTL rule-checking on the |
| [disable_event_mgr](./cmds/disable_event_mgr.txt) | disable_event_mgr    -    disables event memory manager during flat |
| [disable_flop_enable_relax_check](./cmds/disable_flop_enable_relax_check.txt) | L<> |
| [disable_flop_enable_relax_check_rst](./cmds/disable_flop_enable_relax_check_rst.txt) | L<> |
| [disable_hdlin_synthesis_off_skip_text](./cmds/disable_hdlin_synthesis_off_skip_text.txt) | disable_hdlin_synthesis_off_skip_text    -    Disables interpretation |
| [disable_hdlin_translate_off_skip_text](./cmds/disable_hdlin_translate_off_skip_text.txt) | disable_hdlin_translate_off_skip_text    -    Disables interpretation |
| [disable_hdllibdu_lexical_checks](./cmds/disable_hdllibdu_lexical_checks.txt) | disable_hdllibdu_lexical_checks    -    Disallows lexical rule checking |
| [disable_html_report](./cmds/disable_html_report.txt) | disable_html_report    -    Disables html report generation |
| [disable_infer_async_rst_latch](./cmds/disable_infer_async_rst_latch.txt) | disable_infer_async_rst_latch - Triggers multi threading for rtlc in |
| [disable_le_levelize](./cmds/disable_le_levelize.txt) | disable_le_levelize    -    disables levelization during logic engine |
| [disable_libhdl_lang_inference](./cmds/disable_libhdl_lang_inference.txt) | disable_libhdl_lang_inference    -    Disable lang inference for source |
| [disable_msg_tag_merging](./cmds/disable_msg_tag_merging.txt) | disable_msg_tag_merging -    Disables message tag merging support. |
| [disable_multi_process](./cmds/disable_multi_process.txt) | disable_multi_process - Disables multi processing for rtlc in base |
| [disable_multidim_and_connpoint](./cmds/disable_multidim_and_connpoint.txt) | disable_multidim_and_connpoint -     disable reporting conn-point names |
| [disable_multiple_elaboration_check](./cmds/disable_multiple_elaboration_check.txt) | disable_multiple_elaboration_check    -    This option will waive |
| [disable_rdc_import_use_bbox](./cmds/disable_rdc_import_use_bbox.txt) | L<> |
| [disable_report](./cmds/disable_report.txt) | disable_report    -    This option may be used to specify reports which |
| [disable_rtl_deadcode_extended](./cmds/disable_rtl_deadcode_extended.txt) | disable_rtl_deadcode_extended    -    disable_rtl_deadcode_extended |
| [disable_rule_perf_reporting](./cmds/disable_rule_perf_reporting.txt) | disable_rule_perf_reporting    -    disable_rule_perf_reporting option |
| [disable_scopevar_elab_flow](./cmds/disable_scopevar_elab_flow.txt) | disable_scopevar_elab_flow    -    disable_scopevar_elab_flow option |
| [disable_timing](./cmds/disable_timing.txt) | specifies disable_timing constraint |
| [disable_turbo_param](./cmds/disable_turbo_param.txt) | disable_turbo_param    -    disable_turbo_param option |
| [disable_turbo_rules](./cmds/disable_turbo_rules.txt) | disable_turbo_rules -    disable_turbo_rules option |
| [disable_unused_global_objects](./cmds/disable_unused_global_objects.txt) | disable_unused_global_objects    -    disable_unused_global_objects |
| [disallow_view_delete](./cmds/disallow_view_delete.txt) | disallow_view_delete    -    Disables the Large Design Processing Mode. |
| [dnc_param](./cmds/dnc_param.txt) | dnc_param    -    Sets the specified VHDL generics and Verilog |
| [do_flat_name_check](./cmds/do_flat_name_check.txt) | do_flat_name_check    -    If this option is given and if value |
| [do_sanity_precomp_viol_count](./cmds/do_sanity_precomp_viol_count.txt) | do_sanity_precomp_viol_count    -    for doing sanity check on number |
| [do_sca_audit](./cmds/do_sca_audit.txt) | do_sca_audit    -    Enables SCA audit checking. |
| [do_sgdc_checks_post_synth](./cmds/do_sgdc_checks_post_synth.txt) | do_sgdc_checks_post_synth    -    for deferring sgdc existence checks |
| [domain](./cmds/domain.txt) | specifies domain constraint |
| [domain_override](./cmds/domain_override.txt) | specifies domain_override constraint |
| [dont_migrate_file](./cmds/dont_migrate_file.txt) | dont_migrate_file    -    dont_migrate_file option |
| [dont_report_inside_design_package](./cmds/dont_report_inside_design_package.txt) | dont_report_inside_design_package    -    violations from inside design |
| [dont_report_outside_design_package](./cmds/dont_report_outside_design_package.txt) | dont_report_outside_design_package    -    violations on outside design |
| [dont_save_deleted_waivers](./cmds/dont_save_deleted_waivers.txt) | dont_save_deleted_waivers    -    dont_save_deleted_waivers option |
| [dont_touch](./cmds/dont_touch.txt) | specifies dont_touch constraint |
| [dont_use_cells_for_opt_data](./cmds/dont_use_cells_for_opt_data.txt) | ingore while generating LBF library . |
| [dq_design_view_type](./cmds/dq_design_view_type.txt) | dq_design_view_type - Specifies the view on which design query commands |
| [dump_all_modes](./cmds/dump_all_modes.txt) | dump_all_modes    -    Enable both 32-bit and 64-bit pre-compiled HDL |
| [dump_block_scoped_constr](./cmds/dump_block_scoped_constr.txt) | dump_block_scoped_constr    -    for dumping lower block level scoped |
| [dump_encrypted_filelist](./cmds/dump_encrypted_filelist.txt) | dump_encrypted_filelist    -    for dumping the encrypted file list in |
| [dump_inactive_rules](./cmds/dump_inactive_rules.txt) | gen_active_rules_report   -   enables printing inactive rules in |
| [dump_instances_with_name_dont_touch](./cmds/dump_instances_with_name_dont_touch.txt) | dump_instances_with_name_dont_touch    -    for dumping non-leaf |
| [dump_local_param](./cmds/dump_local_param.txt) | dump_local_param    -    for dumping local parameters in abstract |
| [dump_nested_import_content](./cmds/dump_nested_import_content.txt) | dump_nested_import_content      -    Specify to dump BFDS section of |
| [dump_nested_import_without_qdelimter](./cmds/dump_nested_import_without_qdelimter.txt) | dump_nested_import_without_qdelimter    -    for dumping nested sgdc |
| [dump_no_viol_in_abstract](./cmds/dump_no_viol_in_abstract.txt) | dump_no_viol_in_abstract    -    for dumping the zero violations rule |
| [dump_outside_design_info](./cmds/dump_outside_design_info.txt) | dump_outside_design_info    -    for dumping extra information  of |
| [dump_precompile_builtin](./cmds/dump_precompile_builtin.txt) | dump_precompile_builtin    -    Saves design parsing builtin messages |
| [dw](./cmds/dw.txt) | dw    -    Enables DesignWare component support in console/batch |
| [dw_options](./cmds/dw_options.txt) | dw_options     -    This option is used to control the following based |
| [dw_precompile](./cmds/dw_precompile.txt) | dw_precompile    -    Option to enable DesignWare component |
| [elab_precompile](./cmds/elab_precompile.txt) | elab_precompile    -    Enables elaboration in single step |
| [enablePackaging](./cmds/enablePackaging.txt) | enablePackaging    -    Enables abstract model packaging flow |
| [enableSV](./cmds/enableSV.txt) | enableSV    -    Enables parsing of SystemVerilog constructs. |
| [enableSV09](./cmds/enableSV09.txt) | enableSV09    -    Enables parsing of SystemVerilog constructs. |
| [enableSV12](./cmds/enableSV12.txt) | enableSV12    -    Enables parsing of SystemVerilog constructs. |
| [enableSVA](./cmds/enableSVA.txt) | enableSVA    -    Enables parsing of SystemVerilog constructs and SV |
| [enableV05](./cmds/enableV05.txt) | enableV05    -    Enables parsing of Verilog 2005 constructs. |
| [enable_abstract_blocks_schematic](./cmds/enable_abstract_blocks_schematic.txt) | enable_abstract_blocks_schematic    -    List of names of abstracted |
| [enable_amg](./cmds/enable_amg.txt) | enable_amg    -    Enables AMG flow in base synthesis. |
| [enable_boost_regex](./cmds/enable_boost_regex.txt) | enable_boost_regex    -    enable_boost_regex option |
| [enable_childarray](./cmds/enable_childarray.txt) | enable_childarray    -    force creation of array to store child |
| [enable_comb_opt](./cmds/enable_comb_opt.txt) | enable_comb_opt    -    Enables combinational optimisations in classic |
| [enable_const_prop_thru_seq](./cmds/enable_const_prop_thru_seq.txt) | enable_const_prop_thru_seq    -    (Optional) Allows constant |
| [enable_custom_sorting](./cmds/enable_custom_sorting.txt) | enable_custom_sorting    -    enable_custom_sorting option |
| [enable_detailed_hierarchy](./cmds/enable_detailed_hierarchy.txt) | enable_detailed_hierarchy    -    enable_detailed_hierarchy option |
| [enable_dirty_input](./cmds/enable_dirty_input.txt) | enable_dirty_input    -       Able to consume dirty RTl. |
| [enable_elab_rules](./cmds/enable_elab_rules.txt) | enable_elab_rules    -    for enabling elabdu rules in SGUM flow. |
| [enable_enc_ip_waivers](./cmds/enable_enc_ip_waivers.txt) | turbo    -    enable_enc_ip_waivers option |
| [enable_event_mgr](./cmds/enable_event_mgr.txt) | enable_event_mgr    -    enables event memory manager during flat |
| [enable_faster_obs_eval](./cmds/enable_faster_obs_eval.txt) | enable_faster_obs_eval    -    Enable faster observability evaluation |
| [enable_gateslib_autocompile](./cmds/enable_gateslib_autocompile.txt) | enable_gateslib_autocompile    -    Enables automatic compilation of |
| [enable_generate_label_naming](./cmds/enable_generate_label_naming.txt) | L<> |
| [enable_generate_label_rtl_naming](./cmds/enable_generate_label_rtl_naming.txt) | enable_generate_label_rtl_naming -   TBD |
| [enable_hdl_encryption](./cmds/enable_hdl_encryption.txt) | enable_hdl_encryption    -    Enables encryption of VHDL/Verilog |
| [enable_hier_flattening](./cmds/enable_hier_flattening.txt) | enable_hier_flattening    -    To enable hierarchical flattening during |
| [enable_hier_signals](./cmds/enable_hier_signals.txt) | enable_hier_signals    -    Enables hierarchical signals to be |
| [enable_inactive_rtl_checks](./cmds/enable_inactive_rtl_checks.txt) | enable_inactive_rtl_checks    -    Enables semantic checking capability |
| [enable_instance_based_reporting](./cmds/enable_instance_based_reporting.txt) | enable_instance_based_reporting    -    Enables instance name based |
| [enable_ip_based_report](./cmds/enable_ip_based_report.txt) | enable_ip_based_report    -    enable_ip_based_report option |
| [enable_le_cache](./cmds/enable_le_cache.txt) | enable_le_cache    -    enables caching during logic engine evaluation |
| [enable_lint_multidim_busmerge](./cmds/enable_lint_multidim_busmerge.txt) | enable_lint_multidim_busmerge    -    enable_lint_multidim_busmerge |
| [enable_lint_resetsync02](./cmds/enable_lint_resetsync02.txt) | enable_lint_resetsync02    -    enable_lint_resetsync02 option |
| [enable_mbff_macro](./cmds/enable_mbff_macro.txt) | BOOLEAN |
| [enable_module_based_reporting](./cmds/enable_module_based_reporting.txt) | enable_module_based_reporting    -    Enables module name based |
| [enable_multidim_busmerge](./cmds/enable_multidim_busmerge.txt) | enable_multidim_busmerge    -    enable_multidim_busmerge option |
| [enable_nested_comments_lc](./cmds/enable_nested_comments_lc.txt) | enable_nested_comments_lc    -    enable_nested_comments_lc option |
| [enable_ng_hybrid_mode](./cmds/enable_ng_hybrid_mode.txt) | enable_ng_hybrid_mode    -    enable_ng_hybrid_mode option |
| [enable_non_sgdc_naming](./cmds/enable_non_sgdc_naming.txt) | enable_non_sgdc_naming    -    Extends searching and tries to search |
| [enable_ol_mdim_merge](./cmds/enable_ol_mdim_merge.txt) | enable_ol_mdim_merge    -    enable_ol_mdim_merge option |
| [enable_old_msg_check](./cmds/enable_old_msg_check.txt) | enable_old_msg_check    -    enable_old_msg_check option |
| [enable_old_save_restore](./cmds/enable_old_save_restore.txt) | enable_old_save_restore    -    Enables the Design Save/Restore |
| [enable_one_to_one_conn_abs_port](./cmds/enable_one_to_one_conn_abs_port.txt) | enable_one_to_one_conn_abs_port    -    for enabling one_to_one |
| [enable_parentid_in_waivers](./cmds/enable_parentid_in_waivers.txt) | enable_parentid_in_waivers    -    enable_parentid_in_waivers option |
| [enable_pass_exit_codes](./cmds/enable_pass_exit_codes.txt) | enable_pass_exit_codes       -       (Optional) Causes SpyGlass to |
| [enable_pgnetlist](./cmds/enable_pgnetlist.txt) | enable_pgnetlist    -    Enables power and ground pin information to be |
| [enable_power_platform_flow](./cmds/enable_power_platform_flow.txt) | L<> |
| [enable_precompile_vlog](./cmds/enable_precompile_vlog.txt) | enable_precompile_vlog    -    Enables the Precompiled Verilog library |
| [enable_rbtree](./cmds/enable_rbtree.txt) | enable_rbtree    -    enable use of RBTree to store child handles |
| [enable_rtl_schematic](./cmds/enable_rtl_schematic.txt) | enable_rtl_schematic    -    Enable RTL Schematic |
| [enable_rule_category_in_moresimple](./cmds/enable_rule_category_in_moresimple.txt) | enable_rule_category_in_moresimple    - |
| [enable_rule_mnemonic](./cmds/enable_rule_mnemonic.txt) | enable_rule_mnemonic    -    This is a switch to make rule mnemonic |
| [enable_save_restore](./cmds/enable_save_restore.txt) | enable_save_restore    -    Enables the Design Save/Restore feature. |
| [enable_save_restore_builtin](./cmds/enable_save_restore_builtin.txt) | enable_save_restore_builtin - Restores design parsing, elaboration and |
| [enable_sg_reports_summary](./cmds/enable_sg_reports_summary.txt) | enable_sg_reports_summary    -    enable_sg_reports_summary option |
| [enable_sg_style_name](./cmds/enable_sg_style_name.txt) | enable_sg_style_name    -    for enable reading of sg style name |
| [enable_sglib_debug](./cmds/enable_sglib_debug.txt) | enable_sglib_debug    -    Provides SpyGlass Library Compiler debug |
| [enable_sim_models](./cmds/enable_sim_models.txt) | enable_sim_models    - |
| [enable_spreadsheet_waivers](./cmds/enable_spreadsheet_waivers.txt) | enable_spreadsheet_waivers  - This global option enables spreadsheet |
| [enable_submode](./cmds/enable_submode.txt) | enable_submode    -    Forces rules of given sub-mode type to be |
| [enable_sv_net_ports](./cmds/enable_sv_net_ports.txt) | enable_sv_net_ports    -    treats all input/inout ports with implicit |
| [enable_swl_editing](./cmds/enable_swl_editing.txt) | enable_swl_editing   -    enable_swl_editing option |
| [enable_turbo_rules](./cmds/enable_turbo_rules.txt) | enable_turbo_rules -    enable_turbo_rules option |
| [enable_unified_naming_search](./cmds/enable_unified_naming_search.txt) | enable_unified_naming_search    -    Extends searching and tries to |
| [enable_unique_sch_in_moresimple](./cmds/enable_unique_sch_in_moresimple.txt) | enable_unique_sch_in_moresimple    -    enable_unique_sch_in_moresimple |
| [enable_unused_param_reporting_in_spq](./cmds/enable_unused_param_reporting_in_spq.txt) | enable_save_restore    -    Enables the reporting of unused parameter |
| [enable_upf_naming](./cmds/enable_upf_naming.txt) | enable_upf_naming    -    Enable UPF naming for register names |
| [enable_vfs_for_vlog](./cmds/enable_vfs_for_vlog.txt) | enable_vfs_for_vlog     -    Enables the VFS for precompiling Verilog |
| [enc_modlist_file](./cmds/enc_modlist_file.txt) | enc_modlist_file    -    Specifies the file which will have list of |
| [end_sgdc_severity_class](./cmds/end_sgdc_severity_class.txt) | Marks the end of set of constraints defined in a class with |
| [enhance_moresimple_csv](./cmds/enhance_moresimple_csv.txt) | enhance_moresimple_csv    -    option to add du and severity label |
| [enhance_pragma_comments](./cmds/enhance_pragma_comments.txt) | enhance_pragma_comments    -    enhance_pragma_comments option |
| [enhanced_dead_code_detection](./cmds/enhanced_dead_code_detection.txt) | enhanced_dead_code_detection    -    enhanced_dead_code_detection |
| [event_count_per_chunk](./cmds/event_count_per_chunk.txt) | event_count_per_chunk    -    overrides the event count per chunk in |
| [exclude_tech_lib_for_du](./cmds/exclude_tech_lib_for_du.txt) | exclude_tech_lib_for_du    -    Enables higher preference of tech |
| [exhaustive_pragma2Waiver](./cmds/exhaustive_pragma2Waiver.txt) | exhaustive_pragma2Waiver    -    exhaustive_pragma2Waiver option |
| [exit](./cmds/exit.txt) | Quits sg_shell and returns to the unix shell prompt |
| [expand_interface_connections](./cmds/expand_interface_connections.txt) | expand_interface_connections    -       Able to covert interface |
| [expect_frequency](./cmds/expect_frequency.txt) | specifies expect_frequency constraint |
| [extractDomainInfo](./cmds/extractDomainInfo.txt) | extractDomainInfo    -    To enable/disable extraction of domain info |
| [false_path](./cmds/false_path.txt) | specifies false_path constraint |
| [faster_obs_eval_min_net_fanout_count](./cmds/faster_obs_eval_min_net_fanout_count.txt) | faster_obs_eval_min_net_fanout_count    -    Sets minimum net fanout |
| [fifo](./cmds/fifo.txt) | specifies fifo constraint |
| [filter_block_violation](./cmds/filter_block_violation.txt) | filter_block_violation    -    In SoC flow specify this option to |
| [filter_collection](./cmds/filter_collection.txt) | Used to filter a given base_collection with some specific criteria. |
| [filter_messages](./cmds/filter_messages.txt) | returns a collection of message objects that are filtered on the |
| [force_compile](./cmds/force_compile.txt) | force_compile    -    Forces compilation of libhdlfiles. |
| [force_fml_mode](./cmds/force_fml_mode.txt) | force_fml_mode    -    forces the current run to proceed as if FML |
| [force_gateslib_autocompile](./cmds/force_gateslib_autocompile.txt) | force_gateslib_autocompile    -    Forces autocompilation of Synopsys |
| [force_no_scan](./cmds/force_no_scan.txt) | specifies force_no_scan constraint |
| [force_scan](./cmds/force_scan.txt) | specifies force_scan constraint |
| [force_ta](./cmds/force_ta.txt) | specifies force_ta constraint |
| [foreach_in_collection](./cmds/foreach_in_collection.txt) | Used to iterate over the objects of a collection. |
| [gating_cell](./cmds/gating_cell.txt) | specifies gating_cell constraint |
| [gating_cell_enable](./cmds/gating_cell_enable.txt) | specifies gating_cell_enable constraint |
| [gen_blk_sgdc](./cmds/gen_blk_sgdc.txt) | gen_blk_sgdc    -    To enable generation of abstract model during |
| [gen_block_expand_lib_sources](./cmds/gen_block_expand_lib_sources.txt) | gen_block_expand_lib_sources       -       (Optional) Enables dumping |
| [gen_block_options](./cmds/gen_block_options.txt) | gen_block_options -    Specifies list of blocks/design units for which |
| [gen_hiersgdc](./cmds/gen_hiersgdc.txt) | gen_hiersgdc -  Enables hierarchical migration of sgdc commands from |
| [gen_nglint_tcl](./cmds/gen_nglint_tcl.txt) | gen_nglint_tcl    -    gen_nglint_tcl option |
| [gen_top_level_blocks](./cmds/gen_top_level_blocks.txt) | gen_top_level_blocks    -    gen_top_level_blocks option |
| [gen_vcs_enc_files](./cmds/gen_vcs_enc_files.txt) | gen_vcs_enc_files    -    Specifies the file which will have list of |
| [generate_consolidated_waiver_file](./cmds/generate_consolidated_waiver_file.txt) | generate_consolidated_waiver_file  - This global option enables writing |
| [generate_constraints](./cmds/generate_constraints.txt) | Identify design constraints required for analysis |
| [generate_hang_traces](./cmds/generate_hang_traces.txt) | generate_hang_traces - Enable a seperate thread running parallel to |
| [generate_port_param](./cmds/generate_port_param.txt) | generate_port_param    -    for generating set_option portparam |
| [generate_reports_in_parallel](./cmds/generate_reports_in_parallel.txt) | turbo    -    generate_reports_in_parallel option |
| [generate_rules_report](./cmds/generate_rules_report.txt) | generate_rules_report   -   enables creation of |
| [generate_run_stat](./cmds/generate_run_stat.txt) | generate_run_stat   -   enables creation of spyglass_run_stat.log |
| [generate_violations_report](./cmds/generate_violations_report.txt) | generate_run_stat   -   enables creation of |
| [gensys_compatible_dump](./cmds/gensys_compatible_dump.txt) | gensys_compatible_dump    -    Specifies the precompile dump required |
| [get_adc](./cmds/get_adc.txt) | Used to get list of adc command(s) on the basis of filtering |
| [get_attribute](./cmds/get_attribute.txt) | Used to retrieve the value of an attribute on an object. |
| [get_cdc_glitch_diff](./cmds/get_cdc_glitch_diff.txt) | returns a collection of glitch related crossings after applying |
| [get_cells](./cmds/get_cells.txt) | creates a list of cells in the current design that match certain |
| [get_cells_hier](./cmds/get_cells_hier.txt) | creates a list of cells in the current hierarchical flattened |
| [get_clocks](./cmds/get_clocks.txt) | creates a list of user defined clocks in current design |
| [get_constraints](./cmds/get_constraints.txt) | reports user specified constraints |
| [get_domains](./cmds/get_domains.txt) | creates a list of domains of user defined clocks in current design |
| [get_fanin_pins](./cmds/get_fanin_pins.txt) | creates a list of fanin pins in the design that match certain |
| [get_fanin_ports](./cmds/get_fanin_ports.txt) | creates a list of fanin ports in the design that match certain |
| [get_fanout_pins](./cmds/get_fanout_pins.txt) | creates a list of fanout pins in the design that match certain |
| [get_fanout_ports](./cmds/get_fanout_ports.txt) | creates a list of fanout ports in the design that match certain |
| [get_file](./cmds/get_file.txt) | Used for showing various types of files added |
| [get_goal_option](./cmds/get_goal_option.txt) | Used to get value(s) in goal scope for the specified option |
| [get_lib_cells](./cmds/get_lib_cells.txt) | Used to get list of library cells currently loaded in sg_shell |
| [get_lib_pins](./cmds/get_lib_pins.txt) | Used to get list of library pins currently loaded in sg_shell |
| [get_lib_timing_arcs](./cmds/get_lib_timing_arcs.txt) | Used to get list of library timing arcs from the libraries |
| [get_libs](./cmds/get_libs.txt) | Used to get list of libraries currently loaded in sg_shell |
| [get_master](./cmds/get_master.txt) | returns the master module of the instance specified |
| [get_message_arg](./cmds/get_message_arg.txt) | creates a list of message arguments for a message object(s) |
| [get_message_labels](./cmds/get_message_labels.txt) | returns string list of logical labels for message arguments of a |
| [get_messages](./cmds/get_messages.txt) | returns a collection of message objects that have been reported for |
| [get_nets](./cmds/get_nets.txt) | creates a list of nets in the current design that match certain |
| [get_nets_hier](./cmds/get_nets_hier.txt) | creates a list of nets in the current design that match certain |
| [get_option](./cmds/get_option.txt) | Used to get value(s) set in project for the specified option |
| [get_parameter](./cmds/get_parameter.txt) | Used for getting rule parameter value |
| [get_parent](./cmds/get_parent.txt) | returns the parent node of the object specified |
| [get_paths](./cmds/get_paths.txt) | returns the complete paths between the specified start and end |
| [get_pins](./cmds/get_pins.txt) | creates a list of pins in the current design that match certain |
| [get_pins_hier](./cmds/get_pins_hier.txt) | creates a list of pins in the current hierarchical flattened design |
| [get_ports](./cmds/get_ports.txt) | creates a list of ports in the current design that match certain |
| [get_pref](./cmds/get_pref.txt) | Used to get the value of specified preference variable(s) |
| [get_registers](./cmds/get_registers.txt) | Used to get list of cells driven by specified object type |
| [get_resets](./cmds/get_resets.txt) | creates a list of user defined resets in current design |
| [get_rule_message_ids](./cmds/get_rule_message_ids.txt) | returns string list of ruleID::messageID for a rule or rule |
| [get_rules](./cmds/get_rules.txt) | returns a collection of rule objects that were loaded for the goal |
| [get_run_option](./cmds/get_run_option.txt) | Used to get value(s) for the current run |
| [get_value](./cmds/get_value.txt) | Used to get simulation value of specified design object |
| [get_waiver](./cmds/get_waiver.txt) | Used to get list of waiver command(s) on the basis of filtering |
| [goal_enforce_prerequisite](./cmds/goal_enforce_prerequisite.txt) | goal_enforce_prerequisite  -   Enforces pre-requisite goal run before |
| [goal_show_hidden](./cmds/goal_show_hidden.txt) | goal_show_hidden  -   Enables visibility of hidden goals of |
| [gui_start](./cmds/gui_start.txt) | Used to start SpyGlass in GUI mode |
| [handle_comment_field](./cmds/handle_comment_field.txt) | handle_comment_field    -    check for existence check of "-comment" |
| [handle_incorrect_struct_names](./cmds/handle_incorrect_struct_names.txt) | handle_incorrect_struct_names -    for giving existence check error for |
| [handle_part_select_struct](./cmds/handle_part_select_struct.txt) | handle_part_select_struct    -    for allowing part-select names for |
| [handle_wildcard_import](./cmds/handle_wildcard_import.txt) | handle_wildcard_import -  to enable wildcard support in sgdc -import |
| [handlememory](./cmds/handlememory.txt) | handlememory    -    Specified to process memories in an optimized |
| [hdlin_synthesis_off_skip_text](./cmds/hdlin_synthesis_off_skip_text.txt) | hdlin_synthesis_off_skip_text    -    Interpret VHDL design code |
| [hdlin_translate_off_skip_text](./cmds/hdlin_translate_off_skip_text.txt) | hdlin_translate_off_skip_text    -    Interpret VHDL design code |
| [hdllibdu](./cmds/hdllibdu.txt) | hdllibdu    -    Enables RTL and lexical rule-checking on pre-compiled |
| [help](./cmds/help.txt) | Displays help for a particular command/item |
| [higher_capacity](./cmds/higher_capacity.txt) | higher_capacity    -    Disables rules designed for SpyGlass version |
| [honor_spq_parameter_with_turbo](./cmds/honor_spq_parameter_with_turbo.txt) | honor_spq_parameter_with_turbo    -    To enable reading of parameters |
| [host_config_file](./cmds/host_config_file.txt) | STRING |
| [host_config_file_cmd_line](./cmds/host_config_file_cmd_line.txt) | STRING |
| [hw_variant_name](./cmds/hw_variant_name.txt) | hw_variant_name     -    This option is used to provide high level |
| [ignore_abstract_stub](./cmds/ignore_abstract_stub.txt) | ignore_abstract_stub    -    to give priority to abstract module |
| [ignore_bbox_inout_term_as_driver](./cmds/ignore_bbox_inout_term_as_driver.txt) | BOOL |
| [ignore_block_waiver_pragma](./cmds/ignore_block_waiver_pragma.txt) | ignore_block_waiver_pragma    -    ignore_block_waiver_pragma option |
| [ignore_builtin_rules](./cmds/ignore_builtin_rules.txt) | ignore_builtin_rules    -    disable spyglass built-in rules. |
| [ignore_builtin_spqdir](./cmds/ignore_builtin_spqdir.txt) | ignore_builtin_spqdir    -    Specify ignore_builtin_spqdir directory. |
| [ignore_constraint_type](./cmds/ignore_constraint_type.txt) | ignore_constraint_type    -    specify constraints which needs to be |
| [ignore_dep_du_waiver](./cmds/ignore_dep_du_waiver.txt) | ignore_dep_du_waiver    -    for decompiling sgdc in DesignWaiver.sgdc |
| [ignore_fatal_sgdcwaive35](./cmds/ignore_fatal_sgdcwaive35.txt) | ignore_fatal_sgdcwaive35    -    ignore_fatal_sgdcwaive35 option |
| [ignore_line_waiver_pragma](./cmds/ignore_line_waiver_pragma.txt) | ignore_line_waiver_pragma    -    ignore_line_waiver_pragma option |
| [ignore_out_of_bound](./cmds/ignore_out_of_bound.txt) | ignore_out_of_bound    -    Ignore out of bound array access during |
| [ignore_sch_signature](./cmds/ignore_sch_signature.txt) | ignore_sch_signature    -    schematic signature will not be considered |
| [ignore_spq_parameter_with_turbo](./cmds/ignore_spq_parameter_with_turbo.txt) | ignore_spq_parameter_with_turbo    -    To disable reading of |
| [ignore_spreadsheet_in_waivers](./cmds/ignore_spreadsheet_in_waivers.txt) | ignore_spreadsheet_in_waivers    -    ignore_spreadsheet_in_waivers |
| [ignore_supply_pin](./cmds/ignore_supply_pin.txt) | specifies ignore_supply_pin constraint |
| [ignore_undefined_rules](./cmds/ignore_undefined_rules.txt) | ignore_undefined_rules    -    Continue after issuing a warning message |
| [ignore_vhdl_null_range](./cmds/ignore_vhdl_null_range.txt) | ignore_vhdl_null_range    -    Ignores VHDL Null range statement and |
| [ignoredu](./cmds/ignoredu.txt) | ignoredu    -    Ignores specified VHDL design unit or Verilog Module |
| [ignorefile](./cmds/ignorefile.txt) | ignorefile    -    Ignores specified design file at design read stage. |
| [ignorelibs](./cmds/ignorelibs.txt) | ignorelibs    -    Skips the rule-checking for modules in the library |
| [ignorerules](./cmds/ignorerules.txt) | ignorerules    -    Specifies the rule names or rule group names to be |
| [ignorewaivers](./cmds/ignorewaivers.txt) | ignorewaivers    -    Causes SpyGlass to ignore waivers supplied as |
| [import_project](./cmds/import_project.txt) | Used to import existing project settings into current project |
| [incdir](./cmds/incdir.txt) | incdir    -    Searches the specified path for include files. |
| [include_block_interface](./cmds/include_block_interface.txt) | include_block_interface : This option dumps block interface information |
| [index_collection](./cmds/index_collection.txt) | Used to extract a single object from a collection based on its |
| [inferblackbox](./cmds/inferblackbox.txt) | inferblackbox    -    Infer blackbox module interface based on the |
| [inferblackbox_iterations](./cmds/inferblackbox_iterations.txt) | inferblackbox_iterations    -    Infer direction of blackbox ports |
| [inferblackbox_rtl](./cmds/inferblackbox_rtl.txt) | inferblackbox_rtl    -   This option has been deprecated starting |
| [init_ff_with_fixed_possible_value](./cmds/init_ff_with_fixed_possible_value.txt) | BOOL |
| [input_drive_strength](./cmds/input_drive_strength.txt) | specifies input_drive_strength constraint |
| [instance_trace](./cmds/instance_trace.txt) | specifies instance_trace constraint |
| [ip_block](./cmds/ip_block.txt) | specifies ip_block constraint |
| [isolation_wrapper](./cmds/isolation_wrapper.txt) | specifies isolation_wrapper constraint |
| [kdb_opt_for_verdi](./cmds/kdb_opt_for_verdi.txt) | kdb_opt_for_verdi -     Specify kdb gen options n Verdi flow |
| [keeper](./cmds/keeper.txt) | specifies keeper constraint |
| [lang_check_report_input_path](./cmds/lang_check_report_input_path.txt) | L<> |
| [language_mode](./cmds/language_mode.txt) | language_mode    -    Specifies language specification to use. |
| [latch_infer_nonconst_enable](./cmds/latch_infer_nonconst_enable.txt) | latch_infer_nonconst_enable    -   Ties clock to enable pin and VCC to |
| [lc_dump_interface_only](./cmds/lc_dump_interface_only.txt) | lc_dump_interface_only    -    lc_dump_interface_only option |
| [le_cache_using_array](./cmds/le_cache_using_array.txt) | le_cache_using_array    -    uses array instead of |
| [lib](./cmds/lib.txt) | lib    -    Defines the logical to physical mapping for referenced |
| [libext](./cmds/libext.txt) | libext    -    Specifies library file extensions. |
| [libhdl_extmap](./cmds/libhdl_extmap.txt) | libhdl_extmap    -    To provide mapping from ext to lang. |
| [libhdlf](./cmds/libhdlf.txt) | libhdlf    -    Specifies mapping between specified logical library and |
| [libhdlfiles](./cmds/libhdlfiles.txt) | libhdlfiles    -    Specify mapping between specified logical library |
| [libmap](./cmds/libmap.txt) | libmap    -    Defines the logical to intermediate library mapping for |
| [link_design](./cmds/link_design.txt) | Used for reading the design to check design read errors |
| [link_dump_report_dir_content](./cmds/link_dump_report_dir_content.txt) | link_dump_report_dir_content    -    link_dump_report_dir_content |
| [lint_enable_coverage_flow](./cmds/lint_enable_coverage_flow.txt) | BOOLEAN |
| [lint_enable_early_shift](./cmds/lint_enable_early_shift.txt) | BOOLEAN |
| [lint_functional_mode](./cmds/lint_functional_mode.txt) | BOOLEAN |
| [lint_lang_randomization](./cmds/lint_lang_randomization.txt) | gen_nglint_tcl    -    lint_lang_randomization option |
| [list_attributes](./cmds/list_attributes.txt) | Used to display a list of currently defined attributes. |
| [list_rule_message_keywords](./cmds/list_rule_message_keywords.txt) | Lists all the explicit keywords associated with the rule. |
| [list_static_messages](./cmds/list_static_messages.txt) | Lists or reports the static message(s) associated with the rule. |
| [logically_exclusive_clocks_as_async](./cmds/logically_exclusive_clocks_as_async.txt) | logically_exclusive_clocks_as_async    -    This parameter is used to |
| [lsf_cmd_config](./cmds/lsf_cmd_config.txt) | lsf_cmd_config    -    to specify the configuration of lsf command |
| [lvpr](./cmds/lvpr.txt) | lvpr    -    Specifies the maximum number of messages to report. |
| [macro_synthesis_off](./cmds/macro_synthesis_off.txt) | macro_synthesis_off    -    To turn off the macro 'SYNTHESIS' during |
| [mapPrefixList](./cmds/mapPrefixList.txt) | mapPrefixList    -   This parameter is used enlist the prefixes to be |
| [mapSuffixList](./cmds/mapSuffixList.txt) | mapSuffixList    -   This parameter is used enlist the suffixes to be |
| [mapVirtualClkByName](./cmds/mapVirtualClkByName.txt) | mapVirtualClkByName    -    This parameter is used to determine the |
| [map_mbist](./cmds/map_mbist.txt) | specifies map_mbist constraint |
| [mapped_pin_map](./cmds/mapped_pin_map.txt) | specifies mapped_pin_map constraint |
| [memory](./cmds/memory.txt) | The memory constraint is used to specify information about memory |
| [memory_port](./cmds/memory_port.txt) | specifies memory_port constraint |
| [memory_read_pin](./cmds/memory_read_pin.txt) | specifies memory_read_pin constraint |
| [memory_tristate](./cmds/memory_tristate.txt) | specifies memory_tristate constraint |
| [memory_type](./cmds/memory_type.txt) | specifies memory_type constraint |
| [memory_write_disable](./cmds/memory_write_disable.txt) | specifies memory_write_disable constraint |
| [memory_write_pin](./cmds/memory_write_pin.txt) | specifies memory_write_pin constraint |
| [meta_design_hier](./cmds/meta_design_hier.txt) | specifies meta_design_hier constraint |
| [migrate_non_flat_ports](./cmds/migrate_non_flat_ports.txt) | migrate_non_flat_ports    -    migrate_non_flat_ports option |
| [mode_condition](./cmds/mode_condition.txt) | specifies mode_condition constraint |
| [module_bypass](./cmds/module_bypass.txt) | specifies module_bypass constraint |
| [module_name_inst_file](./cmds/module_name_inst_file.txt) | STRING |
| [module_name_mapping_file](./cmds/module_name_mapping_file.txt) | module_name_mapping_file    -    Specifies the file used to give |
| [module_pin](./cmds/module_pin.txt) | specifies module_pin constraint |
| [mthresh](./cmds/mthresh.txt) | mthresh    -    Specifies the bit-count threshold for the compilation |
| [multi_var_unique_if_missing_else](./cmds/multi_var_unique_if_missing_else.txt) | multi_var_unique_if_missing_else    -    for triggering warning in case |
| [multivt_lib](./cmds/multivt_lib.txt) | specifies multivt_lib constraint |
| [name_map_file_path](./cmds/name_map_file_path.txt) |  |
| [net_osc_count_limit](./cmds/net_osc_count_limit.txt) | net_osc_count_limit    -    To override the oscillation count limit for |
| [netlist](./cmds/netlist.txt) | netlist -    Tells SpyGlass that given design is netlist design to |
| [network_allowed_cells](./cmds/network_allowed_cells.txt) | specifies network_allowed_cells constraint |
| [new_project](./cmds/new_project.txt) | Starts a new project |
| [new_unsynth_sv_msg](./cmds/new_unsynth_sv_msg.txt) | new_unsynth_sv_msg    -    for reporting new message for unsynth |
| [ngcdc_sg_param_abs_flow](./cmds/ngcdc_sg_param_abs_flow.txt) | ngcdc_sg_param_abs_flow   -    This option is used when spyglass is |
| [no_atspeed](./cmds/no_atspeed.txt) | specifies no_atspeed constraint |
| [no_fault](./cmds/no_fault.txt) | specifies no_fault constraint |
| [no_report_during_precompile](./cmds/no_report_during_precompile.txt) | no_report_during_precompile    -    no_report_during_precompile option |
| [nobb](./cmds/nobb.txt) | nobb    -    Forces SpyGlass to exit without processing if any blackbox |
| [noclockcell_start](./cmds/noclockcell_start.txt) | specifies noclockcell_start constraint |
| [noclockcell_stop_instance](./cmds/noclockcell_stop_instance.txt) | specifies noclockcell_stop_instance constraint |
| [noclockcell_stop_module](./cmds/noclockcell_stop_module.txt) | specifies noclockcell_stop_module constraint |
| [noclockcell_stop_signal](./cmds/noclockcell_stop_signal.txt) | specifies noclockcell_stop_signal constraint |
| [nodefparam](./cmds/nodefparam.txt) | nodefparam    -    Ignores explicit parameter re-definition given by |
| [noelab](./cmds/noelab.txt) | noelab    -    Exit after design analysis and without elaborating the |
| [noispy](./cmds/noispy.txt) | noispy    -    Suppresses the generation of module schematic data. |
| [nomsg](./cmds/nomsg.txt) | nomsg    -    Suppresses message generation |
| [non_default_abstract](./cmds/non_default_abstract.txt) | non_default_abstract    -    generate and consume abstract model in |
| [non_lrm_options](./cmds/non_lrm_options.txt) | BOOLEAN |
| [non_pd_inputcells](./cmds/non_pd_inputcells.txt) | specifies non_pd_inputcells constraint |
| [nopreserve](./cmds/nopreserve.txt) | nopreserve    -   Forces SpyGlass to remove hanging/unconnected |
| [noreport](./cmds/noreport.txt) | noreport    -    Suppresses report generation. |
| [norules](./cmds/norules.txt) | norules     -    Suppresses rule checking. |
| [nosavepolicy](./cmds/nosavepolicy.txt) | nosavepolicy/nosavepolicies    -    Specifies the policy/policies that |
| [nosch](./cmds/nosch.txt) | nosch    -    Suppresses the generation of schematic data by rules. |
| [num_flops](./cmds/num_flops.txt) | specifies num_flops constraint |
| [num_objects_sca_audit](./cmds/num_objects_sca_audit.txt) | num_objects_sca_audit    -    Specifies the number of unique objects |
| [num_viol_sca_audit](./cmds/num_viol_sca_audit.txt) | num_viol_sca_audit    -    Specifies the number of violations allowed |
| [oem_mode](./cmds/oem_mode.txt) | oem_mode    -    When specified on sg_shell command line, sg_shell |
| [old_interface_naming](./cmds/old_interface_naming.txt) | old_interface_naming    -    To enable old naming style for interface |
| [old_vdbfile](./cmds/old_vdbfile.txt) | old_vdbfile    -    Specifies path of previous Violation Database file |
| [open_project](./cmds/open_project.txt) | Opens an existing project |
| [operating_mode](./cmds/operating_mode.txt) | operating_mode    -    Enables setting value of special variable |
| [operating_mode_set](./cmds/operating_mode_set.txt) | specifies operating_mode_set constraint |
| [optimize_sgdc_existence](./cmds/optimize_sgdc_existence.txt) | optimize_sgdc_existence    -    for using map instead of list in |
| [output_not_used](./cmds/output_not_used.txt) | specifies output_not_used constraint |
| [overload](./cmds/overload.txt) | overload     -     Runs the specified named overloads for all specified |
| [overload_rule_category](./cmds/overload_rule_category.txt) | overload_rule_category   -   overload current rule category to custom |
| [overloadpolicies](./cmds/overloadpolicies.txt) | overloadpolicies    -     Runs the specified policies with the |
| [overloadpolicy](./cmds/overloadpolicy.txt) | overloadpolicy    -     Runs the specified policies with the overloaded |
| [overloadrules](./cmds/overloadrules.txt) | overloadrules    -    Overloads the severity or weight of a rule |
| [parallel_run_options](./cmds/parallel_run_options.txt) | parallel_run_options    -    Specifies mode in which parallel run |
| [parallel_run_type](./cmds/parallel_run_type.txt) | STRING |
| [param](./cmds/param.txt) | param    -    Sets the new user-specified values of the VHDL generics |
| [param_curr_design](./cmds/param_curr_design.txt) | L<> |
| [param_mismatch](./cmds/param_mismatch.txt) | param_mismatch    -    for checking parameters mismatch between module |
| [pe_target_db_for_dc](./cmds/pe_target_db_for_dc.txt) | pe_target_db_for_dc    -    Specifies list of DB to be used for |
| [perflog](./cmds/perflog.txt) | perflog    -    Specifies to generate the SpyGlass performance log. |
| [perflog_flat_engine](./cmds/perflog_flat_engine.txt) | perflog_flat_engine    -    generates perflog information for flat |
| [perflog_le_insteval](./cmds/perflog_le_insteval.txt) | perflog_le_insteval    -    generates perflog information for instance |
| [pg_cell](./cmds/pg_cell.txt) | specifies pg_cell constraint |
| [pg_pins_naming](./cmds/pg_pins_naming.txt) | specifies pg_pins_naming constraint |
| [physical](./cmds/physical.txt) | physical    -    Enables physical library compilation of Synopsys |
| [physical_lib_config_file](./cmds/physical_lib_config_file.txt) | physical_lib_config_file    -    Specifies path of configuration file |
| [physical_target](./cmds/physical_target.txt) | physical_target    -    Specifies list of library targets for library |
| [pll](./cmds/pll.txt) | specifies pll constraint |
| [port_time_delay](./cmds/port_time_delay.txt) | specifies port_time_delay constraint |
| [power_data](./cmds/power_data.txt) | specifies power_data constraint |
| [power_down](./cmds/power_down.txt) | specifies power_down constraint |
| [power_management_test_control_cell](./cmds/power_management_test_control_cell.txt) | specifies power_management_test_control_cell constraint |
| [power_management_unit](./cmds/power_management_unit.txt) | specifies power_management_unit constraint |
| [power_rail_mapping](./cmds/power_rail_mapping.txt) | specifies power_rail_mapping constraint |
| [power_reference_path](./cmds/power_reference_path.txt) | L<> |
| [pragma](./cmds/pragma.txt) | pragma    -    Specifies a prefix-string for synthesis directives. |
| [precompile_design](./cmds/precompile_design.txt) | Simplified usemodel to compile designs into a library |
| [prefer_tech_lib](./cmds/prefer_tech_lib.txt) | prefer_tech_lib    -    Enables higher preference of tech library |
| [prefer_tech_lib_for_du](./cmds/prefer_tech_lib_for_du.txt) | prefer_tech_lib_for_du    -    Enables higher preference of tech |
| [preprocess_macrotext_directives](./cmds/preprocess_macrotext_directives.txt) | BOOLEAN |
| [preserve_mux](./cmds/preserve_mux.txt) | preserve_mux    -    Enables SpyGlass to pick mux cells from the |
| [print_sortorder_only](./cmds/print_sortorder_only.txt) | print_sortorder_only    -    Prints the list of sorted VHDL files and |
| [prohibit_waiver](./cmds/prohibit_waiver.txt) | prohibit_waiver    -  It accepts a list of rules. It prohibit waiver |
| [propagate_clocks](./cmds/propagate_clocks.txt) | propagates user defined clocks |
| [propagate_resets](./cmds/propagate_resets.txt) | propagates user defined resets |
| [pulldown](./cmds/pulldown.txt) | specifies pulldown constraint |
| [pullup](./cmds/pullup.txt) | specifies pullup constraint |
| [qualifier](./cmds/qualifier.txt) | specifies qualifier constraint |
| [quasi_static](./cmds/quasi_static.txt) | specifies quasi_static constraint |
| [query_objects](./cmds/query_objects.txt) | Used to display objects in the argument collection |
| [quickstart](./cmds/quickstart.txt) | TCL Quick start guide |
| [ram_instance](./cmds/ram_instance.txt) | specifies ram_instance constraint |
| [ram_switch](./cmds/ram_switch.txt) | specifies ram_switch constraint |
| [rdc_import_use_bbox](./cmds/rdc_import_use_bbox.txt) | rdc_import_use_bbox    -    Specify modules which needs to be stopped |
| [read_activity_data](./cmds/read_activity_data.txt) | Used for providing activity data files i.e fsdb, vcd or saif files |
| [read_design](./cmds/read_design.txt) | Simplified usemodel to read design files for analysis |
| [read_file](./cmds/read_file.txt) | Used for providing various types of files for analysis |
| [read_power_data](./cmds/read_power_data.txt) | Used for providing UPF files |
| [read_protected_envelope](./cmds/read_protected_envelope.txt) | read_protected_envelope - Triggers the flow for reading decryption |
| [read_rule_mapping](./cmds/read_rule_mapping.txt) | read_rule_mapping    -    Specifies list of rule mapping files. |
| [read_sdc_data](./cmds/read_sdc_data.txt) | Used for providing SDC files |
| [relax_hdl_parsing](./cmds/relax_hdl_parsing.txt) | relax_hdl_parsing    -    Performs relaxed VHDL semantic checking. |
| [relax_sv_port_conn](./cmds/relax_sv_port_conn.txt) | relax_sv_port_conn    -   for relaxing type checking in spyglass. |
| [remove_adc](./cmds/remove_adc.txt) | Used for removing constraint command |
| [remove_file](./cmds/remove_file.txt) | Used for removing various types of files |
| [remove_from_collection](./cmds/remove_from_collection.txt) | Remove object(s) from a base collection and form a new collection |
| [remove_goal_option](./cmds/remove_goal_option.txt) | Used to remove or unset specified option in goal scope. |
| [remove_option](./cmds/remove_option.txt) | Used to remove or unset specified option at project scope |
| [remove_user_attribute](./cmds/remove_user_attribute.txt) | Used to remove attributes set with set_user_attribute command. |
| [remove_waiver](./cmds/remove_waiver.txt) | Used for removing waive command(s) |
| [remove_work](./cmds/remove_work.txt) | remove_work    -    Deletes the contents of the WORK directory |
| [repeater_buffer](./cmds/repeater_buffer.txt) | A design may contain some very long nets that may or may not have a |
| [report](./cmds/report.txt) | report    -    Specifies the report format type to be generated. |
| [report_adc](./cmds/report_adc.txt) | reports user specified adc command(s) |
| [report_adjustment_waiver](./cmds/report_adjustment_waiver.txt) | report_adjustment_waiver    -   Create detail report for violations |
| [report_all_synth_errors](./cmds/report_all_synth_errors.txt) | report_all_synth_errors    -    Report all synthesis errors in single |
| [report_cdc_glitch_diff](./cmds/report_cdc_glitch_diff.txt) | reports clock domain crossings with glitches |
| [report_cell](./cmds/report_cell.txt) | Used to displays information and statistics about cells in the |
| [report_clocks](./cmds/report_clocks.txt) | reports properties of user specified clocks in current design |
| [report_command_mismatch](./cmds/report_command_mismatch.txt) | report_command_mismatch    -    Enables reporting of mismatched |
| [report_design_status](./cmds/report_design_status.txt) | tells design status whether design has been compiled or flattened |
| [report_domains](./cmds/report_domains.txt) | reports list of clocks of specified domains |
| [report_ilm_violations](./cmds/report_ilm_violations.txt) | report_ilm_violations    -    violations on abstracted block and |
| [report_implicit_vc_synth_param_real](./cmds/report_implicit_vc_synth_param_real.txt) | report_implicit_vc_synth_param_real    -    enables violations of rule |
| [report_incr_messages](./cmds/report_incr_messages.txt) | report_incr_messages    -    Enables reporting of incremental messages. |
| [report_ip_waiver](./cmds/report_ip_waiver.txt) | report_ip_waiver    -   Create detail report for waived ip violations |
| [report_max_inst](./cmds/report_max_inst.txt) | report_max_inst    -    Specifies the maximum number of instances of |
| [report_max_size](./cmds/report_max_size.txt) | report_max_size    -    Specifies the maximum number of messages for |
| [report_messages](./cmds/report_messages.txt) | Lists or reports messages of the messages contained in message |
| [report_option](./cmds/report_option.txt) | report options in tabular format |
| [report_parameter](./cmds/report_parameter.txt) | report parameters in tabular format |
| [report_paths](./cmds/report_paths.txt) | reports elements in a defined path in current design |
| [report_per_policy](./cmds/report_per_policy.txt) | report_per_policy    -    Create standard SpyGlass reports policy wise |
| [report_resets](./cmds/report_resets.txt) | reports properties of user specified resets in current design |
| [report_same_similar_lint_rules](./cmds/report_same_similar_lint_rules.txt) | report_same_similar_lint_rules    -    report_same_similar_lint_rules |
| [report_severity_only](./cmds/report_severity_only.txt) | report_severity_only    -    for executing only specified severity |
| [report_style](./cmds/report_style.txt) | report_style    -    Enables customization of report format. |
| [report_waiver](./cmds/report_waiver.txt) | reports user specified waiver command(s) |
| [reportfile](./cmds/reportfile.txt) | reportfile    -     Sets the name and location of the SpyGlass report |
| [require_path](./cmds/require_path.txt) | specifies require_path constraint |
| [require_pulse](./cmds/require_pulse.txt) | specifies require_pulse constraint |
| [require_structure](./cmds/require_structure.txt) | specifies require_structure constraint |
| [require_value](./cmds/require_value.txt) | specifies require_value constraint |
| [reset](./cmds/reset.txt) | specifies reset constraint |
| [reset_pin](./cmds/reset_pin.txt) | specifies reset_pin constraint |
| [reset_synchronizer](./cmds/reset_synchronizer.txt) | specifies reset_synchronizerc constraint |
| [resetall](./cmds/resetall.txt) | resetall    -    Resets the Verilog compiler directive default_nettype |
| [restore_goal](./cmds/restore_goal.txt) | Used to restore design query data for the currently selected goal. |
| [restore_sch_data](./cmds/restore_sch_data.txt) | restore_sch_data    -    restore_sch_data option |
| [retain_moresimple_in_turbo](./cmds/retain_moresimple_in_turbo.txt) | retain_moresimple_in_turbo    -    retain_moresimple_in_turbo option |
| [retain_old_sgdc](./cmds/retain_old_sgdc.txt) | retain_old_sgdc    -    This parameter is used to remove sgdc files |
| [rme_config](./cmds/rme_config.txt) | specifies rme_config constraint |
| [rtl_result_dir](./cmds/rtl_result_dir.txt) | rtl_result_dir    -    The option will take the RTL run result path |
| [rules](./cmds/rules.txt) | rules    -    List of rules or rule group names for which rule checking |
| [run_cdc](./cmds/run_cdc.txt) | run_cdc Simplified usemodel to perform cdc checks |
| [run_constraints](./cmds/run_constraints.txt) | Simplified usemodel to check the correctness, consistency and |
| [run_dft](./cmds/run_dft.txt) | Simplified usemodel to perform DFT analysis |
| [run_goal](./cmds/run_goal.txt) | Used to run selected goal |
| [run_lint](./cmds/run_lint.txt) | run_lint Simplified usemodel to perform lint checks |
| [run_pre_synth_rules_only](./cmds/run_pre_synth_rules_only.txt) | run_pre_synth_rules_only    -    run_pre_synth_rules_only option |
| [run_txv](./cmds/run_txv.txt) | Simplified usemodel to perform false path and multi-cycle path |
| [save_adc](./cmds/save_adc.txt) | Saves the active constraints |
| [save_goal](./cmds/save_goal.txt) | Used to save design query data for the currently selected goal. |
| [save_project](./cmds/save_project.txt) | Saves the active project |
| [save_single_line_swl_waivers](./cmds/save_single_line_swl_waivers.txt) | save_single_line_swl_waivers    -    save_single_line_swl_waivers |
| [save_waiver](./cmds/save_waiver.txt) | Saves the active waivers |
| [savepolicies](./cmds/savepolicies.txt) | savepolicies    -   Specifies the policy/policies that run during |
| [savepolicy](./cmds/savepolicy.txt) | savepolicy    -   Specifies the policy/policies that run during design |
| [scan_cell](./cmds/scan_cell.txt) | specifies scan_cell constraint |
| [scan_chain](./cmds/scan_chain.txt) | specifies scan_chain constraint |
| [scan_enable_source](./cmds/scan_enable_source.txt) | specifies scan_enable_source constraint |
| [scan_in](./cmds/scan_in.txt) | specifies scan_in constraint |
| [scan_out](./cmds/scan_out.txt) | specifies scan_out constraint |
| [scan_ratio](./cmds/scan_ratio.txt) | specifies scan_ratio constraint |
| [scan_type](./cmds/scan_type.txt) | specifies scan_type constraint |
| [scan_wrap](./cmds/scan_wrap.txt) | specifies scan_wrap constraint |
| [scanenable](./cmds/scanenable.txt) | specifies scanenable constraint |
| [sdc2sgdc](./cmds/sdc2sgdc.txt) | sdc2sgdc    -    Enables SDC-to-SGDC feature |
| [sdc2sgdc_mode](./cmds/sdc2sgdc_mode.txt) | sdc2sgdc_mode    -    Specifies the mode of the SDC file to be |
| [sdc2sgdcfile](./cmds/sdc2sgdcfile.txt) | sdc2sgdcfile    -    Specifies the file to save the output of |
| [sdc_abstracted_clocks](./cmds/sdc_abstracted_clocks.txt) | sdc_abstracted_clocks    -    sdc_abstracted_clocks option |
| [sdc_data](./cmds/sdc_data.txt) | specifies sdc_data constraint |
| [sdc_domain_mode](./cmds/sdc_domain_mode.txt) | sdc_domain_mode    -    selects the mode in which domains are inferred |
| [sdc_generate_cfp](./cmds/sdc_generate_cfp.txt) | sdc_generate_cfp    -   used to infer cdc_false_path while doing |
| [sdc_generated_clocks](./cmds/sdc_generated_clocks.txt) | sdc_generated_clocks    -    dump generated clocks uncommented in SGDC. |
| [sdc_xprobe_domain_matrix](./cmds/sdc_xprobe_domain_matrix.txt) | sdc_xprobe_domain_matrix -    This parameter is used control cross |
| [seperate_turbo_incr_msgs](./cmds/seperate_turbo_incr_msgs.txt) | turbo    -    seperate_turbo_incr_msgs option |
| [seq_atpg](./cmds/seq_atpg.txt) | specifies seq_atpg constraint |
| [set_annotated_transition](./cmds/set_annotated_transition.txt) | Sets the transition time at a given pin |
| [set_black_box_parameters](./cmds/set_black_box_parameters.txt) | Specifies set_black_box_parameters constraint |
| [set_case_analysis](./cmds/set_case_analysis.txt) | specifies set_case_analysis constraint |
| [set_cdc_glitch_diff_attribute](./cmds/set_cdc_glitch_diff_attribute.txt) | update filter attribute of a collection of glitch related crossings |
| [set_dft_signal](./cmds/set_dft_signal.txt) | PROJECT, GOAL |
| [set_dont_touch_network](./cmds/set_dont_touch_network.txt) | Sets  the dont_touch_network attribute on clocks, pins, |
| [set_driving_cell](./cmds/set_driving_cell.txt) | Sets  attributes  on input or inout ports of the current design, |
| [set_false_path](./cmds/set_false_path.txt) | Removes timing constraints from particular paths. |
| [set_goal_option](./cmds/set_goal_option.txt) | Used to set specified goal option to specified value |
| [set_ideal_network](./cmds/set_ideal_network.txt) | Marks a set of ports or pins in the current design as |
| [set_input_delay](./cmds/set_input_delay.txt) | specifies set_input_delay constraint |
| [set_input_transition](./cmds/set_input_transition.txt) | specifies set_input_transition constraint |
| [set_instance_for_activity_trace](./cmds/set_instance_for_activity_trace.txt) |  |
| [set_instance_for_power](./cmds/set_instance_for_power.txt) | PROJECT, GOAL |
| [set_lib_timing_mode](./cmds/set_lib_timing_mode.txt) | Selects  the  active  mode  of  cell  mode groups |
| [set_library_data](./cmds/set_library_data.txt) | specifies set_library_data constraint |
| [set_library_density](./cmds/set_library_density.txt) | PROJECT, GOAL |
| [set_library_weight](./cmds/set_library_weight.txt) | Specifies set_library_weight constraint |
| [set_load](./cmds/set_load.txt) | Sets  the load attribute to a specified value on specified |
| [set_multicycle_path](./cmds/set_multicycle_path.txt) | integer set_multicycle_path |
| [set_option](./cmds/set_option.txt) | Used to set specified option to specified value |
| [set_output_delay](./cmds/set_output_delay.txt) | specifies set_output_delay constraint |
| [set_parameter](./cmds/set_parameter.txt) | Used for setting rule parameter value |
| [set_pin](./cmds/set_pin.txt) | specifies set_pin constraint |
| [set_pref](./cmds/set_pref.txt) | Used to set the specified preference variable to its specified |
| [set_run_option](./cmds/set_run_option.txt) | Used to set specified option/parameter to specified value |
| [set_scan_group](./cmds/set_scan_group.txt) | Specifies  an  unordered  group  of  cells that are not |
| [set_user_attribute](./cmds/set_user_attribute.txt) | Used to set a user attribute to a specified value on an object. |
| [set_wire_load_mode](./cmds/set_wire_load_mode.txt) | Sets  the  wire_load_model_mode attribute on the current |
| [set_wire_load_model](./cmds/set_wire_load_model.txt) | Set the wire_load_attach_name attribute on designs, |
| [sfcu](./cmds/sfcu.txt) | sfcu    -    Enables each file to be compiled as a separate compilation |
| [sg_vc_compat](./cmds/sg_vc_compat.txt) | sg_vc_compat    -    if this option is given then sg_vc_compat.tcl file |
| [sg_vc_compat_filename](./cmds/sg_vc_compat_filename.txt) | sg_vc_compat_filename    -    if this option is given then file |
| [sgdc](./cmds/sgdc.txt) | specifies sgdc constraint |
| [sgdc_abstract_severity](./cmds/sgdc_abstract_severity.txt) | sgdc_abstract_severity    -    Under this option for SGDC_Abstract11 |
| [sgdc_check_severity](./cmds/sgdc_check_severity.txt) | sgdc_check_severity - Use this option to customize the severity control |
| [sgdc_validate](./cmds/sgdc_validate.txt) | sgdc_validate    -    To enable CDC validation flow for clock-reset |
| [sglib_read_option](./cmds/sglib_read_option.txt) | sglib_read_option    -   Specifies whether to search for .lib source |
| [sgsyn_clock_gating](./cmds/sgsyn_clock_gating.txt) | sgsyn_clock_gating    -    Causes SpyGlass to create a simple clock |
| [sgsyn_clock_gating_threshold](./cmds/sgsyn_clock_gating_threshold.txt) | sgsyn_clock_gating_threshold      -      Specifies threshhold |
| [sgsyn_disable_backslash_on_assertion](./cmds/sgsyn_disable_backslash_on_assertion.txt) | sgsyn_disable_backslash_on_assertion    -    for disable backslash on |
| [sgsyn_disable_encrypted_module_name](./cmds/sgsyn_disable_encrypted_module_name.txt) | sgsyn_disable_encrypted_module_name    -    for disabling |
| [sgsyn_disable_multi_violation_suppress](./cmds/sgsyn_disable_multi_violation_suppress.txt) | sgsyn_disable_multi_violation_suppress    -    for disabling suppress |
| [sgsyn_disable_nested_interface_error](./cmds/sgsyn_disable_nested_interface_error.txt) | sgsyn_disable_nested_interface_error    -    for removing nested |
| [sgsyn_double_weaker_cg_threshold](./cmds/sgsyn_double_weaker_cg_threshold.txt) | BOOLEAN |
| [sgsyn_enable_mux_2_latch](./cmds/sgsyn_enable_mux_2_latch.txt) | sgsyn_enable_mux_2_latch - |
| [sgsyn_enable_signed_float_support](./cmds/sgsyn_enable_signed_float_support.txt) | sgsyn_enable_signed_float_support    -    for supporting float in |
| [sgsyn_loop_limit](./cmds/sgsyn_loop_limit.txt) | sgsyn_loop_limit    -    Specifies the loop rolling limit during design |
| [sgsyn_max_core_count](./cmds/sgsyn_max_core_count.txt) | sgsyn_max_core_count    -     Specify maximum core count for multi-core |
| [sgsyn_process_count](./cmds/sgsyn_process_count.txt) | sgsyn_process_count    -     Infer maximum core count for multi process |
| [sgsyn_scm_path](./cmds/sgsyn_scm_path.txt) | L<> |
| [sh_command_log_file](./cmds/sh_command_log_file.txt) | sh_command_log_file  -   Specifies the path name for sg_shell's command |
| [shadow_ratio](./cmds/shadow_ratio.txt) | specifies shadow_ratio constraint |
| [shift_mode](./cmds/shift_mode.txt) | specifies shift_mode constraint |
| [show_domain_in_matrix_view](./cmds/show_domain_in_matrix_view.txt) | show_domain_in_matrix_view    -    This parameter is used to make the |
| [show_error](./cmds/show_error.txt) | Displays the last error that occurred during a particular command |
| [show_input_cone](./cmds/show_input_cone.txt) | finds the input cone of the input/inout pin specified as argument |
| [show_lib](./cmds/show_lib.txt) | show_lib    -    Enables generation of messages for each library |
| [show_output_cone](./cmds/show_output_cone.txt) | finds the output cone of the output/inout pin specified as argument |
| [signal_in_domain](./cmds/signal_in_domain.txt) | specifies signal_in_domain constraint |
| [signal_map](./cmds/signal_map.txt) | specifies signal_map constraint |
| [sizeof_collection](./cmds/sizeof_collection.txt) | Used to determine the number of objects in a collection. |
| [skip_methodology_path](./cmds/skip_methodology_path.txt) | skip_methodology_path   -    skip_methodology_path option |
| [skip_rules_file](./cmds/skip_rules_file.txt) | skip_rules_file    -    Specifies the file containing rules to be |
| [skip_rules_for_fast_restore](./cmds/skip_rules_for_fast_restore.txt) | skip_rules_for_fast_restore    -    Enables skip of design's re-parsing |
| [skip_sanity_on_blocks_nonhier_nets](./cmds/skip_sanity_on_blocks_nonhier_nets.txt) | skip_sanity_on_blocks_nonhier_nets    -    Option to skip sanity checks |
| [smart_rule_execution](./cmds/smart_rule_execution.txt) | smart_rule_execution    -    Enables smart execution of overlapping |
| [sort](./cmds/sort.txt) | sort    -    Sorts & prints the design files before analyzing. |
| [sort_collection](./cmds/sort_collection.txt) | Create a sorted copy of the collection |
| [sort_waiver_rpt_by_sev](./cmds/sort_waiver_rpt_by_sev.txt) | sort_waiver_rpt_by_sev    -    sort_waiver_rpt_by_sev option |
| [sortrule](./cmds/sortrule.txt) | sortrule    -     Specifies the sort order for messages in SpyGlass |
| [source](./cmds/source.txt) | Evaluate a file or resource as a Tcl script |
| [special_cell](./cmds/special_cell.txt) | specifies special_cell constraint |
| [special_module](./cmds/special_module.txt) | specifies special_module constraint |
| [spef_data](./cmds/spef_data.txt) | The spef_data constraint specifies the SPEF (Standard Parasitic |
| [sswaivers_hide_from_waiver_rpt](./cmds/sswaivers_hide_from_waiver_rpt.txt) | sswaivers_hide_from_waiver_rpt    -    sswaivers_hide_from_waiver_rpt |
| [stop](./cmds/stop.txt) | stop    -    Skips rule-checking on the specified VHDL design unit or |
| [stop_after_parse](./cmds/stop_after_parse.txt) | stop_after_parse          -    This option allows user to enable |
| [stop_decompile_sgdc](./cmds/stop_decompile_sgdc.txt) | stop_decompile_sgdc    -    to stop dumping of designwaiver.sgdc file. |
| [stop_macro_attribute_expansion](./cmds/stop_macro_attribute_expansion.txt) | BOOLEAN |
| [stopdir](./cmds/stopdir.txt) | stopdir    -    Skips rule-checking on all design units located in a |
| [stopfile](./cmds/stopfile.txt) | stopfile    -    Skips rule-checking on all design units described in a |
| [support_sdc_style_escaped_name](./cmds/support_sdc_style_escaped_name.txt) | support_sdc_style_escaped_name    -    Enable Synopsys-style escaped |
| [svamode](./cmds/svamode.txt) | svamode - This option controls whether the user specified constraint |
| [svf_file_path](./cmds/svf_file_path.txt) |  |
| [switchoff_wrapper_instance](./cmds/switchoff_wrapper_instance.txt) | specifies switchoff_wrapper_instance constraint |
| [syn_set_dont_use](./cmds/syn_set_dont_use.txt) | Sets  the  dont_use  attribute  on library cells to exclude them from |
| [sync_cell](./cmds/sync_cell.txt) | specifies sync_cell constraint |
| [sync_clock](./cmds/sync_clock.txt) | specifies sync_clock constraint |
| [sync_reset_style](./cmds/sync_reset_style.txt) | specifies sync_reset_style constraint |
| [synthesize_logic_inside_sv_interface](./cmds/synthesize_logic_inside_sv_interface.txt) | synthesize_logic_inside_sv_interface    -    Enables synthesis of logic |
| [target](./cmds/target.txt) | target    -    Specifies libraries to be used for technology mapping |
| [test_mode](./cmds/test_mode.txt) | specifies test_mode constraint |
| [test_point](./cmds/test_point.txt) | specifies test_point constraint |
| [tie_x](./cmds/tie_x.txt) | specifies tie_x constraint |
| [tmax_enc_flow_info](./cmds/tmax_enc_flow_info.txt) | tmax_enc_flow_info    -    Specifies the file which will have tetramax |
| [top](./cmds/top.txt) | top -   Specifies top of the design for sg_shell |
| [trace_to_driver](./cmds/trace_to_driver.txt) | finds the driver of the input pin specified as argument |
| [translateIODelay](./cmds/translateIODelay.txt) | translateIODelay    -    To enable/disable translation of |
| [treat_clk_unblocked_on_fixed_data](./cmds/treat_clk_unblocked_on_fixed_data.txt) | L<> |
| [treat_import_as_ip_block](./cmds/treat_import_as_ip_block.txt) | turbo    -    treat_import_as_ip_block option |
| [treat_lib2rtl_as_bbox](./cmds/treat_lib2rtl_as_bbox.txt) | treat_lib2rtl_as_bbox    -    lib2rtl cell definition is treated as |
| [tristate_cell](./cmds/tristate_cell.txt) | specifies tristate_cell constraint |
| [turbo](./cmds/turbo.txt) | turbo    -    turbo option |
| [udp_db](./cmds/udp_db.txt) | udp_db    -    Specifies the file path for udp db generation. |
| [unalias](./cmds/unalias.txt) | Removes an alias set for a group of word(s) |
| [ungroup](./cmds/ungroup.txt) | ungroup_cells |
| [unify_sdc2sgdc](./cmds/unify_sdc2sgdc.txt) | sdc2sgdc    -    This Global option enables unification of mutually |
| [unwaive](./cmds/unwaive.txt) | Used to un-waive the waived violations |
| [use_advcdc_features](./cmds/use_advcdc_features.txt) | use_advcdc_features     -    Use to run advanced cdc rules in restore |
| [use_block_interface](./cmds/use_block_interface.txt) | BOOLEAN |
| [use_du_sch_hier](./cmds/use_du_sch_hier.txt) | use_du_sch_hier    -    Use schematic and hierarchical information to |
| [use_escape_for_literal_wildcard](./cmds/use_escape_for_literal_wildcard.txt) | use_escape_for_literal_wildcard    -    for treating * and ? as literal |
| [use_goal_rule_sort](./cmds/use_goal_rule_sort.txt) | use_goal_rule_sort    -   This option enables rule-order based sorting |
| [use_library_group](./cmds/use_library_group.txt) | Helps in specifying the instance and library group mapping that is, |
| [use_multi_process](./cmds/use_multi_process.txt) | use_multi_process - Triggers multi processing for rtlc in base |
| [use_multi_threads](./cmds/use_multi_threads.txt) | use_multi_threads - Triggers multi threading for rtlc in base synthesis |
| [use_scan_flops](./cmds/use_scan_flops.txt) | use_scan_flops    -    Enables SpyGlass to pick scan flops from the |
| [use_vcs_compile](./cmds/use_vcs_compile.txt) | BOOLEAN |
| [use_vcs_lca_features](./cmds/use_vcs_lca_features.txt) | BOOLEAN |
| [use_vcs_synthesis](./cmds/use_vcs_synthesis.txt) | BOOLEAN |
| [v](./cmds/v.txt) | v    -    Specifies the library file used in the source design. |
| [validate_hiersgdc](./cmds/validate_hiersgdc.txt) | validate_hiersgdc -  enables validation of the hierarchical SGDC |
| [vc_parallel_run_type](./cmds/vc_parallel_run_type.txt) | STRING |
| [vc_parallel_run_type_cmd_line](./cmds/vc_parallel_run_type_cmd_line.txt) | STRING |
| [vcs_enc_dir](./cmds/vcs_enc_dir.txt) | vcs_enc_dir    -    Specifies the directory in which vcs encrypted |
| [vcs_enhanced_locations](./cmds/vcs_enhanced_locations.txt) | BOOLEAN |
| [vcs_opt_file](./cmds/vcs_opt_file.txt) | vcs_opt_file    -    Specifies the file which will have options which |
| [vcs_synth_core_count](./cmds/vcs_synth_core_count.txt) | vcs_synth_core_count    -     Infer maximum core count Simon synthesis |
| [vctop](./cmds/vctop.txt) |  |
| [verbosity](./cmds/verbosity.txt) | verbosity     -    This option is used to control the verbosity of log |
| [vlog2001_generate_name](./cmds/vlog2001_generate_name.txt) | vlog2001_generate_name    -    asks SpyGlass to unroll all verilog |
| [vlog2005_generate_name](./cmds/vlog2005_generate_name.txt) | unnamed generate blocks. SpyGlass attaches the name as per the guidance |
| [vt_mix_percentage](./cmds/vt_mix_percentage.txt) | specifies vt_mix_percentage constraint |
| [w](./cmds/w.txt) | w    -    Turns on generation of warnings for PERL-level compilation. |
| [waive](./cmds/waive.txt) | Used for defining the criteria to waive a set of messages from the |
| [waive_by_v2k_attribute](./cmds/waive_by_v2k_attribute.txt) | waive_by_v2k_attribute    -    waive_by_v2k_attribute option |
| [waiver_opt_threshold](./cmds/waiver_opt_threshold.txt) | waiver_opt_threshold    -     Minimum count for waiver msg bucktization |
| [waiver_report_file](./cmds/waiver_report_file.txt) | waiver_report_file    -    Specifies the waiver report file to be used |
| [waivers_translate_generate_names](./cmds/waivers_translate_generate_names.txt) | waivers_translate_generate_names    - |
| [watchpoint](./cmds/watchpoint.txt) | specifies watchpoint constraint |
| [wireload_selection](./cmds/wireload_selection.txt) | specifies wireload_selection constraint |
| [work](./cmds/work.txt) | work    -    Specifies the logical library directory for compilation of |
| [write_aggregate_report](./cmds/write_aggregate_report.txt) | Used to generate the specified aggregate report |
| [write_report](./cmds/write_report.txt) | Used to generate the specified report |
| [y](./cmds/y.txt) | y    -    Specifies the library directory containing libraries. |
