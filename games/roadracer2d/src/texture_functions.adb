
with Ada.Containers;

with Glfw;

with GL.Images;
with GL.Objects.Textures;
with GL.Objects.Textures.Targets;
with GL.Pixels;
with GL.Types; use GL.Types;

package body Texture_Functions is

   procedure Add_Texture (Sprite : in out Sprite_Data; File_Name : String;
       Use_Transparency : Boolean := False) is
      use Ada.Containers;
      use GL.Objects.Textures.Targets;
      Sprite_Texture : GL.Objects.Textures.Texture;
   begin
      GL.Images.Load_File_To_Texture
     (Path          => File_Name,
      Texture       => Sprite_Texture,
      Texture_Format => GL.Pixels.RGBA,
      Try_TGA       => False);

   --  Use Nearest for crisp pixel art, or Linear for smooth sprites
      GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
      (GL.Objects.Textures.Nearest);
      GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
      (GL.Objects.Textures.Nearest);

      Sprite.Textures.Append (Sprite_Texture);
      Sprite.Texture_Index := Sprite.Textures.Last_Index;
      Sprite.Is_Sprite_Sheet := Sprite.Textures.Length = 1 and then
           Sprite.Num_Frames > 1;
      Sprite.Use_Transparency := Use_Transparency;

   end Add_Texture;

   procedure Load_Textures (Main_Window : Glfw.Windows.Window;
      Sprites : in out Sprite_List; Player : out Sprite_Data) is
      Vel       : constant Single := 50.0;
      theWindow : aliased Glfw.Windows.Window := Main_Window;
      aSprite   : Sprite_Data;
      --  Data    : Robot_Sprites;
      FB_Height : Glfw.Size;
      FB_Width  : Glfw.Size;
      Height    : Natural;
      --  Width     : Natural;
      Pos       :  Point;
   begin
      theWindow.Get_Framebuffer_Size (FB_Width, FB_Height);
      Height    := Natural (FB_Height);
      --  Width     := Natural (FB_Width);
      Pos := (0, Height - 130);

      aSprite.Frame_Size := (1877, 600);
      aSprite.Num_Frames := 1;
      Add_Texture (aSprite, "resources/background.png");
      aSprite.Is_Visable := True;
      aSprite.Is_Active := True;
      aSprite.Velocity := -Vel;
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (100, 125);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "resources/Robot_Right_00.png");
      Add_Texture (aSprite, "resources/Robot_Right_01.png");
      Add_Texture (aSprite, "resources/Robot_Right_02.png");
      Add_Texture (aSprite, "resources/Robot_Right_03.png");
      aSprite.Is_Visable := True;
      aSprite.Is_Active := True;
      aSprite.Velocity := Vel;
      Sprites.Append (aSprite);

      Player := aSprite;

      aSprite.Frame_Size := (100, 125);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "resources/Robot_Left_00.png");
      Add_Texture (aSprite, "resources/Robot_Left_01.png");
      Add_Texture (aSprite, "resources/Robot_Left_02.png");
      Add_Texture (aSprite, "resources/Robot_Left_03.png");
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (125, 100);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "resources/Robot_Right_Strip.png");
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (125, 100);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "resources/Robot_Left_Strip.png");
      Sprites.Append (aSprite);

   end Load_Textures;

end Texture_Functions;