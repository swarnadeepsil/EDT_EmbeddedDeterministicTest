//***************************************************************************//
//                           VERILOG MAINSIM FILE                            //
//Cadence(R) Modus(TM) DFT Software Solution, Version 19.12-s004_1, built Dec//
//***************************************************************************//
//                                                                           //
//  FILE CREATED..............April 28, 2026 at 18:19:29                     //
//                                                                           //
//  PROJECT NAME..............work                                           //
//                                                                           //
//  TESTMODE..................FULLSCAN                                       //
//                                                                           //
//  INEXPERIMENT..............logic_tests                                    //
//                                                                           //
//  TDR.......................dummy.tdr                                      //
//                                                                           //
//  TEST PERIOD...............80.000   TEST TIME UNITS...........ns          //
//  TEST PULSE WIDTH..........8.000                                          //
//  TEST STROBE OFFSET........72.000   TEST STROBE TYPE..........edge        //
//  TEST BIDI OFFSET..........0.000                                          //
//  TEST PI OFFSET............0.000    X VALUE...................X           //
//                                                                           //
//  SCAN FORMAT...............serial   SCAN OVERLAP..............yes         //
//  SCAN PERIOD...............80.000   SCAN TIME UNITS...........ns          //
//  SCAN PULSE WIDTH..........8.000                                          //
//  SCAN STROBE OFFSET........8.000    SCAN STROBE TYPE..........edge        //
//  SCAN BIDI OFFSET..........0.000                                          //
//  SCAN PI OFFSET............0.000    X VALUE...................X           //
//                                                                           //
//                                                                           //
//   Individually set PIs                                                    //
//  "CK" (PI # 1)                                                            //
//  TEST OFFSET...............8.000    PULSE WIDTH...............8.000       //
//  SCAN OFFSET...............16.000   PULSE WIDTH...............8.000       //
//                                                                           //
//  Active TESTMODEs TM = 1 ..FULLSCAN                                       //
//                                                                           //
//***************************************************************************//

  `timescale 1 ns / 1 ps

  module work_FULLSCAN_logic_tests ;

//***************************************************************************//
//                DEFINE VARIABLES FOR ALL PRIMARY I/O PORTS                 //
//***************************************************************************//

  reg [1:47] stim_PIs;   
  reg [1:47] part_PIs;   

  reg [1:47] stim_CIs;   

  reg [1:57] meas_POs;   
  wire [1:57] part_POs;   

//***************************************************************************//
//                   DEFINE VARIABLES FOR ALL SHIFT CHAINS                   //
//***************************************************************************//

  reg [1:20] stim_CR_1;   reg [1:20] stim_CR_2;   reg [1:20] stim_CR_3;   reg [1:20] stim_CR_4;   reg [1:20] stim_CR_5;   reg [1:20] stim_CR_6;   reg [1:20] stim_CR_7;   reg [1:20] stim_CR_8;   

  reg [1:20] meas_OR_1;   reg [1:20] meas_OR_2;   reg [1:20] meas_OR_3;   reg [1:20] meas_OR_4;   reg [1:20] meas_OR_5;   reg [1:20] meas_OR_6;   reg [1:20] meas_OR_7;   reg [1:20] meas_OR_8;   


//***************************************************************************//
//                             OTHER DEFINITIONS                             //
//***************************************************************************//

  integer  CYCLE, SCANCYCLE, SERIALCYCLE, PInum, POnum, ORnum, MODENUM, EXPNUM, SCANOPNUM, SEQNUM, TASKNUM, START, NUM_SHIFTS, MultiShift, maxMultiShifts, MultiShiftsLeft, forcePointStart, forcePoint, SCANNUM ; 
  integer  CMD, DATAID, SAVEID, TID, rc_read, repeat_depth, repeat_heart, repeat_num, MAX, FAILSETID, DIAG_DATAID; 
  integer  num_repeats [1:15]; 
  reg      [1:8185] name_POs [1:57]; 
  reg      [130:0] good_compares, miscompares, miscompare_limit, total_good_compares, total_miscompares, measure_current; 
  reg      [130:0] start_of_repeat [1:15]; 
  reg      [130:0] start_of_current_line, line_number, save_line_number, fseek_offset; 
  reg      sim_trace, sim_heart, sim_range, failset, global_term, sim_debug, sim_more_debug, diag_debug; 
  reg      [1:800] PATTERN, pattern, TESTFILE, INITFILE, SOD, EOD, eventID, DIAG_DEBUG_FILE; 
  reg      [1:8184] DATAFILE, SAVEFILE, COMMENT, FAILSET; 
  reg      [1:4096] PROCESSNAME; 

//***************************************************************************//
//        INSTANTIATE THE STRUCTURE AND CONNECT TO VERILOG VARIABLES         //
//***************************************************************************//

  s5378
    s5378_inst (
      .dft_sdo_1    ( part_POs [1] ),      // pinName = dft_sdo_1;  tf =  SO1 ; 
      .dft_sdo_2    ( part_POs [2] ),      // pinName = dft_sdo_2;  tf =  SO2 ; 
      .dft_sdo_3    ( part_POs [3] ),      // pinName = dft_sdo_3;  tf =  SO3 ; 
      .dft_sdo_4    ( part_POs [4] ),      // pinName = dft_sdo_4;  tf =  SO4 ; 
      .dft_sdo_5    ( part_POs [5] ),      // pinName = dft_sdo_5;  tf =  SO5 ; 
      .dft_sdo_6    ( part_POs [6] ),      // pinName = dft_sdo_6;  tf =  SO6 ; 
      .dft_sdo_7    ( part_POs [7] ),      // pinName = dft_sdo_7;  tf =  SO7 ; 
      .n3104gat     ( part_POs [8] ),      // pinName = n3104gat; 
      .n3105gat     ( part_POs [9] ),      // pinName = n3105gat; 
      .n3106gat     ( part_POs [10] ),      // pinName = n3106gat; 
      .n3107gat     ( part_POs [11] ),      // pinName = n3107gat; 
      .n3108gat     ( part_POs [12] ),      // pinName = n3108gat; 
      .n3109gat     ( part_POs [13] ),      // pinName = n3109gat; 
      .n3110gat     ( part_POs [14] ),      // pinName = n3110gat; 
      .n3111gat     ( part_POs [15] ),      // pinName = n3111gat; 
      .n3112gat     ( part_POs [16] ),      // pinName = n3112gat; 
      .n3113gat     ( part_POs [17] ),      // pinName = n3113gat; 
      .n3114gat     ( part_POs [18] ),      // pinName = n3114gat; 
      .n3115gat     ( part_POs [19] ),      // pinName = n3115gat; 
      .n3116gat     ( part_POs [20] ),      // pinName = n3116gat; 
      .n3117gat     ( part_POs [21] ),      // pinName = n3117gat; 
      .n3118gat     ( part_POs [22] ),      // pinName = n3118gat; 
      .n3119gat     ( part_POs [23] ),      // pinName = n3119gat; 
      .n3120gat     ( part_POs [24] ),      // pinName = n3120gat; 
      .n3121gat     ( part_POs [25] ),      // pinName = n3121gat; 
      .n3122gat     ( part_POs [26] ),      // pinName = n3122gat; 
      .n3123gat     ( part_POs [27] ),      // pinName = n3123gat; 
      .n3124gat     ( part_POs [28] ),      // pinName = n3124gat; 
      .n3125gat     ( part_POs [29] ),      // pinName = n3125gat; 
      .n3126gat     ( part_POs [30] ),      // pinName = n3126gat; 
      .n3127gat     ( part_POs [31] ),      // pinName = n3127gat; 
      .n3128gat     ( part_POs [32] ),      // pinName = n3128gat; 
      .n3129gat     ( part_POs [33] ),      // pinName = n3129gat; 
      .n3130gat     ( part_POs [34] ),      // pinName = n3130gat; 
      .n3131gat     ( part_POs [35] ),      // pinName = n3131gat; 
      .n3132gat     ( part_POs [36] ),      // pinName = n3132gat; 
      .n3133gat     ( part_POs [37] ),      // pinName = n3133gat; 
      .n3134gat     ( part_POs [38] ),      // pinName = n3134gat; 
      .n3135gat     ( part_POs [39] ),      // pinName = n3135gat; 
      .n3136gat     ( part_POs [40] ),      // pinName = n3136gat; 
      .n3137gat     ( part_POs [41] ),      // pinName = n3137gat; 
      .n3138gat     ( part_POs [42] ),      // pinName = n3138gat; 
      .n3139gat     ( part_POs [43] ),      // pinName = n3139gat; 
      .n3140gat     ( part_POs [44] ),      // pinName = n3140gat; 
      .n3141gat     ( part_POs [45] ),      // pinName = n3141gat; 
      .n3142gat     ( part_POs [46] ),      // pinName = n3142gat; 
      .n3143gat     ( part_POs [47] ),      // pinName = n3143gat; 
      .n3144gat     ( part_POs [48] ),      // pinName = n3144gat; 
      .n3145gat     ( part_POs [49] ),      // pinName = n3145gat; 
      .n3146gat     ( part_POs [50] ),      // pinName = n3146gat; 
      .n3147gat     ( part_POs [51] ),      // pinName = n3147gat; 
      .n3148gat     ( part_POs [52] ),      // pinName = n3148gat; 
      .n3149gat     ( part_POs [53] ),      // pinName = n3149gat; 
      .n3150gat     ( part_POs [54] ),      // pinName = n3150gat; 
      .n3151gat     ( part_POs [55] ),      // pinName = n3151gat; 
      .n3152gat     ( part_POs [56] ),      // pinName = n3152gat; 
      .scan_out     ( part_POs [57] ),      // pinName = scan_out;  tf =  SO  ; 
      .CK           ( part_PIs [1] ),      // pinName = CK;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
      .GND          ( part_PIs [2] ),      // pinName = GND; testOffset = 0.000000;  scanOffset = 0.000000;  
      .SE           ( part_PIs [3] ),      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .VDD          ( part_PIs [4] ),      // pinName = VDD; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_1    ( part_PIs [5] ),      // pinName = dft_sdi_1;  tf =  SI1 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_2    ( part_PIs [6] ),      // pinName = dft_sdi_2;  tf =  SI2 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_3    ( part_PIs [7] ),      // pinName = dft_sdi_3;  tf =  SI3 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_4    ( part_PIs [8] ),      // pinName = dft_sdi_4;  tf =  SI4 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_5    ( part_PIs [9] ),      // pinName = dft_sdi_5;  tf =  SI5 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_6    ( part_PIs [10] ),      // pinName = dft_sdi_6;  tf =  SI6 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .dft_sdi_7    ( part_PIs [11] ),      // pinName = dft_sdi_7;  tf =  SI7 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3065gat     ( part_PIs [12] ),      // pinName = n3065gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3066gat     ( part_PIs [13] ),      // pinName = n3066gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3067gat     ( part_PIs [14] ),      // pinName = n3067gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3068gat     ( part_PIs [15] ),      // pinName = n3068gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3069gat     ( part_PIs [16] ),      // pinName = n3069gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3070gat     ( part_PIs [17] ),      // pinName = n3070gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3071gat     ( part_PIs [18] ),      // pinName = n3071gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3072gat     ( part_PIs [19] ),      // pinName = n3072gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3073gat     ( part_PIs [20] ),      // pinName = n3073gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3074gat     ( part_PIs [21] ),      // pinName = n3074gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3075gat     ( part_PIs [22] ),      // pinName = n3075gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3076gat     ( part_PIs [23] ),      // pinName = n3076gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3077gat     ( part_PIs [24] ),      // pinName = n3077gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3078gat     ( part_PIs [25] ),      // pinName = n3078gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3079gat     ( part_PIs [26] ),      // pinName = n3079gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3080gat     ( part_PIs [27] ),      // pinName = n3080gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3081gat     ( part_PIs [28] ),      // pinName = n3081gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3082gat     ( part_PIs [29] ),      // pinName = n3082gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3083gat     ( part_PIs [30] ),      // pinName = n3083gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3084gat     ( part_PIs [31] ),      // pinName = n3084gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3085gat     ( part_PIs [32] ),      // pinName = n3085gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3086gat     ( part_PIs [33] ),      // pinName = n3086gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3087gat     ( part_PIs [34] ),      // pinName = n3087gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3088gat     ( part_PIs [35] ),      // pinName = n3088gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3089gat     ( part_PIs [36] ),      // pinName = n3089gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3090gat     ( part_PIs [37] ),      // pinName = n3090gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3091gat     ( part_PIs [38] ),      // pinName = n3091gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3092gat     ( part_PIs [39] ),      // pinName = n3092gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3093gat     ( part_PIs [40] ),      // pinName = n3093gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3094gat     ( part_PIs [41] ),      // pinName = n3094gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3095gat     ( part_PIs [42] ),      // pinName = n3095gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3097gat     ( part_PIs [43] ),      // pinName = n3097gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3098gat     ( part_PIs [44] ),      // pinName = n3098gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3099gat     ( part_PIs [45] ),      // pinName = n3099gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .n3100gat     ( part_PIs [46] ),      // pinName = n3100gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      .scan_in      ( part_PIs [47] ));      // pinName = scan_in;  tf =  SI  ; testOffset = 0.000000;  scanOffset = 0.000000;  

//***************************************************************************//
//                        MAKE SOME OTHER CONNECTIONS                        //
//***************************************************************************//

  assign ( weak0, weak1 ) // Termination 
    part_POs [1] = global_term,     // pinName = dft_sdo_1;  tf =  SO1 ; 
    part_POs [2] = global_term,     // pinName = dft_sdo_2;  tf =  SO2 ; 
    part_POs [3] = global_term,     // pinName = dft_sdo_3;  tf =  SO3 ; 
    part_POs [4] = global_term,     // pinName = dft_sdo_4;  tf =  SO4 ; 
    part_POs [5] = global_term,     // pinName = dft_sdo_5;  tf =  SO5 ; 
    part_POs [6] = global_term,     // pinName = dft_sdo_6;  tf =  SO6 ; 
    part_POs [7] = global_term,     // pinName = dft_sdo_7;  tf =  SO7 ; 
    part_POs [8] = global_term,     // pinName = n3104gat; 
    part_POs [9] = global_term,     // pinName = n3105gat; 
    part_POs [10] = global_term,     // pinName = n3106gat; 
    part_POs [11] = global_term,     // pinName = n3107gat; 
    part_POs [12] = global_term,     // pinName = n3108gat; 
    part_POs [13] = global_term,     // pinName = n3109gat; 
    part_POs [14] = global_term,     // pinName = n3110gat; 
    part_POs [15] = global_term,     // pinName = n3111gat; 
    part_POs [16] = global_term,     // pinName = n3112gat; 
    part_POs [17] = global_term,     // pinName = n3113gat; 
    part_POs [18] = global_term,     // pinName = n3114gat; 
    part_POs [19] = global_term,     // pinName = n3115gat; 
    part_POs [20] = global_term,     // pinName = n3116gat; 
    part_POs [21] = global_term,     // pinName = n3117gat; 
    part_POs [22] = global_term,     // pinName = n3118gat; 
    part_POs [23] = global_term,     // pinName = n3119gat; 
    part_POs [24] = global_term,     // pinName = n3120gat; 
    part_POs [25] = global_term,     // pinName = n3121gat; 
    part_POs [26] = global_term,     // pinName = n3122gat; 
    part_POs [27] = global_term,     // pinName = n3123gat; 
    part_POs [28] = global_term,     // pinName = n3124gat; 
    part_POs [29] = global_term,     // pinName = n3125gat; 
    part_POs [30] = global_term,     // pinName = n3126gat; 
    part_POs [31] = global_term,     // pinName = n3127gat; 
    part_POs [32] = global_term,     // pinName = n3128gat; 
    part_POs [33] = global_term,     // pinName = n3129gat; 
    part_POs [34] = global_term,     // pinName = n3130gat; 
    part_POs [35] = global_term,     // pinName = n3131gat; 
    part_POs [36] = global_term,     // pinName = n3132gat; 
    part_POs [37] = global_term,     // pinName = n3133gat; 
    part_POs [38] = global_term,     // pinName = n3134gat; 
    part_POs [39] = global_term,     // pinName = n3135gat; 
    part_POs [40] = global_term,     // pinName = n3136gat; 
    part_POs [41] = global_term,     // pinName = n3137gat; 
    part_POs [42] = global_term,     // pinName = n3138gat; 
    part_POs [43] = global_term,     // pinName = n3139gat; 
    part_POs [44] = global_term,     // pinName = n3140gat; 
    part_POs [45] = global_term,     // pinName = n3141gat; 
    part_POs [46] = global_term,     // pinName = n3142gat; 
    part_POs [47] = global_term,     // pinName = n3143gat; 
    part_POs [48] = global_term,     // pinName = n3144gat; 
    part_POs [49] = global_term,     // pinName = n3145gat; 
    part_POs [50] = global_term,     // pinName = n3146gat; 
    part_POs [51] = global_term,     // pinName = n3147gat; 
    part_POs [52] = global_term,     // pinName = n3148gat; 
    part_POs [53] = global_term,     // pinName = n3149gat; 
    part_POs [54] = global_term,     // pinName = n3150gat; 
    part_POs [55] = global_term,     // pinName = n3151gat; 
    part_POs [56] = global_term,     // pinName = n3152gat; 
    part_POs [57] = global_term;      // pinName = scan_out;  tf =  SO  ; 

//***************************************************************************//
//                     OPEN THE FILE AND RUN SIMULATION                      //
//***************************************************************************//

  initial 
    begin 

      $timeformat ( -12, 2, " ps", 10 ); 

      `ifdef sdf_annotate 
        `ifdef SDF_Minimum 
          $sdf_annotate ("default.sdf",s5378_inst,,"sdf_Min.log","MINIMUM");
        `endif 
        `ifdef SDF_Maximum 
          $sdf_annotate ("default.sdf",s5378_inst,,"sdf_Max.log","MAXIMUM");
        `endif 
        `ifdef SDF_Typical
          $sdf_annotate ("default.sdf",s5378_inst,,"sdf_Typ.log","TYPICAL");
        `endif 
      `endif 

      `ifndef NOT_NC 
        if ( $test$plusargs ( "simvision" ) )  begin 
          $shm_open("simvision.shm"); 
          $shm_probe("AC"); 
        end  
      `endif 

      if ( $test$plusargs ( "vcd" ) )  begin 
        $dumpfile("out.vcd"); 
        $dumpvars(0,work_FULLSCAN_logic_tests ); 
      end  

      DATAFILE = 0; 
      sim_setup; 

      `ifdef MISCOMPAREDEBUG 
        diag_debug = 1'b0; 
        if ( $value$plusargs ( "MISCOMPAREDEBUGFILE=%s", DIAG_DEBUG_FILE )) begin 
          DIAG_DATAID = $fopen ( DIAG_DEBUG_FILE, "r" ); 
          if ( DIAG_DATAID ) begin 
            diag_debug = 1'b1; 
            $fclose ( DIAG_DATAID ); 
          end  
          else $display ( "\nERROR (TVE-951): Failed to open Diagnostic 'MISCOMPAREDEBUGFILE' file: %0s. \n", DIAG_DEBUG_FILE ); 
        end  
      `endif  

      for ( TID = 1; TID <= 99; TID = TID + 1 ) begin 
        $sformat ( TESTFILE, "TESTFILE%0d=%s", TID, "%s" ); 
        if ( $value$plusargs ( TESTFILE, DATAFILE )) begin 
          DATAID = $fopen ( DATAFILE, "r" ); 
          if ( DATAID )  sim_vector_file; 
          else $display ( "\nERROR (TVE-951): Failed to open the file: %0s. \n", DATAFILE ); 
        end  
      end  

      if ( FAILSETID )  $fclose ( FAILSETID ); 

      if ( DATAFILE )  begin
        $display ( "\nINFO (TVE-204): The total number of good comparing vectors is %0.0f ", total_good_compares ); 
        $display ( "\nINFO (TVE-203): The total number of miscomparing vectors is %0.0f \n", total_miscompares ); 
      end  
      else $display ( "\nWARNING (TVE-661): No input data files found. The data file must be specified using +TESTFILE1=<string>, +TESTFILE2=<string>, ... The +TESTFILEn=<string> keyword is an NC-Sim command. \n" ); 

      $finish; 

    end  

//***************************************************************************//
//                     DEFINE SIMULATION SETUP PROCEDURE                     //
//***************************************************************************//

  task sim_setup; 
    begin 

      total_good_compares = 0; 
      total_miscompares = 0; 
      miscompare_limit = 0; 
      SOD = ""; 
      EOD = ""; 
      START = 0; 
      NUM_SHIFTS = 0; 
      MAX = 1; 

      sim_heart = 1'b0; 
      sim_range = 1'b1; 
      sim_trace = 1'b0; 
      sim_debug = 1'b0; 
      sim_more_debug = 1'b0; 

      global_term = 1'bZ; 

      failset = 1'b0; 
      FAILSETID = 0; 

      CYCLE = 0; 
      SCANCYCLE = 0; 
      SERIALCYCLE = 0; 
      SEQNUM = 0; 
      name_POs [1] = "dft_sdo_1";      // pinName = dft_sdo_1;  tf =  SO1 ; 
      name_POs [2] = "dft_sdo_2";      // pinName = dft_sdo_2;  tf =  SO2 ; 
      name_POs [3] = "dft_sdo_3";      // pinName = dft_sdo_3;  tf =  SO3 ; 
      name_POs [4] = "dft_sdo_4";      // pinName = dft_sdo_4;  tf =  SO4 ; 
      name_POs [5] = "dft_sdo_5";      // pinName = dft_sdo_5;  tf =  SO5 ; 
      name_POs [6] = "dft_sdo_6";      // pinName = dft_sdo_6;  tf =  SO6 ; 
      name_POs [7] = "dft_sdo_7";      // pinName = dft_sdo_7;  tf =  SO7 ; 
      name_POs [8] = "n3104gat";      // pinName = n3104gat; 
      name_POs [9] = "n3105gat";      // pinName = n3105gat; 
      name_POs [10] = "n3106gat";      // pinName = n3106gat; 
      name_POs [11] = "n3107gat";      // pinName = n3107gat; 
      name_POs [12] = "n3108gat";      // pinName = n3108gat; 
      name_POs [13] = "n3109gat";      // pinName = n3109gat; 
      name_POs [14] = "n3110gat";      // pinName = n3110gat; 
      name_POs [15] = "n3111gat";      // pinName = n3111gat; 
      name_POs [16] = "n3112gat";      // pinName = n3112gat; 
      name_POs [17] = "n3113gat";      // pinName = n3113gat; 
      name_POs [18] = "n3114gat";      // pinName = n3114gat; 
      name_POs [19] = "n3115gat";      // pinName = n3115gat; 
      name_POs [20] = "n3116gat";      // pinName = n3116gat; 
      name_POs [21] = "n3117gat";      // pinName = n3117gat; 
      name_POs [22] = "n3118gat";      // pinName = n3118gat; 
      name_POs [23] = "n3119gat";      // pinName = n3119gat; 
      name_POs [24] = "n3120gat";      // pinName = n3120gat; 
      name_POs [25] = "n3121gat";      // pinName = n3121gat; 
      name_POs [26] = "n3122gat";      // pinName = n3122gat; 
      name_POs [27] = "n3123gat";      // pinName = n3123gat; 
      name_POs [28] = "n3124gat";      // pinName = n3124gat; 
      name_POs [29] = "n3125gat";      // pinName = n3125gat; 
      name_POs [30] = "n3126gat";      // pinName = n3126gat; 
      name_POs [31] = "n3127gat";      // pinName = n3127gat; 
      name_POs [32] = "n3128gat";      // pinName = n3128gat; 
      name_POs [33] = "n3129gat";      // pinName = n3129gat; 
      name_POs [34] = "n3130gat";      // pinName = n3130gat; 
      name_POs [35] = "n3131gat";      // pinName = n3131gat; 
      name_POs [36] = "n3132gat";      // pinName = n3132gat; 
      name_POs [37] = "n3133gat";      // pinName = n3133gat; 
      name_POs [38] = "n3134gat";      // pinName = n3134gat; 
      name_POs [39] = "n3135gat";      // pinName = n3135gat; 
      name_POs [40] = "n3136gat";      // pinName = n3136gat; 
      name_POs [41] = "n3137gat";      // pinName = n3137gat; 
      name_POs [42] = "n3138gat";      // pinName = n3138gat; 
      name_POs [43] = "n3139gat";      // pinName = n3139gat; 
      name_POs [44] = "n3140gat";      // pinName = n3140gat; 
      name_POs [45] = "n3141gat";      // pinName = n3141gat; 
      name_POs [46] = "n3142gat";      // pinName = n3142gat; 
      name_POs [47] = "n3143gat";      // pinName = n3143gat; 
      name_POs [48] = "n3144gat";      // pinName = n3144gat; 
      name_POs [49] = "n3145gat";      // pinName = n3145gat; 
      name_POs [50] = "n3146gat";      // pinName = n3146gat; 
      name_POs [51] = "n3147gat";      // pinName = n3147gat; 
      name_POs [52] = "n3148gat";      // pinName = n3148gat; 
      name_POs [53] = "n3149gat";      // pinName = n3149gat; 
      name_POs [54] = "n3150gat";      // pinName = n3150gat; 
      name_POs [55] = "n3151gat";      // pinName = n3151gat; 
      name_POs [56] = "n3152gat";      // pinName = n3152gat; 
      name_POs [57] = "scan_out";      // pinName = scan_out;  tf =  SO  ; 



      if ( $test$plusargs ( "MODUS_DEBUG" ) )  sim_trace = 1'b1; 

      if ( $test$plusargs ( "HEARTBEAT" ) )  sim_heart = 1'b1; 

      if ( $value$plusargs ( "START_RANGE=%s", SOD ) )  sim_range = 1'b0; 

      if ( $value$plusargs ( "END_RANGE=%s", EOD ) ); 

      if ( $value$plusargs ( "miscompare_limit=%0f", miscompare_limit ) ); 

      if ( $test$plusargs ( "FAILSET" ) )  failset = 1'b1; 

      stim_PIs = {47{1'bX}};   
      stim_CIs = 47'b0XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX; 
      meas_POs = {57{1'bX}};   
      stim_CR_1 = {20{1'b0}};   stim_CR_2 = {20{1'b0}};   stim_CR_3 = {20{1'b0}};   stim_CR_4 = {20{1'b0}};   stim_CR_5 = {20{1'b0}};   stim_CR_6 = {20{1'b0}};   stim_CR_7 = {20{1'b0}};   stim_CR_8 = {20{1'b0}};   
      meas_OR_1 = {20{1'bX}};   meas_OR_2 = {20{1'bX}};   meas_OR_3 = {20{1'bX}};   meas_OR_4 = {20{1'bX}};   meas_OR_5 = {20{1'bX}};   meas_OR_6 = {20{1'bX}};   meas_OR_7 = {20{1'bX}};   meas_OR_8 = {20{1'bX}};   

    end  
  endtask  

//***************************************************************************//
//                          FAILSET SETUP PROCEDURE                          //
//***************************************************************************//

  task failset_setup; 
    begin 

      $sformat ( FAILSET, "%0s_FAILSET", DATAFILE ); 
      FAILSETID = $fopen ( FAILSET, "w" ); 
      if ( ! FAILSETID ) 
        $display ( "\nERROR (TVE-951): Failed to open the file: %0s. \n", FAILSET ); 

    end  
  endtask 

//***************************************************************************//
//                           SET UP FOR SIMULATION                           //
//***************************************************************************//

  task sim_vector_file; 
    begin 

      CYCLE = 0; 
      SCANCYCLE = 0; 
      SERIALCYCLE = 0; 
      good_compares = 0; 
      miscompares = 0; 
      measure_current = 0; 
      repeat_depth = 0; 
      repeat_heart = 1000; 


      $display ( "\nINFO (TVE-200): Reading vector file: %0s ", DATAFILE ); 

      start_of_current_line = $ftell ( DATAID ); 
      line_number = 1; 
      rc_read = $fscanf ( DATAID, "%d", CMD ); 
      while ( rc_read > 0 ) begin 

        cmd_code; 

        if ( rc_read > 0 )  begin 
          if ( sim_range )  begin 
            if (( miscompare_limit > 0 ) & ( miscompares > miscompare_limit ))  begin 
              sim_range = 1'b0; 
              $display ( "\nINFO (TVE-207): The miscompare limit (+miscompare_limit) of %0.0f has been reached. ", miscompare_limit ); 
            end  
            if ( EOD == pattern )  begin 
              sim_range = 1'b0; 
            end  
          end  
          start_of_current_line = $ftell ( DATAID ); 
          rc_read = $fscanf ( DATAID, "%d", CMD ); 
          if ( rc_read <= 0 )  begin 
            rc_read = $fgets ( COMMENT, DATAID ); 
            if ( rc_read > 0 )  bad_cmd_code; 
            else  line_number = 0; 
          end  
        end  
      end  

      if ( line_number == 0 )  begin
        $display ( "\nINFO (TVE-201): Simulation complete on vector file: %0s ", DATAFILE ); 
        $display ( "\nINFO (TVE-206): The number of good comparing vectors for the file just completed is %0.0f ", good_compares ); 
        $display ( "\nINFO (TVE-205): The number of miscomparing vectors for the file just completed is %0.0f \n", miscompares ); 
      end  

      $fclose ( DATAID ); 

      total_good_compares = total_good_compares + good_compares; 

      total_miscompares = total_miscompares + miscompares; 

    end  
  endtask  

//***************************************************************************//
//                           DEFINE TEST PROCEDURE                           //
//***************************************************************************//

  task test_cycle; 
    begin 

      CYCLE = CYCLE + 1; 
      SERIALCYCLE = SERIALCYCLE + 1; 
     #0.000000;        // 0.000000 ns;  From the start of the cycle.
      part_PIs [2] = stim_PIs [2];      // pinName = GND; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [3] = stim_PIs [3];      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [4] = stim_PIs [4];      // pinName = VDD; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [5] = stim_PIs [5];      // pinName = dft_sdi_1;  tf =  SI1 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [6] = stim_PIs [6];      // pinName = dft_sdi_2;  tf =  SI2 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [7] = stim_PIs [7];      // pinName = dft_sdi_3;  tf =  SI3 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [8] = stim_PIs [8];      // pinName = dft_sdi_4;  tf =  SI4 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [9] = stim_PIs [9];      // pinName = dft_sdi_5;  tf =  SI5 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [10] = stim_PIs [10];      // pinName = dft_sdi_6;  tf =  SI6 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [11] = stim_PIs [11];      // pinName = dft_sdi_7;  tf =  SI7 ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [12] = stim_PIs [12];      // pinName = n3065gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [13] = stim_PIs [13];      // pinName = n3066gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [14] = stim_PIs [14];      // pinName = n3067gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [15] = stim_PIs [15];      // pinName = n3068gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [16] = stim_PIs [16];      // pinName = n3069gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [17] = stim_PIs [17];      // pinName = n3070gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [18] = stim_PIs [18];      // pinName = n3071gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [19] = stim_PIs [19];      // pinName = n3072gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [20] = stim_PIs [20];      // pinName = n3073gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [21] = stim_PIs [21];      // pinName = n3074gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [22] = stim_PIs [22];      // pinName = n3075gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [23] = stim_PIs [23];      // pinName = n3076gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [24] = stim_PIs [24];      // pinName = n3077gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [25] = stim_PIs [25];      // pinName = n3078gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [26] = stim_PIs [26];      // pinName = n3079gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [27] = stim_PIs [27];      // pinName = n3080gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [28] = stim_PIs [28];      // pinName = n3081gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [29] = stim_PIs [29];      // pinName = n3082gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [30] = stim_PIs [30];      // pinName = n3083gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [31] = stim_PIs [31];      // pinName = n3084gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [32] = stim_PIs [32];      // pinName = n3085gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [33] = stim_PIs [33];      // pinName = n3086gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [34] = stim_PIs [34];      // pinName = n3087gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [35] = stim_PIs [35];      // pinName = n3088gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [36] = stim_PIs [36];      // pinName = n3089gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [37] = stim_PIs [37];      // pinName = n3090gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [38] = stim_PIs [38];      // pinName = n3091gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [39] = stim_PIs [39];      // pinName = n3092gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [40] = stim_PIs [40];      // pinName = n3093gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [41] = stim_PIs [41];      // pinName = n3094gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [42] = stim_PIs [42];      // pinName = n3095gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [43] = stim_PIs [43];      // pinName = n3097gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [44] = stim_PIs [44];      // pinName = n3098gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [45] = stim_PIs [45];      // pinName = n3099gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [46] = stim_PIs [46];      // pinName = n3100gat; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [47] = stim_PIs [47];      // pinName = scan_in;  tf =  SI  ; testOffset = 0.000000;  scanOffset = 0.000000;  
     #8.000000;        // 8.000000 ns;  From the start of the cycle.
      part_PIs [1] = stim_PIs [1];      // pinName = CK;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #8.000000;        // 16.000000 ns;  From the start of the cycle.
      part_PIs [1] = stim_CIs [1];      // pinName = CK;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #56.000000;        // 72.000000 ns;  From the start of the cycle.

      for ( POnum = 1; POnum <= 57; POnum = POnum + 1 ) begin 
        if (( part_POs [ POnum ] !== meas_POs [ POnum ] ) & ( meas_POs [ POnum ] !== 1'bX )) begin 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-650): PO miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   On PO: %0s   ", meas_POs [ POnum ], part_POs [ POnum ], name_POs [ POnum ] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [ POnum ], PATTERN, -1, part_POs [ POnum ] ); 
          end  
        end  
        else if ( meas_POs [ POnum ] !== 1'bX )  good_compares = good_compares + 1; 
      end  
     #8.000000;        // 80.000000 ns;  From the start of the cycle.
      meas_POs = {57{1'bX}}; 

    end  
  endtask  

//***************************************************************************//
//                       DEFINE SCAN PRECOND PROCEDURE                       //
//***************************************************************************//

  task Scan_Preconditioning_Sequence_TM_1_SEQ_1_SOP_1; 
    begin 

      PROCESSNAME = "SCAN PRECONDITIONING (Scan_Preconditioning_Sequence)";
      stim_PIs [3] = 1'b1;      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  

      test_cycle; 
      PROCESSNAME = "";
      PROCESSNAME = "";

    end  
  endtask  

//***************************************************************************//
//                      DEFINE SCAN SEQUENCE PROCEDURE                       //
//***************************************************************************//

  task Scan_Sequence_TM_1_SEQ_2_SOP_1; 
    begin 

      PROCESSNAME = "SCAN SEQUENCE (Scan_Sequence)";
      START = 0; 
      for ( SCANCYCLE = 1; SCANCYCLE <= MAX; SCANCYCLE = SCANCYCLE + 1 ) begin 
        CYCLE = CYCLE + 1; 
        SERIALCYCLE = SERIALCYCLE + 1; 
     #0.000000;        // 0.000000 ns;  From the start of the cycle.
        part_PIs [47] = stim_CR_1 [ 0 + SCANCYCLE ];      // pinName = scan_in;  tf =  SI  ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [5] = stim_CR_2 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_1;  tf =  SI1 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [6] = stim_CR_3 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_2;  tf =  SI2 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [7] = stim_CR_4 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_3;  tf =  SI3 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [8] = stim_CR_5 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_4;  tf =  SI4 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [9] = stim_CR_6 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_5;  tf =  SI5 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [10] = stim_CR_7 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_6;  tf =  SI6 ; testOffset = 0.000000;  scanOffset = 0.000000;  
        part_PIs [11] = stim_CR_8 [ 0 + SCANCYCLE ];      // pinName = dft_sdi_7;  tf =  SI7 ; testOffset = 0.000000;  scanOffset = 0.000000;  
     #8.000000;        // 8.000000 ns;  From the start of the cycle.

        if (( part_POs [57] !== meas_OR_1 [ 0 + SCANCYCLE ] ) & ( meas_OR_1 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = scan_out;  tf =  SO  ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 1;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_1 [ 0 + SCANCYCLE ], part_POs [57], SCANCYCLE, name_POs [57] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [57], PATTERN, SCANCYCLE, part_POs [57] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_1 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [1] !== meas_OR_2 [ 0 + SCANCYCLE ] ) & ( meas_OR_2 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_1;  tf =  SO1 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 2;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_2 [ 0 + SCANCYCLE ], part_POs [1], SCANCYCLE, name_POs [1] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [1], PATTERN, SCANCYCLE, part_POs [1] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_2 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [2] !== meas_OR_3 [ 0 + SCANCYCLE ] ) & ( meas_OR_3 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_2;  tf =  SO2 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 3;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_3 [ 0 + SCANCYCLE ], part_POs [2], SCANCYCLE, name_POs [2] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [2], PATTERN, SCANCYCLE, part_POs [2] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_3 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [3] !== meas_OR_4 [ 0 + SCANCYCLE ] ) & ( meas_OR_4 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_3;  tf =  SO3 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 4;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_4 [ 0 + SCANCYCLE ], part_POs [3], SCANCYCLE, name_POs [3] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [3], PATTERN, SCANCYCLE, part_POs [3] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_4 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [4] !== meas_OR_5 [ 0 + SCANCYCLE ] ) & ( meas_OR_5 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_4;  tf =  SO4 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 5;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_5 [ 0 + SCANCYCLE ], part_POs [4], SCANCYCLE, name_POs [4] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [4], PATTERN, SCANCYCLE, part_POs [4] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_5 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [5] !== meas_OR_6 [ 0 + SCANCYCLE ] ) & ( meas_OR_6 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_5;  tf =  SO5 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 6;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_6 [ 0 + SCANCYCLE ], part_POs [5], SCANCYCLE, name_POs [5] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [5], PATTERN, SCANCYCLE, part_POs [5] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_6 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [6] !== meas_OR_7 [ 0 + SCANCYCLE ] ) & ( meas_OR_7 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_6;  tf =  SO6 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 7;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_7 [ 0 + SCANCYCLE ], part_POs [6], SCANCYCLE, name_POs [6] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [6], PATTERN, SCANCYCLE, part_POs [6] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_7 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 

        if (( part_POs [7] !== meas_OR_8 [ 0 + SCANCYCLE ] ) & ( meas_OR_8 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = dft_sdo_7;  tf =  SO7 ; 
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Serial scan miscompare at pattern: %0s at Time: %0t ", PATTERN, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 8;   Measured on Scan Cycle: %0d   Measured at SO: %0s   ", meas_OR_8 [ 0 + SCANCYCLE ], part_POs [7], SCANCYCLE, name_POs [7] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "s5378", name_POs [7], PATTERN, SCANCYCLE, part_POs [7] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_8 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 
     #8.000000;        // 16.000000 ns;  From the start of the cycle.
        part_PIs [1] = 1'b1;      // pinName = CK;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #8.000000;        // 24.000000 ns;  From the start of the cycle.
        part_PIs [1] = 1'b0;      // pinName = CK;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #56.000000;        // 80.000000 ns;  From the start of the cycle.
      end  
      meas_OR_1 = {20{1'bX}};   meas_OR_2 = {20{1'bX}};   meas_OR_3 = {20{1'bX}};   meas_OR_4 = {20{1'bX}};   meas_OR_5 = {20{1'bX}};   meas_OR_6 = {20{1'bX}};   meas_OR_7 = {20{1'bX}};   meas_OR_8 = {20{1'bX}};   
      stim_CR_1 = {20{1'b0}};   stim_CR_2 = {20{1'b0}};   stim_CR_3 = {20{1'b0}};   stim_CR_4 = {20{1'b0}};   stim_CR_5 = {20{1'b0}};   stim_CR_6 = {20{1'b0}};   stim_CR_7 = {20{1'b0}};   stim_CR_8 = {20{1'b0}};   
      stim_PIs = part_PIs; 
      SCANCYCLE = 0; 
      NUM_SHIFTS = 0; 
      PROCESSNAME = "";

    end  
  endtask  

//***************************************************************************//
//                 READ COMMANDS AND DATA AND RUN SIMULATION                 //
//***************************************************************************//

  task cmd_code; 
    begin 

      if ( sim_trace )  $display ( "\nCommand code:  %0d ", CMD ); 

      case ( CMD ) 

        000: begin 
          rc_read = 0;  // This will stop execution 
          line_number = line_number + 1; 
        end  

        100: begin 
          rc_read = $fgets ( COMMENT, DATAID ); 
          if ( rc_read > 0 )  begin 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
          end  
          line_number = line_number + 1; 
        end  

        104: begin 
          rc_read = $fgets ( PROCESSNAME, DATAID ); 
          if ( rc_read > 0 )  begin 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, PROCESSNAME ); 
          end  
          line_number = line_number + 1; 
        end  

        110: begin 
          rc_read = $fgets ( COMMENT, DATAID ); 
          if ( rc_read > 0 )  begin 
            $display ( "\n %0s ", COMMENT ); 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
          end  
          line_number = line_number + 1; 
        end  

        200: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", stim_PIs [1:47] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        201: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", stim_CIs [1:47] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        202: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", meas_POs [1:57] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        203: begin 
          rc_read = $fscanf ( DATAID, "%b", global_term ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        300: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SCANNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SCANNUM ) 

                    1: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_1 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    2: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_2 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    3: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_3 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    4: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_4 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    5: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_5 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    6: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_6 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    7: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_7 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    8: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_8 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                  endcase  
                end  
              end  

            endcase  
          end  
        end  

        301: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SCANNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SCANNUM ) 

                    1: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_1 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    2: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_2 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    3: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_3 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    4: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_4 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    5: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_5 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    6: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_6 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    7: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_7 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                    8: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_8 [1:20] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                  endcase  
                end  
              end  

            endcase  
          end  
        end  

        400: begin 
          if ( sim_range )  test_cycle; 
          line_number = line_number + 1; 
        end  

        500: begin 
          repeat_depth = repeat_depth + 1; 
          rc_read = $fscanf ( DATAID, "%d", num_repeats [repeat_depth] ); 
          if ( rc_read > 0 )  begin 
            start_of_repeat[repeat_depth] = $ftell ( DATAID ); 
          end  
          else  bad_cmd_code; 
          if ((sim_range & sim_heart) && repeat_heart) 
            $display ( "\nINFO (TVE-202): Simulating pattern %0s at Time %0t.  Start of %0d cycles of a repeat loop.", pattern, $time, num_repeats [repeat_depth] ); 
          line_number = line_number + 1; 
        end  

        501: begin 
          num_repeats [repeat_depth] = num_repeats [repeat_depth] - 1; 
          if ( num_repeats [repeat_depth] )  begin 
            if ((sim_range & sim_heart) && repeat_heart && (num_repeats [repeat_depth] % repeat_heart == 0 )) 
              $display ( "\nINFO (TVE-202): Simulating pattern %0s at Time %0t.  Number of cycles remaining in this repeat loop is %0d.", pattern, $time, num_repeats [repeat_depth] ); 
            rc_read = $fseek ( DATAID, start_of_repeat [repeat_depth], 0 ); 
            rc_read = 1; 
            fseek_offset = $ftell ( DATAID ); 
            if ( fseek_offset != start_of_repeat [repeat_depth] )  begin 
              $display ( "\nERROR (TVE-956): An ncsim limitation in the fseek routine has been reached.  The size of the Verilog Data file is so big that it can not support branching using fseek in ncsim.  Any branching after 2147483647 (0x7fffffff) bytes of data will not run correctly under ncsim.  It is recommended that you break up the Verilog Data file using the keyword maxvectorsperfile.  The Verilog Data file:  %0s  \n", DATAFILE ); 
              rc_read = 0;  // This will stop execution 
            end  
          end  
          else  repeat_depth = repeat_depth - 1; 
          line_number = line_number + 1; 
        end  

        600: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SEQNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SEQNUM ) 

                    1: begin 
                      rc_read = $fscanf ( DATAID, "%d", MAX ); 
                      if ( rc_read > 0 )  begin 
                        if ( sim_range )  Scan_Preconditioning_Sequence_TM_1_SEQ_1_SOP_1; 
                      end  
                      else  bad_cmd_code; 
                      line_number = line_number + 1; 
                    end  

                    2: begin 
                      rc_read = $fscanf ( DATAID, "%d", MAX ); 
                      if ( rc_read > 0 )  begin 
                        if ( sim_range )  Scan_Sequence_TM_1_SEQ_2_SOP_1; 
                      end  
                      else  bad_cmd_code; 
                      line_number = line_number + 1; 
                    end  

                  endcase  
                end  
              end 

            endcase  
          end  
        end  

        900: begin 
          rc_read = $fscanf ( DATAID, "%s", pattern ); 
          if ( rc_read > 0 )  begin 
            if ( SOD == pattern )  begin 
              sim_range = 1'b1; 
            end  
            if (( CMD == 900 ) & sim_range & sim_heart )  $display ( "\nINFO (TVE-202): Simulating pattern %0s at Time %0t. ", pattern, $time ); 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        901: begin 
          rc_read = $fscanf ( DATAID, "%s", PATTERN ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        903: begin 
          measure_current = measure_current + 1; 
          line_number = line_number + 1; 
        end  

        904: begin 
          rc_read = $fscanf ( DATAID, "%s", eventID ); 
          if ( rc_read > 0 )  begin 
            `ifdef MISCOMPAREDEBUG 
              if ( diag_debug ) begin 
                $processSimulationDebugFile ( DIAG_DEBUG_FILE, "s5378_inst", eventID ); 
              end 
            `endif 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        905: begin 
          rc_read = $fscanf ( DATAID, "%s", eventID ); 
          if ( rc_read > 0 )  begin 
            `ifdef MISCOMPAREDEBUG 
              if ( diag_debug ) begin 
                $processSimulationDebugFile ( DIAG_DEBUG_FILE, "s5378_inst", eventID ); 
              end 
            `endif 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  


        default: begin 
          bad_cmd_code; 
          rc_read = 0;  // This will stop execution 
          line_number = line_number + 1; 
        end  

      endcase  

    end  
  endtask  

//***************************************************************************//
//                          PRINT BAD CMD CODE DATA                          //
//***************************************************************************//

  task bad_cmd_code; 
    begin 

      $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
      start_of_current_line = $ftell ( DATAID ); 
      rc_read = $fgets ( COMMENT, DATAID ); 
      $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
      rc_read = 0;  // This will stop execution 

    end  
  endtask  

  endmodule 
