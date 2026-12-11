
with Interfaces;
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Textures;
with GL.Objects.Textures.Targets;
with GL.Objects.Vertex_Arrays;
with GL.Pixels;
with GL.Types; use GL.Types;

with Load_BMP;

package body Draw_Utilities is
   use GL.Objects.Buffers;

   type Data is array (GL.Types.Int range <>) of GL.Types.Single;
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program; Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer) is
      begin
         GL.Objects.Programs.Use_Program (Render_Program);
 
         GL.Attributes.Enable_Vertex_Attrib_Array (0);
         Array_Buffer.Bind (Quad_Vertex_Buffer);
 
         --  Setting Size = 2 aligns OpenGL's vertex attribute stride
         --  with the 2D Vector2_Array rows
         GL.Attributes.Set_Vertex_Attrib_Pointer
            (0, 2, Single_Type, False, 0, 0);
         GL.Objects.Vertex_Arrays.Draw_Arrays (Triangle_Strip, 0, 4);
         GL.Attributes.Disable_Vertex_Attrib_Array (0);

      exception
         when anError : others =>
            Put_Line ("An exceptiom occurred in Draw_Quad.");
            Put_Line (Exception_Information (anError));
            raise;
   end Draw_Quad;
   
   procedure Generate_Texture (Texture_Data : in out Data; Width, Height : GL.Types.Int) is
      use Interfaces;
      Col_32     : Unsigned_32;
      Row_32     : Unsigned_32;
   begin
      for Col in 0 .. Height - 1 loop
         Col_32 := Unsigned_32 (Col);
         for Row in 0 .. Width - 1 loop
            Row_32 := Unsigned_32 (Row);
            Texture_Data ((Col * Width + Row) * 4 + 1) :=
              Single ((Row_32 and Col_32) and 16#FF#) / 255.0;
            Texture_Data ((Col * Width + Row) * 4 + 2) :=
              Single ((Row_32 or Col_32) and 16#FF#) / 255.0;
            Texture_Data ((Col * Width + Row) * 4 + 3) :=
              Single ((Row_32 xor Col_32) and 16#FF#) / 255.0;
            Texture_Data ((Col * Width + Row) * 4 + 4) := 1.0;
         end loop;
      end loop;
   exception
      when others =>
         Put_Line ("An exceptiom occurred in Generate_Texture.");
         raise;
   end Generate_Texture;

   procedure Load_Texture (File_Name : String) is
      use GL.Objects.Textures;
      use GL.Objects.Textures.Targets;
      Width        : constant Int := 256;
      Height       : constant Int := 256;
      MIP_Levels   : constant Int := 8;
      X_Offset     : constant Int := 0;
      Y_Offset     : constant Int := 0;
      Texture_Data : aliased Data (1 .. Width * Height * 4);
      Image_Data   : constant GL.Objects.Textures.Image_Source :=
        GL.Objects.Textures.Image_Source (Texture_Data'Address);
      aTexture   : Texture := Load_BMP.Load_BMP_Texture (File_Name);
   begin
      aTexture.Initialize_Id;
      Texture_2D.Bind (aTexture);
      Texture_2D.Storage (MIP_Levels, GL.Pixels.RGBA32F, Width, Height);

      Generate_Texture (Texture_Data, Width, Height);
   --  Assume that the texture is already bound to the GL_TEXTURE_2D target
      Texture_2D.Load_Sub_Image_From_Data
         (0, X_Offset, Y_Offset, Width, Height, GL.Pixels.RGBA,
          GL.Pixels.Float, Image_Data);
      GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
         (GL.Objects.Textures.Nearest);
      GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
         (GL.Objects.Textures.Nearest);
      Put_Line ("Texture loaded from: " & File_Name);

   end Load_Texture;

end Draw_Utilities;