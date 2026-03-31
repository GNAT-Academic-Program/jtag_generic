with Jtag_Control;
with Jtag_Data;

package body Jtag_Interface is

   package Control is new Jtag_Control
     (Device           => Device,
      Driver_Drive_TMS => Driver_Drive_TMS,
      Driver_TCK_High  => Driver_TCK_High,
      Driver_TCK_Low   => Driver_TCK_Low,
      Driver_Get_State => Driver_Get_State,
      Driver_Set_State => Driver_Set_State);

   package Data is new Jtag_Data
     (Device           => Device,
      Driver_Drive_TMS => Driver_Drive_TMS,
      Driver_Drive_TDI => Driver_Drive_TDI,
      Driver_Read_TDO  => Driver_Read_TDO,
      Driver_TCK_High  => Driver_TCK_High,
      Driver_TCK_Low   => Driver_TCK_Low, 
      Driver_Set_State => Driver_Set_State);

   procedure Init (Dev : in out Device) is
   begin
      Driver_Init (Dev);
      Control.Reset (Dev);
   end Init;

   procedure Start (Dev : in out Device) is
   begin
      Driver_Start (Dev);
   end Start;

   procedure Stop (Dev : in out Device) is
   begin
      Driver_Stop (Dev);
   end Stop;

   procedure Reset (Dev : in out Device) is
   begin
      Control.Reset (Dev);
   end Reset;

   procedure Move_To (Dev : in out Device; Target : Tap_State) is
   begin
      Control.Move_To (Dev, Target);
   end Move_To;

   function Current_State (Dev : Device) return Tap_State is
   begin
      return Control.Current_State (Dev);
   end Current_State;

   procedure Run_Test_Idle (Dev : in out Device; Cycles : Positive := 1) is
   begin
      Control.Move_To (Dev, Jtag_Types.Run_Test_Idle);
      for I in 1 .. Cycles loop
         Driver_TCK_High (Dev);
         Driver_TCK_Low (Dev);
      end loop;
   end Run_Test_Idle;

   procedure Scan_IR
     (Dev : in out Device; Input : Bit_Array; Output : out Bit_Array) is
   begin
      if Input'Length /= Output'Length then
         raise JTAG_Error with "Scan_IR: Input and Output length mismatch";
      end if;
      Control.Move_To (Dev, Jtag_Types.Shift_IR);
      Data.Shift_IR (Dev, Input, Output);
      Control.Move_To (Dev, Jtag_Types.Run_Test_Idle);
   end Scan_IR;

   procedure Write_IR (Dev : in out Device; Input : Bit_Array) is
      Discard : Bit_Array (Input'Range);
   begin
      Scan_IR (Dev, Input, Discard);
   end Write_IR;

   procedure Scan_DR
     (Dev : in out Device; Input : Bit_Array; Output : out Bit_Array) is
   begin
      if Input'Length /= Output'Length then
         raise JTAG_Error with "Scan_DR: Input and Output length mismatch";
      end if;
      Control.Move_To (Dev, Jtag_Types.Shift_DR);
      Data.Shift_DR (Dev, Input, Output);
      Control.Move_To (Dev, Jtag_Types.Run_Test_Idle);
   end Scan_DR;

   procedure Write_DR (Dev : in out Device; Input : Bit_Array) is
      Discard : Bit_Array (Input'Range);
   begin
      Scan_DR (Dev, Input, Discard);
   end Write_DR;

   procedure Read_DR (Dev : in out Device; Output : out Bit_Array) is
      Zeros : constant Bit_Array (Output'Range) := (others => 0);
   begin
      Scan_DR (Dev, Zeros, Output);
   end Read_DR;

end Jtag_Interface;