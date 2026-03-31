with MT;

package Jtag_Types is

   JTAG_Error       : exception;  -- illegal state transition, null bit array
   JTAG_Unsupported : exception;  -- feature the driver doesn't implement
   JTAG_Timeout     : exception;  -- target not responding
   JTAG_Chain_Error : exception;  -- TDO never came back, chain broken

   type Bit_Array is array (Natural range <>) of MT.Bit;

   type Tap_State is (
      Test_Logic_Reset,
      Run_Test_Idle,
      Select_DR_Scan,
      Capture_DR,
      Shift_DR,
      Exit1_DR,
      Pause_DR,
      Exit2_DR,
      Update_DR,
      Select_IR_Scan,
      Capture_IR,
      Shift_IR,
      Exit1_IR,
      Pause_IR,
      Exit2_IR,
      Update_IR
   );

   for Tap_State use (
      Test_Logic_Reset => 0,
      Run_Test_Idle    => 1,
      Select_DR_Scan   => 2,
      Capture_DR       => 3,
      Shift_DR         => 4,
      Exit1_DR         => 5,
      Pause_DR         => 6,
      Exit2_DR         => 7,
      Update_DR        => 8,
      Select_IR_Scan   => 9,
      Capture_IR       => 10,
      Shift_IR         => 11,
      Exit1_IR         => 12,
      Pause_IR         => 13,
      Exit2_IR         => 14,
      Update_IR        => 15
   );

end Jtag_Types;