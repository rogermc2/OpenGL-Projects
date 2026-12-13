
with Glfw.Windows;

with Sprite_Types; use Sprite_Types;

package Texture_Functions is

   procedure Add_Texture (File_Name : String;
      Use_Transparancy : Boolean := True);
   procedure Load_Textures (Main_Window : Glfw.Windows.Window; ; Robot_Textures : out Robot_Sprites);

end Texture_Functions;