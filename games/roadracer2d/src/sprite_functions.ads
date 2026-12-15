
with GL.Objects.Vertex_Arrays;
with GL.Objects.Buffers;
with GL.Objects.Textures;
with GL.Types; use GL.Types;

with Sprite_Types;

package Sprite_Functions is

   function Get_Current_Frame (Sprite_ID : Positive)
       return GL.Objects.Textures.Texture;
   function Get_Position (Sprite_ID : Positive) return Sprite_Types.Point;
   procedure Flip_Horizontal (Sprite_ID : Positive; Value : Boolean);
   procedure Flip_Vertical (Sprite_ID : Positive; Value : Boolean);
   procedure Is_Active (Sprite_ID : Positive; Value : Boolean);
   function Is_Active (Sprite_ID : Positive) return Boolean;
   procedure Is_Collidable (Sprite_ID : Positive; Value : Boolean);
   function Is_Collidable (Sprite_ID : Positive) return Boolean;
   procedure Is_Visible (Sprite_ID : Positive; Value : Boolean);
   function Is_Visible (Sprite_ID : Positive) return Boolean;
   function Get_Size (Sprite_ID : Positive) return Sprite_Types.Sprite_Size;
   function Get_Velocity (Sprite_ID : Positive) return Single;
   procedure Setup;
   procedure Render (Sprite_ID : Positive);
   procedure Update (Delta_Time : Single);

private
   Vertex_Array  : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Vertex_Buffer : GL.Objects.Buffers.Buffer;
   UV_Array      : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   UV_Buffer     : GL.Objects.Buffers.Buffer;

end Sprite_Functions;