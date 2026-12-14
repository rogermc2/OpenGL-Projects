
with Glfw.Windows;

with Sprite_Types; use Sprite_Types;

package Game is

   procedure End_Game;
   procedure Start_Game (Main_Window : Glfw.Windows.Window;
       Sprites : in out Sprite_List; Player : out Sprite_Data);

end Game;