
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Textures;
with GL.Objects.Textures.Targets;
with GL.Objects.Vertex_Arrays;
with GL.Pixels;
with GL.Types; use GL.Types;
--  with GL.Uniforms;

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

   procedure Load_Texture (File_Name : String) is
      use GL.Objects.Textures;
      use GL.Objects.Textures.Targets;
      Width        : constant Int := 256;
      Height       : constant Int := 256;
      --  Texture_ID   : GL.Uniforms.Uniform;
      Texture_Data : aliased Data (1 .. Width * Height * 4);
      Image_Data   : constant GL.Objects.Textures.Image_Source :=
        GL.Objects.Textures.Image_Source (Texture_Data'Address);
      aTexture     : Texture := Load_BMP.Load_BMP_Texture (File_Name);
   begin
      --  Texture_ID := GL.Objects.Programs.Uniform_Location
      --              (Render_Program, Sampler);
      aTexture.Initialize_Id;
      Texture_2D.Bind (aTexture);
      GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
         (GL.Objects.Textures.Nearest);
      GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
         (GL.Objects.Textures.Nearest);

      Texture_2D.Load_From_Data
         -- Mipmap level (0 = base image)
         (Level => 0, Internal_Format => GL.Pixels.RGBA,
         Width => Width, Height => Height,
         --  Format of  raw pixel buffer (e.g., RGB, BGR, RGBA, BGRA)
         Source_Format => GL.Pixels.BGR,
         Source_Type  => GL.Pixels.Unsigned_Byte,
         -- Image_Source (or System.Address / thin pointer depending on overload)
         Source => Image_Data);

      Put_Line ("Texture loaded from: " & File_Name);

   end Load_Texture;

end Draw_Utilities;