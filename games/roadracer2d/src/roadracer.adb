
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with Game; use Game;
with Initialize;
with Main_Loop;

with Glfw.Windows;
procedure Roadracer is
    Main_Window  : Glfw.Windows.Window;
    Window_Title : constant String := "Road Racer 2D";
begin
   Glfw.Init;
   Initialize (Main_Window, Window_Title);
   Start_Game;
   Main_Loop (Main_Window);
   End_Game;
   Glfw.Shutdown;

exception
   when anError : Constraint_Error =>
        Put ("Roadracer returned constraint error: ");
        Put_Line (Exception_Information (anError));

    when anError :  others =>
        Put_Line ("An exception occurred in Roadracer.");
        Put_Line (Exception_Information (anError));

end Roadracer;
