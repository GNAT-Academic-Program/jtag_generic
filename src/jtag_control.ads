with MT;
with Jtag_Types;

generic
   type Device is limited private;
   with procedure Driver_Drive_TMS (Dev : in out Device; B : MT.Bit);
   with procedure Driver_TCK_High (Dev : in out Device);
   with procedure Driver_TCK_Low (Dev : in out Device);
   with function  Driver_Get_State (Dev :        Device)
                                    return Jtag_Types.Tap_State;
   with procedure Driver_Set_State (Dev : in out Device;
                                    S   : in     Jtag_Types.Tap_State);
   --  Driver_Get_State / Driver_Set_State are the only coupling between
   --  the library's state machine logic and the concrete device's storage.
   --  A bit-bang driver stores S in a record field.
   --  A hardware-backed driver may read a status register or write a shadow.
   --  The library owns the transition table and navigation; the driver owns
   --  the storage and nothing else.
package Jtag_Control is

   procedure Reset
     (Dev : in out Device);
   --  Five TMS=1 pulses. Reaches Test_Logic_Reset from any state.
   --  Calls Driver_Set_State (Dev, Test_Logic_Reset) on completion.

   procedure Move_To
     (Dev    : in out Device;
      Target : in     Jtag_Types.Tap_State);
   --  Navigate from Driver_Get_State (Dev) to Target via the transition
   --  table. Each step calls Driver_Set_State to keep storage in sync.
   --  Raises Jtag_Types.Jtag_Error if navigation exceeds Max_Steps,
   --  which indicates table corruption or an impossible target.

   function Current_State
     (Dev : Device) return Jtag_Types.Tap_State;
   --  Thin wrapper over Driver_Get_State. Provided so callers depend on
   --  Jtag_Control rather than calling the driver accessor directly.

end Jtag_Control;