
with GL.Types; use GL.Types;
with GL.Objects.Textures;

package Sprite_Functions is

   function Get_Position (Sprite_ID : UInt) return Point;
   procedure Flip_Horizontal (Sprite_ID : UInt; Value : Boolean);
   procedure Flip_Vertical (Sprite_ID : UInt; Value : Boolean);
   procedure Is_Active (Sprite_ID : UInt; Value : Boolean);
   function Is_Active (Sprite_ID : UInt) return Boolean;
   procedure Is_Collidable (Sprite_ID : UInt; Value : Boolean);
   function Is_Collidable (Sprite_ID : UInt) return Boolean;
   procedure Is_Visible (Sprite_ID : UInt; Value : Boolean);
   function Is_Visible (Sprite_ID : UInt) return Boolean;
   function Get_Size (Sprite_ID : UInt) return Size;
   function Get_Velocity (Sprite_ID : UInt) return Single;
   procedure Update (Delta_Time : Single);
   procedure Render;

end Sprite_Functions;