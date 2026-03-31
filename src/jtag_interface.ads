with MT;
with Jtag_Types; use Jtag_Types;

generic
   type Device is limited private;

   with procedure Driver_Drive_TMS (Dev : in out Device; B : MT.Bit);
   with procedure Driver_Drive_TDI (Dev : in out Device; B : MT.Bit);
   with function  Driver_Read_TDO  (Dev :        Device) return MT.Bit;
   with procedure Driver_TCK_High  (Dev : in out Device);
   with procedure Driver_TCK_Low   (Dev : in out Device);

   with procedure Driver_Init  (Dev : in out Device);
   with procedure Driver_Start (Dev : in out Device);
   with procedure Driver_Stop  (Dev : in out Device);

   with function  Driver_Get_State (Dev :        Device) return Tap_State;
   with procedure Driver_Set_State (Dev : in out Device; S : Tap_State);

package Jtag_Interface is

   procedure Init (Dev : in out Device);
   
   procedure Start (Dev : in out Device);

   procedure Stop (Dev : in out Device);

   procedure Reset (Dev : in out Device);

   procedure Move_To (Dev    : in out Device;
                      Target : in     Tap_State);

   function Current_State
     (Dev : Device) return Tap_State;

   procedure Run_Test_Idle
     (Dev    : in out Device;
      Cycles : in     Positive := 1);

   procedure Scan_IR
     (Dev    : in out Device;
      Input  : in     Bit_Array;
      Output : out    Bit_Array);

   procedure Write_IR
     (Dev   : in out Device;
      Input : in     Bit_Array);

   procedure Scan_DR
     (Dev    : in out Device;
      Input  : in     Bit_Array;
      Output : out    Bit_Array);

   procedure Write_DR
     (Dev   : in out Device;
      Input : in     Bit_Array);

   procedure Read_DR
     (Dev    : in out Device;
      Output : out    Bit_Array);

end Jtag_Interface;