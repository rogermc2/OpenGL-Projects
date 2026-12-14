
with Glfw;

with GL.Types; use GL.Types;

package body Texture_Functions is

   procedure Add_Texture (Sprite : in out Sprite_Data; File_Name : String;
      Use_Transparancy : Boolean := True) is
   begin
      null;
   end Add_Texture;

   procedure Load_Textures  (Main_Window : Glfw.Windows.Window; Sprites : in out Sprite_List; Player : out Sprite_Data) is
      Vel       : constant Single := 50.0;
      theWindow : aliased Glfw.Windows.Window := Main_Window;
      aSprite   : Sprite_Data;
      --  Data    : Robot_Sprites;
      Height    : Glfw.Size;
      Width     : Glfw.Size;
      Pos       : constant Point := (0.0, Single (Height) - 130.0);
   begin
      theWindow.Get_Framebuffer_Size (Width, Height);
      aSprite.Frame_Size := (1877.0, 600.0);
      aSprite.Num_Frames := 1;
      Add_Texture (aSprite, "../resources/background.png", False);
      aSprite.Is_Visable := True;
      aSprite.Is_Active := True;
      aSprite.Velocity := -Vel;
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (100.0, 125.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "../resources/Robot_Right_00.png");
      Add_Texture (aSprite, "../resources/Robot_Right_01.png");
      Add_Texture (aSprite, "../resources/Robot_Right_02.png");
      Add_Texture (aSprite, "../resources/Robot_Right_03.png");
      aSprite.Is_Visable := True;
      aSprite.Is_Active := True;
      aSprite.Velocity := Vel;
      Sprites.Append (aSprite);

      Player := aSprite;

      aSprite.Frame_Size := (100.0, 125.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "../resources/Robot_Left_00.png");
      Add_Texture (aSprite, "../resources/Robot_Left_01.png");
      Add_Texture (aSprite, "../resources/Robot_Left_02.png");
      Add_Texture (aSprite, "../resources/Robot_Left_03.png");
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (125.0, 100.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "../resources/Robot_Right_Strip.png");
      Sprites.Append (aSprite);

      aSprite.Frame_Size := (125.0, 100.0);
      aSprite.Num_Frames := 4;
      aSprite.Position := Pos;
      Add_Texture (aSprite, "../resources/Robot_Left_Strip.png");
      Sprites.Append (aSprite);

   end Load_Textures;

end Texture_Functions;