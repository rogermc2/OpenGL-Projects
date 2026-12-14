
with Glfw.Windows;

with Sprite_Types; use Sprite_Types;

package Texture_Functions is

   procedure Load_Textures  (Main_Window : Glfw.Windows.Window;
       Sprites : in out Sprite_List; Player : out Sprite_Data);

end Texture_Functions;