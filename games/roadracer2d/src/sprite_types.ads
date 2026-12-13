
with Ada.Containers.Vectors;

with GL.Objects.Textures;
with GL.Types; use GL.Types;

package Sprite_Types is

   type Point is record
      X : Single := 0.0;
      Y : Single := 0.0;
   end record;

   type Sprite_Size is record
      Width  : Single := 0.0;
      Height : Single := 0.0;
   end record;

   type Rect is record
      Top    : Single := 0.0;
      Bottom : Single := 0.0;
      Left   : Single := 0.0;
      Right  : Single := 0.0;
   end record;

   package Textures_Container is new   
      Ada.Containers.Vectors (UInt, GL.Objects.Textures.Texture);
   subtype Texture_List is Textures_Container.Vector;

   type Sprite_Data is record
      Textures        : Texture_List;
      Num_Frames      : UInt := 0;
      Current_Frame   : UInt;
      Frame_Size      : Sprite_Size;
      Position        : Point;
      Velocity        : Single := 0.0;
      Is_Active       : Boolean := False;
      Is_Collidable   : Boolean := False;
      Is_Visable      : Boolean := False;
      Flip_Horizontal : Boolean := False;
      Flip_Vertical   : Boolean := False;
   end record;

   package Sprites_Container is new   
      Ada.Containers.Vectors  (UInt, Sprite_Data);
   subtype Sprite_List is Sprites_Container.Vector;

end Sprite_Types;