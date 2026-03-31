with MT;
with Jtag_Types;

generic
   type Device is limited private;
   with procedure Driver_Drive_TMS (Dev : in out Device; B : MT.Bit);
   with procedure Driver_Drive_TDI (Dev : in out Device; B : MT.Bit);
   with function  Driver_Read_TDO  (Dev :        Device) return MT.Bit;
   with procedure Driver_TCK_High  (Dev : in out Device);
   with procedure Driver_TCK_Low   (Dev : in out Device);
   with procedure Driver_Set_State (Dev : in out Device;
                                    S   : in     Jtag_Types.Tap_State);
package Jtag_Data is

   procedure Shift_DR
     (Dev    : in out Device;
      Input  : in     Jtag_Types.Bit_Array;
      Output : out    Jtag_Types.Bit_Array);

   procedure Shift_IR
     (Dev    : in out Device;
      Input  : in     Jtag_Types.Bit_Array;
      Output : out    Jtag_Types.Bit_Array);

end Jtag_Data;