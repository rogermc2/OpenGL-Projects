
with Ada.Containers.Vectors;

with GL.Objects.Textures;
with GL.Types; use GL.Types;

package Sprite_Types is

   type Point is record
      X : Single;
      Y : Single;
   end record;

   type Sprite_Size is record
      Width  : Single;
      Height : Single;
   end record;

   type Rect is record
      Top    : Single;
      Bottom : Single;
      Left   : Single;
      Right  : Single;
   end record;

   package Textures_Container is new   
      Ada.Containers.Vectors (UInt, GL.Objects.Textures.Texture);
   subtype Texture_List is Textures_Container.Vector;

   type Sprite_Data is record
      Current_Frame : UInt;
      Position      : Point;
      Size          : Size;
      Textures      : Texture_List;
   end record;

   package Sprites_Container is new   
      Ada.Containers.Vectors  (UInt, Sprite_Data);
   subtype Sprite_List is Sprites_Container.Vector;

end Sprite_Types;