
with Glfw;

package body Texture_Functions is

   
   procedure Add_Texture (Sprite : out Sprite_Data; File_Name : String;
      Use_Transparancy : Boolean := True) is
   begin
      null;
   end Add_Texture;

   procedure Load_Textures  (Main_Window : Glfw.Windows.Window; Robot_Textures : out Robot_Sprites) is
      Data   : Robot_Sprites;
      Height : Glfw.Size;
      Width  : Glfw.Size;
   begin
      Main_Window.Get_Framebuffer_Size (Width, Height);
      Data.Background.Frame_Size := (1877.0, 600.0);
      Data.Background.Num_Frames := 1;
      Add_Texture (Data.Background, "../resources/background.png", False);

      Data.Robot_Right.Frame_Size := (100.0, 125.0);
      Data.Robot_Right.Num_Frames := 4;
      Data.Robot_Right.Position := (0.0, Height - 130.0);
      Add_Texture (Data.Robot_Right, "../resources/Robot_Right_00.png");
      Add_Texture (Data.Robot_Right, "../resources/Robot_Right_01.png");
      Add_Texture (Data.Robot_Right, "../resources/Robot_Right_02.png");
      Add_Texture (Data.Robot_Right, "../resources/Robot_Right_03.png");

      Data.Robot_Right_Strip.Frame_Size := (125.0, 100.0);
      Data.Robot_Right_Strip.Num_Frames := 4;
      Data.Robot_Right_Strip.Position := (0.0, Height - 130.0);
      Add_Texture (Data.Robot_Right_Strip, "../resources/Robot_Right_Strip.png");

   end Load_Textures;

end Texture_Functions;