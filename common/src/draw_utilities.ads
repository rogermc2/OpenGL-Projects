
with GL.Objects.Buffers;
with GL.Objects.Programs;

package Draw_Utilities is
 
   procedure Draw_Quad
    (Render_Program : GL.Objects.Programs.Program;
     Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer);
    procedure Load_Texture (File_Name : String);
      --  Render_Program : GL.Objects.Programs.Program; Sampler : String);

end Draw_Utilities;