
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Textures;

package Draw_Utilities is
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program;
     Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer;
     aTexture  : GL.Objects.Textures.Texture);

end Draw_Utilities;