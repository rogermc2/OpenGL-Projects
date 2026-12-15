
with Ada.Text_IO; use Ada.Text_IO;

with GL.Blending;
with GL.Objects.Textures.Targets;
with GL.Toggles;

with Sprite_Functions;
with Sprite_Types; use Sprite_Types;
--  with Sprite_Utilities; use Sprite_Utilities;

package body Sprite_Functions is

   Current_Frame   : Natural := 0;
   Is_Sprite_Sheet : Boolean := False;
   --  Position        : Point;
   Sprites         : Sprite_List;
   --  Robot_Textures  : Texture_List;

   function Get_Current_Frame (Sprite_ID : Positive)
       return GL.Objects.Textures.Texture is
      use GL.Objects.Textures;
      aSprite    : constant Sprite_Data := Sprites (Sprite_ID);
      theTexture : Texture;
   begin
      if Is_Sprite_Sheet then
         theTexture := aSprite.Textures.First_Element;
      else
         theTexture := aSprite.Textures.Element (Current_Frame);
      end if;

      return theTexture;

   end Get_Current_Frame;

   function Get_Position (Sprite_ID : Positive) return Point is
   begin
      return Sprites (Sprite_ID).Position;
   end Get_Position;

   procedure Flip_Horizontal (Sprite_ID : Positive; Value : Boolean) is
   begin
      Sprites (Sprite_ID).Flip_Horizontal := Value;

   end Flip_Horizontal;

   procedure Flip_Vertical (Sprite_ID : Positive; Value : Boolean) is
   begin
      Sprites (Sprite_ID).Flip_Vertical := Value;
   end Flip_Vertical;

   procedure Is_Active (Sprite_ID : Positive; Value : Boolean) is
   begin
      Sprites (Sprite_ID).Is_Active := Value;
   end Is_Active;

   function Is_Active (Sprite_ID : Positive) return Boolean is
   begin
      return Sprites (Sprite_ID).Is_Active;
   end Is_Active;

   procedure Is_Collidable (Sprite_ID : Positive; Value : Boolean) is
   begin
      Sprites (Sprite_ID).Is_Collidable := Value;
   end Is_Collidable;

   function Is_Collidable (Sprite_ID : Positive) return Boolean is
   begin
      return Sprites (Sprite_ID).Is_Collidable;
   end Is_Collidable;

   procedure Is_Visible (Sprite_ID : Positive; Value : Boolean) is
   begin
      Sprites (Sprite_ID).Is_Visable := Value;
   end Is_Visible;

   function Is_Visible (Sprite_ID : Positive) return Boolean is
   begin
      return Sprites (Sprite_ID).Is_Visable;
   end Is_Visible;

   function Get_Size (Sprite_ID : Positive) return Sprite_Size is
   begin
      return Sprites (Sprite_ID).Frame_Size;
   end Get_Size;

   function Get_Velocity (Sprite_ID : Positive) return Single is
   begin
      return Sprites (Sprite_ID).Velocity;
   end Get_Velocity;

   procedure Setup is
      use GL.Objects.Buffers;
      --  use GL.Objects.Shaders;
      --  use Program_Loader;
   begin
      Vertex_Array.Initialize_Id;
      Vertex_Array.Bind;

      Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Vertex_Buffer);
      --  Utilities.Load_Vertex_Buffer
      --      (Array_Buffer, Vertex_Data., Static_Draw);

      UV_Array.Initialize_Id;
      UV_Array.Bind;

      UV_Buffer.Initialize_Id;
      Array_Buffer.Bind (UV_Buffer);
      --  Utilities.Load_Vertex_Buffer
      --      (Array_Buffer, Vertex_Data.UV_Data, Static_Draw);

      --  Render_Program := Program_From
      --     ([Src ("src/shaders/vertex_shader.glsl", Vertex_Shader),
      --     Src ("src/shaders/fragment_shader.glsl", Fragment_Shader)]);
      --  Utilities.Show_Shader_Program_Data (Render_Program);
      --  Texture_ID :=
      --   GL.Objects.Programs.Uniform_Location (Render_Program, "sampler");
      --  Quad_Texture := Load_BMP_Texture ("src/sample.bmp");

      --  GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
      --     (GL.Objects.Textures.Nearest);
      --  GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
      --     (GL.Objects.Textures.Nearest);

   exception
      when others =>
         Put_Line ("An exceptiom occurred in Setup.");
         raise;
   end Setup;

   procedure Render (Sprite_ID : Positive) is
      use GL.Blending;
      use GL.Objects.Textures;
      use GL.Toggles;
      aSprite : constant Sprite_Data := Sprites.Element (Sprite_ID);
      aTexture   : constant Texture :=
                     aSprite.Textures.Element (aSprite.Texture_Index);
      X          : constant Natural := aSprite.Position.X;
      Y          : constant Natural := aSprite.Position.Y;
      W          : constant Natural := aSprite.Frame_Size.Width;
      H          : constant Natural := aSprite.Frame_Size.Height;
      Tex_Width  : constant Single :=
              Single (aSprite.Texture_Index) / Single (aSprite.Num_Frames);
      Tex_Height : constant Single := 1.0;
      U          : Single := 0.0;
      V          : Single := 0.0;
   begin
      if aSprite.Is_Visable then
         if aSprite.Use_Transparency then
            Enable (Blend);
               Set_Blend_Func (Src_Factor => Src_Alpha,
                     Dst_Factor => One_Minus_Src_Alpha);
         end if;

         GL.Objects.Textures.Targets.Texture_2D.Bind
            (aSprite.Textures.Element (aSprite.Texture_Index));
            if aSprite.Texture_Index < aSprite.Num_Frames then
               U := Single (aSprite.Num_Frames) * Tex_Width;
            end if;
      end if;

   end Render;

   procedure Set_Frame_Size (Sprite_ID : Positive; Width, Height : Natural) is
   begin
      Sprites (Sprite_ID).Frame_Size.Width := Width;
      Sprites (Sprite_ID).Frame_Size.Height := Height;
   end Set_Frame_Size;

   procedure Set_Number_Of_Frames (Sprite_ID : Positive; Value : UInt) is
   begin
      Sprites (Sprite_ID).Num_Frames := Value;
   end Set_Number_Of_Frames;

   procedure Set_Position (Sprite_ID : Positive; X, Y : Natural) is
   begin
      Sprites (Sprite_ID).Position.X := X;
      Sprites (Sprite_ID).Position.Y := Y;
   end Set_Position;

   procedure Set_Size (Sprite_ID : Positive; Value : Sprite_Size) is
   begin
      Sprites (Sprite_ID).Frame_Size := Value;
   end Set_Size;

   procedure Set_Velocity (Sprite_ID : Positive; Value : Single)  is
   begin
      Sprites (Sprite_ID).Velocity := Value;
   end Set_Velocity;

   procedure Update (Delta_Time : Single) is
   begin
      null;
   end Update;

end Sprite_Functions;