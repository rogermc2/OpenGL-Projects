
with GL.Objects.Programs;
with GL.Objects.Buffers;

package Draw_Utilities is
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program; Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer); 

end Draw_Utilities;