with Jtag_Types; use Jtag_Types;

package body Jtag_Control is

   type Path_Info is record
      Length : Natural range 0 .. 8;
      Bits   : Jtag_Types.Bit_Array (0 .. 7);
   end record;

   Transitions : constant array (Jtag_Types.Tap_State, Jtag_Types.Tap_State) of Path_Info := (
      Test_Logic_Reset => (
         Test_Logic_Reset => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 4, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 4, Bits => (0, 1, 0, 1, 0, 0, 0, 0)),
         Pause_DR         => (Length => 5, Bits => (0, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 6, Bits => (0, 1, 0, 1, 0, 1, 0, 0)),
         Update_DR        => (Length => 5, Bits => (0, 1, 0, 1, 1, 0, 0, 0)),
         Select_IR_Scan   => (Length => 3, Bits => (0, 1, 1, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 4, Bits => (0, 1, 1, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 5, Bits => (0, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 5, Bits => (0, 1, 1, 0, 1, 0, 0, 0)),
         Pause_IR         => (Length => 6, Bits => (0, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_IR         => (Length => 7, Bits => (0, 1, 1, 0, 1, 0, 1, 0)),
         Update_IR        => (Length => 6, Bits => (0, 1, 1, 0, 1, 1, 0, 0))
      ),
      Run_Test_Idle => (
         Test_Logic_Reset => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 3, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 4, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 5, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Update_DR        => (Length => 4, Bits => (1, 0, 1, 1, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 4, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 4, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Pause_IR         => (Length => 5, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 6, Bits => (1, 1, 0, 1, 0, 1, 0, 0)),
         Update_IR        => (Length => 5, Bits => (1, 1, 0, 1, 1, 0, 0, 0))
      ),
      Select_DR_Scan => (
         Test_Logic_Reset => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 2, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 4, Bits => (0, 1, 0, 1, 0, 0, 0, 0)),
         Update_DR        => (Length => 3, Bits => (0, 1, 1, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 3, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 4, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 5, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Update_IR        => (Length => 4, Bits => (1, 0, 1, 1, 0, 0, 0, 0))
      ),
      Capture_DR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Update_DR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 5, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Shift_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Pause_IR         => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Exit2_IR         => (Length => 8, Bits => (1, 1, 1, 1, 0, 1, 0, 1)),
         Update_IR        => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 1, 0))
      ),
      Shift_DR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Update_DR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 5, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Shift_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Pause_IR         => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Exit2_IR         => (Length => 8, Bits => (1, 1, 1, 1, 0, 1, 0, 1)),
         Update_IR        => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 1, 0))
      ),
      Exit1_DR => (
         Test_Logic_Reset => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Update_DR        => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 5, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 5, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Pause_IR         => (Length => 6, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_IR         => (Length => 7, Bits => (1, 1, 1, 0, 1, 0, 1, 0)),
         Update_IR        => (Length => 6, Bits => (1, 1, 1, 0, 1, 1, 0, 0))
      ),
      Pause_DR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Update_DR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 5, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Shift_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 6, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Pause_IR         => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 0, 0)),
         Exit2_IR         => (Length => 8, Bits => (1, 1, 1, 1, 0, 1, 0, 1)),
         Update_IR        => (Length => 7, Bits => (1, 1, 1, 1, 0, 1, 1, 0))
      ),
      Exit2_DR => (
         Test_Logic_Reset => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Update_DR        => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 5, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 5, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Pause_IR         => (Length => 6, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_IR         => (Length => 7, Bits => (1, 1, 1, 0, 1, 0, 1, 0)),
         Update_IR        => (Length => 6, Bits => (1, 1, 1, 0, 1, 1, 0, 0))
      ),
      Update_DR => (
         Test_Logic_Reset => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 3, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 4, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 5, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Update_DR        => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 4, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 4, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Pause_IR         => (Length => 5, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 6, Bits => (1, 1, 0, 1, 0, 1, 0, 0)),
         Update_IR        => (Length => 5, Bits => (1, 1, 0, 1, 1, 0, 0, 0))
      ),
      Select_IR_Scan => (
         Test_Logic_Reset => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 5, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 5, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Pause_DR         => (Length => 6, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Exit2_DR         => (Length => 7, Bits => (1, 0, 1, 0, 1, 0, 1, 0)),
         Update_DR        => (Length => 6, Bits => (1, 0, 1, 0, 1, 1, 0, 0)),
         Select_IR_Scan   => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 2, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 4, Bits => (0, 1, 0, 1, 0, 0, 0, 0)),
         Update_IR        => (Length => 3, Bits => (0, 1, 1, 0, 0, 0, 0, 0))
      ),
      Capture_IR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 5, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 5, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Pause_DR         => (Length => 6, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_DR         => (Length => 7, Bits => (1, 1, 1, 0, 1, 0, 1, 0)),
         Update_DR        => (Length => 6, Bits => (1, 1, 1, 0, 1, 1, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Update_IR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0))
      ),
      Shift_IR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 5, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 5, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Pause_DR         => (Length => 6, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_DR         => (Length => 7, Bits => (1, 1, 1, 0, 1, 0, 1, 0)),
         Update_DR        => (Length => 6, Bits => (1, 1, 1, 0, 1, 1, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 5, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Shift_IR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Update_IR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0))
      ),
      Exit1_IR => (
         Test_Logic_Reset => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 4, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 4, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Pause_DR         => (Length => 5, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 6, Bits => (1, 1, 0, 1, 0, 1, 0, 0)),
         Update_DR        => (Length => 5, Bits => (1, 1, 0, 1, 1, 0, 0, 0)),
         Select_IR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Update_IR        => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0))
      ),
      Pause_IR => (
         Test_Logic_Reset => (Length => 5, Bits => (1, 1, 1, 1, 1, 0, 0, 0)),
         Run_Test_Idle    => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 5, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 5, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Pause_DR         => (Length => 6, Bits => (1, 1, 1, 0, 1, 0, 0, 0)),
         Exit2_DR         => (Length => 7, Bits => (1, 1, 1, 0, 1, 0, 1, 0)),
         Update_DR        => (Length => 6, Bits => (1, 1, 1, 0, 1, 1, 0, 0)),
         Select_IR_Scan   => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Capture_IR       => (Length => 5, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Shift_IR         => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Update_IR        => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0))
      ),
      Exit2_IR => (
         Test_Logic_Reset => (Length => 4, Bits => (1, 1, 1, 1, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 4, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 4, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Pause_DR         => (Length => 5, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 6, Bits => (1, 1, 0, 1, 0, 1, 0, 0)),
         Update_DR        => (Length => 5, Bits => (1, 1, 0, 1, 1, 0, 0, 0)),
         Select_IR_Scan   => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 4, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 2, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Pause_IR         => (Length => 3, Bits => (0, 1, 0, 0, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Update_IR        => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0))
      ),
      Update_IR => (
         Test_Logic_Reset => (Length => 3, Bits => (1, 1, 1, 0, 0, 0, 0, 0)),
         Run_Test_Idle    => (Length => 1, Bits => (0, 0, 0, 0, 0, 0, 0, 0)),
         Select_DR_Scan   => (Length => 1, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Capture_DR       => (Length => 2, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Shift_DR         => (Length => 3, Bits => (1, 0, 0, 0, 0, 0, 0, 0)),
         Exit1_DR         => (Length => 3, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Pause_DR         => (Length => 4, Bits => (1, 0, 1, 0, 0, 0, 0, 0)),
         Exit2_DR         => (Length => 5, Bits => (1, 0, 1, 0, 1, 0, 0, 0)),
         Update_DR        => (Length => 4, Bits => (1, 0, 1, 1, 0, 0, 0, 0)),
         Select_IR_Scan   => (Length => 2, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Capture_IR       => (Length => 3, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Shift_IR         => (Length => 4, Bits => (1, 1, 0, 0, 0, 0, 0, 0)),
         Exit1_IR         => (Length => 4, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Pause_IR         => (Length => 5, Bits => (1, 1, 0, 1, 0, 0, 0, 0)),
         Exit2_IR         => (Length => 6, Bits => (1, 1, 0, 1, 0, 1, 0, 0)),
         Update_IR        => (Length => 0, Bits => (0, 0, 0, 0, 0, 0, 0, 0))
      )
   );

   procedure Reset (Dev : in out Device) is
   begin
      --  Five TMS=1 pulses reach Test_Logic_Reset from any state.
      --  We do not consult Driver_Get_State — the entire point of Reset
      --  is recovery from an unknown or corrupted state.
      for I in 1 .. 5 loop
         Driver_Drive_TMS (Dev, 1);
         Driver_TCK_High (Dev);
         Driver_TCK_Low (Dev);
      end loop;
      Driver_Set_State (Dev, Jtag_Types.Test_Logic_Reset);
   end Reset;

   procedure Move_To (Dev    : in out Device;
                      Target : in     Jtag_Types.Tap_State) is
      P : constant Path_Info :=
            Transitions (Driver_Get_State (Dev), Target);
   begin
      for I in 0 .. P.Length - 1 loop
         Driver_Drive_TMS (Dev, P.Bits (I));
         Driver_TCK_High (Dev);
         Driver_TCK_Low (Dev);
      end loop;
      if P.Length > 0 then
         Driver_Set_State (Dev, Target);
      end if;
   end Move_To;

   function Current_State (Dev : Device) return Jtag_Types.Tap_State is
   begin
      return Driver_Get_State (Dev);
   end Current_State;

end Jtag_Control;