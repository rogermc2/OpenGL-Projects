
with GL.Blending;
with GL.Toggles;
with GL.Types; use GL.Types;

with Sprite_Types; use Sprite_Types;
--  with Sprite_Utilities; use Sprite_Utilities;

package body Sprite_Functions is

   Current_Frame   : UInt := 0;
   Is_Sprite_Sheet : Boolean;
   Position        : Point;
   Sprites         : Sprite_List;
   Sprite_Record   : Robot_Sprites;
   Robot_Textures  : Robot_Sprites;

   function Get_Current_Frame (Sprite_ID : Positive) return GL.Objects.Textures.Texture is
      use GL.Objects.Textures;
      aSprite : constant Sprite_Data := Sprites (Sprite_ID);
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
      aSprite : Sprite_Data := Sprites (Sprite_ID);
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

   function Get_Size (Sprite_ID : Positive) return Size is
   begin
      return Sprites (Sprite_ID).Frame_Size;
   end Get_Size;

   function Get_Velocity (Sprite_ID : Positive) return Single is
   begin
      return Sprites (Sprite_ID).Velocity;
   end Get_Velocity;

   procedure Render (Sprite_ID : Positive) is
      use GL.Blending;
      use GL.Toggles;
      aSprite : constant Sprite_Data := Sprite_List.Element (Sprite_ID);
      aTexture : constant Texture :=
                  Sprite_Data.Textures.Element (aSprite.Texture_Index)
      X       : constant Single := aSprite.Position.X;
      Y       : constant Single := aSprite.Position.Y;
      W       : constant Single := aSprite.Frame_Size.Width;
      H         : constant Single := aSprite.Frame_Size.Height;
      Tex_Width  : constant Single :=
              Single (aSprite.Texture_Index) / Single (aSprite.Num_Frames);
      Tex_Height : constant Single := 1.0;
   begin
      if aSprite.Is_Visable then
         if aSprite.Use_Transparency then
            Enable (Blend);
               Set_Blend_Func (Src_Factor => Src_Alpha,
                     Dst_Factor => One_Minus_Src_Alpha);
         end if;
         Texture_2D.Bind (aSprite.Current_Frame);

         
      end if;
   end Render;

   procedure Set_Frame_Size (Sprite_ID : Positive; Width, Height : Single) is
   begin
      Sprites (Sprite_ID).Frame_Size.Width := Width;
      Sprites (Sprite_ID).Frame_Size.Height := Height;
   end Set_Frame_Size;

   procedure Set_Number_Of_Frames (Sprite_ID : Positive; Value : UInt) is
   begin
      Sprites (Sprite_ID).Num_Frames := Value;
   end Set_Size;

   procedure Set_Position (Sprite_ID : Positive; X, Y : Single) is
      --  aSprite : Sprite_Data := Sprites (Sprite_ID);
   begin
      --  aSprite.Position.X := X;
      --  aSprite.Position.Y := Y;
      --  Sprites (Sprite_ID) := aSprite;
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

   procedure Update (Delta_Time : Float) is
   begin
      null;
   end Update;

end Sprite_Functions;