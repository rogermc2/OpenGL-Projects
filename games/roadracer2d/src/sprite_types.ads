
with Ada.Containers.Vectors;

with GL.Objects.Textures; use GL.Objects.Textures;
with GL.Types; use GL.Types;

package Sprite_Types is

   type Point is record
      X : Integer := 0;
      Y : Integer := 0;
   end record;

   type Sprite_Size is record
      Width  : Natural := 0;
      Height : Natural := 0;
   end record;

   type Rect is record
      Top    : Natural := 0;
      Bottom : Natural := 0;
      Left   : Natural := 0;
      Right  : Natural := 0;
   end record;

   package Textures_Container is new
      Ada.Containers.Vectors (Positive, Texture);
   subtype Texture_List is Textures_Container.Vector;

   function "=" (L, R : Texture) return Boolean;

   type Sprite_Data is record
      Textures           : Texture_List;
      Texture_Index      : Textures_Container.Extended_Index := 0;
      Current_Frame      : UInt := 0;
      Num_Frames         : UInt := 0;
      Animation_On_Delay : Single := 0.25;
      Animation_Elapsed  : Single := 0.0;
      Position           : Point := (0, 0);
      Frame_Size         : Sprite_Size := (0, 0);
      Velocity           : Single := 0.0;
      Is_Collidable      : Boolean := True;
      Flip_Horizontal    : Boolean := False;
      Flip_Vertical      : Boolean := False;
      Is_Visable         : Boolean := False;
      Is_Active          : Boolean := False;
      Is_Sprite_Sheet    : Boolean := False;
      Use_Transparency   : Boolean := False;
   end record;

   package Sprites_Container is new
      Ada.Containers.Vectors  (Positive, Sprite_Data);
   subtype Sprite_List is Sprites_Container.Vector;

end Sprite_Types;