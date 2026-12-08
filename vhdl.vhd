
*** Running vivado
    with args -log top_level.vds -m64 -product Vivado -mode batch -messageDb vivado.pb -notrace -source top_level.tcl


ECHO ist ausgeschaltet (OFF).
ECHO ist ausgeschaltet (OFF).

****** Vivado v2023.2 (64-bit)
  **** SW Build 4029153 on Fri Oct 13 20:14:34 MDT 2023
  **** IP Build 4028589 on Sat Oct 14 00:45:43 MDT 2023
  **** SharedData Build 4025554 on Tue Oct 10 17:18:54 MDT 2023
    ** Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
    ** Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.

source top_level.tcl -notrace
create_project: Time (s): cpu = 00:00:09 ; elapsed = 00:00:10 . Memory (MB): peak = 503.898 ; gain = 219.086
Command: synth_design -top top_level -part xc7a15tcpg236-1
Starting synth_design
Attempting to get a license for feature 'Synthesis' and/or device 'xc7a15t'
INFO: [Common 17-349] Got license for feature 'Synthesis' and/or device 'xc7a15t'
INFO: [Device 21-403] Loading part xc7a15tcpg236-1
INFO: [Synth 8-7079] Multithreading enabled for synth_design using a maximum of 2 processes.
INFO: [Synth 8-7078] Launching helper process for spawning children vivado processes
INFO: [Synth 8-7075] Helper process launched with PID 2436
---------------------------------------------------------------------------------
Starting RTL Elaboration : Time (s): cpu = 00:00:07 ; elapsed = 00:00:07 . Memory (MB): peak = 1334.344 ; gain = 439.352
---------------------------------------------------------------------------------
INFO: [Synth 8-638] synthesizing module 'top_level' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/toplevel.vhd:13]
INFO: [Synth 8-3491] module 'latch_4bit' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/imports/Versuch6/latch_4bit.vhd:4' bound to instance 'SUMMAND_A_LATCH_INSTANCE' of component 'latch_4bit' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/toplevel.vhd:38]
INFO: [Synth 8-638] synthesizing module 'latch_4bit' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/imports/Versuch6/latch_4bit.vhd:12]
INFO: [Synth 8-256] done synthesizing module 'latch_4bit' (0#1) [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/imports/Versuch6/latch_4bit.vhd:12]
INFO: [Synth 8-3491] module 'latch_4bit' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/imports/Versuch6/latch_4bit.vhd:4' bound to instance 'SUMMAND_B_LATCH_INSTANCE' of component 'latch_4bit' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/toplevel.vhd:46]
INFO: [Synth 8-3491] module 'adder_4bit' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:4' bound to instance 'ADDER_INSTANCE' of component 'adder_4bit' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/toplevel.vhd:54]
INFO: [Synth 8-638] synthesizing module 'adder_4bit' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:13]
INFO: [Synth 8-3491] module 'halfadder' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/halfadder.vhd:34' bound to instance 'HA_BIT0' of component 'halfadder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:38]
INFO: [Synth 8-638] synthesizing module 'halfadder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/halfadder.vhd:43]
INFO: [Synth 8-256] done synthesizing module 'halfadder' (0#1) [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/halfadder.vhd:43]
INFO: [Synth 8-3491] module 'fulladder' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/fulladder.vhd:34' bound to instance 'FA_X' of component 'fulladder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:48]
INFO: [Synth 8-638] synthesizing module 'fulladder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/fulladder.vhd:44]
INFO: [Synth 8-256] done synthesizing module 'fulladder' (0#1) [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/fulladder.vhd:44]
INFO: [Synth 8-3491] module 'fulladder' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/fulladder.vhd:34' bound to instance 'FA_X' of component 'fulladder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:48]
INFO: [Synth 8-3491] module 'fulladder' declared at 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/fulladder.vhd:34' bound to instance 'FA_X' of component 'fulladder' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:48]
INFO: [Synth 8-256] done synthesizing module 'adder_4bit' (0#1) [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/adder_4bit.vhd:13]
INFO: [Synth 8-256] done synthesizing module 'top_level' (0#1) [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/new/toplevel.vhd:13]
---------------------------------------------------------------------------------
Finished RTL Elaboration : Time (s): cpu = 00:00:08 ; elapsed = 00:00:09 . Memory (MB): peak = 1443.152 ; gain = 548.160
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Handling Custom Attributes
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Handling Custom Attributes : Time (s): cpu = 00:00:09 ; elapsed = 00:00:10 . Memory (MB): peak = 1443.152 ; gain = 548.160
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished RTL Optimization Phase 1 : Time (s): cpu = 00:00:09 ; elapsed = 00:00:10 . Memory (MB): peak = 1443.152 ; gain = 548.160
---------------------------------------------------------------------------------
Netlist sorting complete. Time (s): cpu = 00:00:00 ; elapsed = 00:00:00 . Memory (MB): peak = 1443.152 ; gain = 0.000
INFO: [Project 1-570] Preparing netlist for logic optimization

Processing XDC Constraints
Initializing timing engine
Parsing XDC File [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc]
WARNING: [Vivado 12-507] No nets matched 'btn0_IBUF'. [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc:46]
CRITICAL WARNING: [Common 17-55] 'set_property' expects at least one object. [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc:46]
Resolution: If [get_<value>] was used to populate the object, check to make sure this command returns at least one valid object.
WARNING: [Vivado 12-507] No nets matched 'btn1_IBUF'. [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc:48]
CRITICAL WARNING: [Common 17-55] 'set_property' expects at least one object. [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc:48]
Resolution: If [get_<value>] was used to populate the object, check to make sure this command returns at least one valid object.
Finished Parsing XDC File [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc]
INFO: [Project 1-236] Implementation specific constraints were found while reading constraint file [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/constrs_1/imports/Versuch6/digilab_cmoda7_constr.xdc]. These constraints will be ignored for synthesis but will be used in implementation. Impacted constraints are listed in the file [.Xil/top_level_propImpl.xdc].
Resolution: To avoid this warning, move constraints listed in [.Xil/top_level_propImpl.xdc] to another XDC file and exclude this new file from synthesis with the used_in_synthesis property (File Properties dialog in GUI) and re-run elaboration/synthesis.
Completed Processing XDC Constraints

Netlist sorting complete. Time (s): cpu = 00:00:00 ; elapsed = 00:00:00 . Memory (MB): peak = 1500.316 ; gain = 0.000
INFO: [Project 1-111] Unisim Transformation Summary:
No Unisim elements were transformed.

Das System kann den angegebenen Pfad nicht finden.
Constraint Validation Runtime : Time (s): cpu = 00:00:00 ; elapsed = 00:00:00.003 . Memory (MB): peak = 1500.316 ; gain = 0.000
---------------------------------------------------------------------------------
Finished Constraint Validation : Time (s): cpu = 00:00:18 ; elapsed = 00:00:19 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Loading Part and Timing Information
---------------------------------------------------------------------------------
Loading part: xc7a15tcpg236-1
---------------------------------------------------------------------------------
Finished Loading Part and Timing Information : Time (s): cpu = 00:00:18 ; elapsed = 00:00:19 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Applying 'set_property' XDC Constraints
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished applying 'set_property' XDC Constraints : Time (s): cpu = 00:00:18 ; elapsed = 00:00:19 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
WARNING: [Synth 8-327] inferring latch for variable 'data_out_reg' [C:/Users/bada1054/lab2_daba1054/lab2_daba1054.srcs/sources_1/imports/Versuch6/latch_4bit.vhd:14]
---------------------------------------------------------------------------------
Finished RTL Optimization Phase 2 : Time (s): cpu = 00:00:18 ; elapsed = 00:00:20 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start RTL Component Statistics 
---------------------------------------------------------------------------------
Detailed RTL Component Info : 
+---XORs : 
	   2 Input      1 Bit         XORs := 7     
---------------------------------------------------------------------------------
Finished RTL Component Statistics 
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Part Resource Summary
---------------------------------------------------------------------------------
Part Resources:
DSPs: 45 (col length:60)
BRAMs: 50 (col length: RAMB18 60 RAMB36 30)
---------------------------------------------------------------------------------
Finished Part Resource Summary
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Cross Boundary and Area Optimization
---------------------------------------------------------------------------------
WARNING: [Synth 8-7080] Parallel synthesis criteria is not met
---------------------------------------------------------------------------------
Finished Cross Boundary and Area Optimization : Time (s): cpu = 00:00:20 ; elapsed = 00:00:22 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Applying XDC Timing Constraints
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Applying XDC Timing Constraints : Time (s): cpu = 00:00:26 ; elapsed = 00:00:28 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Timing Optimization
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Timing Optimization : Time (s): cpu = 00:00:26 ; elapsed = 00:00:28 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Technology Mapping
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Technology Mapping : Time (s): cpu = 00:00:26 ; elapsed = 00:00:28 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start IO Insertion
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Flattening Before IO Insertion
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Flattening Before IO Insertion
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Final Netlist Cleanup
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Final Netlist Cleanup
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished IO Insertion : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Renaming Generated Instances
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Renaming Generated Instances : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Rebuilding User Hierarchy
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Rebuilding User Hierarchy : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Renaming Generated Ports
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Renaming Generated Ports : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Handling Custom Attributes
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Handling Custom Attributes : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Renaming Generated Nets
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Finished Renaming Generated Nets : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
Start Writing Synthesis Report
---------------------------------------------------------------------------------

Report BlackBoxes: 
+-+--------------+----------+
| |BlackBox name |Instances |
+-+--------------+----------+
+-+--------------+----------+

Report Cell Usage: 
+------+-----+------+
|      |Cell |Count |
+------+-----+------+
|1     |BUFG |     2|
|2     |LUT2 |     1|
|3     |LUT3 |     2|
|4     |LUT4 |     1|
|5     |LUT6 |     2|
|6     |LD   |     8|
|7     |IBUF |     6|
|8     |OBUF |     5|
+------+-----+------+
---------------------------------------------------------------------------------
Finished Writing Synthesis Report : Time (s): cpu = 00:00:32 ; elapsed = 00:00:33 . Memory (MB): peak = 1500.316 ; gain = 605.324
---------------------------------------------------------------------------------
Synthesis finished with 0 errors, 0 critical warnings and 2 warnings.
Synthesis Optimization Runtime : Time (s): cpu = 00:00:21 ; elapsed = 00:00:31 . Memory (MB): peak = 1500.316 ; gain = 548.160
Synthesis Optimization Complete : Time (s): cpu = 00:00:32 ; elapsed = 00:00:34 . Memory (MB): peak = 1500.316 ; gain = 605.324
INFO: [Project 1-571] Translating synthesized netlist
Netlist sorting complete. Time (s): cpu = 00:00:00 ; elapsed = 00:00:00 . Memory (MB): peak = 1500.316 ; gain = 0.000
INFO: [Netlist 29-17] Analyzing 8 Unisim elements for replacement
INFO: [Netlist 29-28] Unisim Transformation completed in 0 CPU seconds
INFO: [Project 1-570] Preparing netlist for logic optimization
INFO: [Opt 31-138] Pushed 0 inverter(s) to 0 load pin(s).
Netlist sorting complete. Time (s): cpu = 00:00:00 ; elapsed = 00:00:00 . Memory (MB): peak = 1500.316 ; gain = 0.000
INFO: [Project 1-111] Unisim Transformation Summary:
  A total of 8 instances were transformed.
  LD => LDCE: 8 instances

Das System kann den angegebenen Pfad nicht finden.
Synth Design complete | Checksum: 8a8813e8
INFO: [Common 17-83] Releasing license: Synthesis
32 Infos, 4 Warnings, 2 Critical Warnings and 0 Errors encountered.
synth_design completed successfully
synth_design: Time (s): cpu = 00:00:37 ; elapsed = 00:00:51 . Memory (MB): peak = 1500.316 ; gain = 996.418
INFO: [runtcl-6] Synthesis results are not added to the cache due to CRITICAL_WARNING
Write ShapeDB Complete: Time (s): cpu = 00:00:00 ; elapsed = 00:00:00.001 . Memory (MB): peak = 1500.316 ; gain = 0.000
INFO: [Common 17-1381] The checkpoint 'C:/Users/bada1054/lab2_daba1054/lab2_daba1054.runs/synth_1/top_level.dcp' has been generated.
INFO: [runtcl-4] Executing : report_utilization -file top_level_utilization_synth.rpt -pb top_level_utilization_synth.pb
INFO: [Common 17-206] Exiting Vivado at Tue Dec  8 15:27:54 2026...
