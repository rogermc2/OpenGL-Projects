
with GL.Types; use GL.Types;

with Sprite_Types; use Sprite_Types;
--  with Sprite_Utilities; use Sprite_Utilities;

package body Sprite_Functions is

   Current_Frame   : UInt := 0;
   Is_Sprite_Sheet : Boolean;
   Position        : Point;
   Sprites         : Sprite_List;

   procedure Add_Texture (File_Name : String;
      Use_Transparancy : Boolean := True) is
   begin
      null;
   end Add_Texture;

   function Get_Current_Frame (Sprite_ID : GL.Types.UInt) return  GL.Objects.Textures.Texture is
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

   function Get_Position (Sprite_ID : UInt) return Point is
      aSprite : Sprite_Data := Sprites (Sprite_ID);
   begin
      return Sprites (Sprite_ID).Position;
   end Get_Position;


   function Get_Size (Sprite_ID : UInt) return Point is
      aSprite : Sprite_Data := Sprites (Sprite_ID);
   begin
      return Sprites (Sprite_ID).Size;
   end Get_Position;

   procedure Render is
   begin
      null;
   end Render;

   procedure Set_Position (Sprite_ID : UInt; X, Y : Single) is
      aSprite : Sprite_Data := Sprites (Sprite_ID);
   begin
      aSprite.Position.X := X;
      aSprite.Position.Y := Y;
      Sprites (Sprite_ID) := aSprite;
   end Set_Position;

   procedure Update (Delta_Time : Float) is
   begin
      null;
   end Update;

end Sprite_Functions;