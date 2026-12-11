
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Textures;

package Draw_Utilities is
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program;
     Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer;
     aTexture  : GL.Objects.Textures.Texture);
    procedure Load_Texture (File_Name : String;
      aTexture : out GL.Objects.Textures.Texture);
      --  Render_Program : GL.Objects.Programs.Program; Sampler : String);

end Draw_Utilities;