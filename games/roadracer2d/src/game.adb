
with Texture_Functions; use Texture_Functions;

package body Game is

   procedure End_Game is
   begin
      null;

   end End_Game;

   procedure Start_Game (Main_Window : Glfw.Windows.Window;
       Sprites : in out Sprite_List; Player : out Sprite_Data) is
   begin
      Load_Textures  (Main_Window, Sprites, Player);
      
   end Start_Game;

end Game;