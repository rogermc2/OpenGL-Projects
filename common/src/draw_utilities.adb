
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Textures.Targets;
with GL.Objects.Vertex_Arrays;
with GL.Types; use GL.Types;
--  with GL.Uniforms;

with Load_BMP;

package body Draw_Utilities is
   use GL.Objects.Buffers;

   --  type Data is array (GL.Types.Int range <>) of GL.Types.Single;
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program;
     Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer;
     aTexture  : GL.Objects.Textures.Texture) is
      begin
         GL.Objects.Programs.Use_Program (Render_Program);
 
         GL.Attributes.Enable_Vertex_Attrib_Array (0);
         Array_Buffer.Bind (Quad_Vertex_Buffer);
 
         --  Setting Size = 2 aligns OpenGL's vertex attribute stride
         --  with the 2D Vector2_Array rows
         GL.Attributes.Set_Vertex_Attrib_Pointer
            (0, 2, Single_Type, False, 0, 0);

         GL.Objects.Textures.Set_Active_Unit (0);
         GL.Objects.Textures.Targets.Texture_2D.Bind (aTexture);
         GL.Objects.Vertex_Arrays.Draw_Arrays (Triangle_Strip, 0, 4);
         GL.Attributes.Disable_Vertex_Attrib_Array (0);

      exception
         when anError : others =>
            Put_Line ("An exceptiom occurred in Draw_Quad.");
            Put_Line (Exception_Information (anError));
            raise;
   end Draw_Quad;

   procedure Load_Texture (File_Name : String;
      aTexture : out GL.Objects.Textures.Texture) is
      --  Render_Program : GL.Objects.Programs.Program; Sampler : String) is
      use GL.Objects.Textures;
      use GL.Objects.Textures.Targets;
      --  Texture_ID   : constant GL.Uniforms.Uniform :=
      --   GL.Objects.Programs.Uniform_Location
      --              (Render_Program, Sampler);
   begin
      aTexture := Load_BMP.Load_BMP_Texture (File_Name);
      aTexture.Initialize_Id;
      Texture_2D.Bind (aTexture);
      GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
         (GL.Objects.Textures.Nearest);
      GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
         (GL.Objects.Textures.Nearest);

      Put_Line ("Texture loaded from: " & File_Name);

   end Load_Texture;

end Draw_Utilities;