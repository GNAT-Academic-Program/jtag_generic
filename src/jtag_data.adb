with Jtag_Types; use Jtag_Types;

package body Jtag_Data is

   --  Both Shift_DR and Shift_IR follow identical electrical behaviour:
   --  clock TDI in, sample TDO out, one bit per TCK pulse.
   --  The TAP state (Shift_DR vs Shift_IR) is the caller's responsibility.
   --  This package is pure bit mechanics.
   --
   --  Bit ordering: LSB first, matching the JTAG standard.
   --  Input(Input'First) is the first bit clocked in.
   --  Output(Output'First) captures the first bit clocked out.
   --
   --  Constraint: Input'Length must equal Output'Length.
   --  Raises Jtag_Types.Jtag_Error if violated.

   procedure Shift (Dev        : in out Device;
                    Input      : in     Jtag_Types.Bit_Array;
                    Output     : out    Jtag_Types.Bit_Array;
                    Exit_State : in     Jtag_Types.Tap_State) is
   begin
      if Input'Length /= Output'Length then
         raise Jtag_Types.Jtag_Error with
         "Jtag_Data.Shift: Input'Length /= Output'Length ("
         & Integer'Image (Input'Length)
         & " vs"
         & Integer'Image (Output'Length)
         & ")";
      end if;

      for I in 0 .. Input'Length - 1 loop
         if I = Input'Length - 1 then
            Driver_Drive_TMS (Dev, 1);
         else
            Driver_Drive_TMS (Dev, 0);
         end if;
         Driver_Drive_TDI (Dev, Input (Input'First + I));
         Driver_TCK_High (Dev);
         Output (Output'First + I) := Driver_Read_TDO (Dev);
         Driver_TCK_Low (Dev);
      end loop;

      Driver_Set_State (Dev, Exit_State);
   end Shift;

   procedure Shift_DR
     (Dev    : in out Device;
      Input  : in     Jtag_Types.Bit_Array;
      Output : out    Jtag_Types.Bit_Array) is
   begin
      Shift (Dev, Input, Output, Jtag_Types.Exit1_DR);
   end Shift_DR;

   procedure Shift_IR
     (Dev    : in out Device;
      Input  : in     Jtag_Types.Bit_Array;
      Output : out    Jtag_Types.Bit_Array) is
   begin
      Shift (Dev, Input, Output, Jtag_Types.Exit1_IR);
   end Shift_IR;

end Jtag_Data;