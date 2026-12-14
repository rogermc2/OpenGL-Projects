
with GL.Types; use GL.Types;
with GL.Objects.Textures;

package Sprite_Functions is

   function Get_Position (Sprite_ID : Positive) return Point;
   procedure Flip_Horizontal (Sprite_ID : Positive; Value : Boolean);
   procedure Flip_Vertical (Sprite_ID : Positive; Value : Boolean);
   procedure Is_Active (Sprite_ID : Positive; Value : Boolean);
   function Is_Active (Sprite_ID : Positive) return Boolean;
   procedure Is_Collidable (Sprite_ID : Positive; Value : Boolean);
   function Is_Collidable (Sprite_ID : Positive) return Boolean;
   procedure Is_Visible (Sprite_ID : Positive; Value : Boolean);
   function Is_Visible (Sprite_ID : Positive) return Boolean;
   function Get_Size (Sprite_ID : Positive) return Size;
   function Get_Velocity (Sprite_ID : Positive) return Single;
   procedure Update (Delta_Time : Single);
   procedure Render;

end Sprite_Functions;