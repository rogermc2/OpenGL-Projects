
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with Glfw.Windows;

with GL.Types.Colors;

with Initialize;
with Main_Loop;
with Utilities;

procedure Fun_Quad is
    Main_Window  : Glfw.Windows.Window;
    Window_Title : constant String := "OpenGL Fun Quad";

    procedure Init_Gl is
      Background_Colour : constant GL.Types.Colors.Color := 
         [0.0, 0.0, 0.0, 0.0];
    begin
      Utilities.Clear_Background_Colour (Background_Colour);
    end Init_Gl;

begin
   Glfw.Init;
   Initialize (Main_Window, Window_Title);
   Init_Gl;
   Main_Loop (Main_Window);
   
   Glfw.Shutdown;

exception
   when anError : Constraint_Error =>
        Put ("Fun_Quad returned constraint error: ");
        Put_Line (Exception_Information (anError));

    when anError : others =>
        Put_Line ("An exception occurred in Fun_Quad.");
        Put_Line (Exception_Information (anError));

end Fun_Quad;
