
with Ada.Text_IO; use Ada.Text_IO;

with GL.Types.Colors;

with Glfw.Input;
with Glfw.Input.Keys;
with Glfw.Windows.Context;

with Utilities;

--  ------------------------------------------------------------------------

procedure Game_Loop (Main_Window : in out Glfw.Windows.Window) is

   procedure Render is
      use Utilities;
      Back_Colour : constant GL.Types.Colors.Color := (1.0, 1.0, 1.0, 1.0);
   begin
      Clear_Background_Colour_And_Depth (Back_Colour);
      Clear_Colour_Buffer_And_Depth;

   exception
      when others =>
         Put_Line ("An exception occurred in Render.");
         raise;
   end Render;

   --  ------------------------------------------------------------------------

   use Glfw.Input;
   Running : Boolean := True;
begin
   while Running loop
      Render;
      Glfw.Windows.Context.Swap_Buffers (Main_Window'Access);
      Glfw.Input.Poll_Events;
      Running := Running and then not
         (Main_Window.Key_State (Glfw.Input.Keys.Escape) = Glfw.Input.Pressed);
      Running := Running and then not Main_Window.Should_Close;
   end loop;

exception
   when others =>
      Put_Line ("An exception occurred in Game_Loop.");
      raise;

end Game_Loop;
