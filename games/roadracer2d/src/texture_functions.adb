
with Glfw;

package body Texture_Functions is

   procedure Add_Texture (Sprite : in out Sprite_Data; File_Name : String;
      Use_Transparancy : Boolean := True) is
   begin
      null;
   end Add_Texture;

   procedure Load_Textures  (Main_Window : Glfw.Windows.Window; Sprites : in out Sprite_List) is
      aSprite : Sprite_Data;
      --  Data    : Robot_Sprites;
      Height  : Glfw.Size;
      Width   : Glfw.Size;
   begin
      Main_Window.Get_Framebuffer_Size (Width, Height);
      aSprite.Frame_Size := (1877.0, 600.0);
      aSprite.Num_Frames := 1;
      Add_Texture (aSprite, "../resources/background.png", False);
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (100.0, 125.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := (0.0, Height - 130.0);
      Add_Texture (aSprite, "../resources/Robot_Right_00.png");
      Add_Texture (aSprite, "../resources/Robot_Right_01.png");
      Add_Texture (aSprite, "../resources/Robot_Right_02.png");
      Add_Texture (aSprite, "../resources/Robot_Right_03.png");
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (125.0, 100.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := (0.0, Height - 130.0);
      Add_Texture (aSprite, "../resources/Robot_Right_Strip.png");
      Sprites.Append (aSprite);


   end Load_Textures;

end Texture_Functions;