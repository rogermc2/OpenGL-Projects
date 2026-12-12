
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Shaders;
with GL.Objects.Textures;
with GL.Objects.Textures.Targets;
with GL.Objects.Vertex_Arrays;
with GL.Types.Colors;
with GL.Uniforms;

with Glfw;
with Glfw.Input;
with Glfw.Input.Keys;
with Glfw.Windows;
with Glfw.Windows.Context;

with GL.Types; use GL.Types;
with Load_BMP; use Load_BMP;
with Program_Loader;
with Utilities;
with Vertex_Data;

procedure Main_Loop (Main_Window : in out Glfw.Windows.Window) is
   Background_Colour : constant GL.Types.Colors.Color :=
                                    [0.5, 0.5, 0.5, 1.0];
   Quad_Vertex_Array  : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Quad_Vertex_Buffer : GL.Objects.Buffers.Buffer;
   Quad_UV_Array      : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Quad_UV_Buffer     : GL.Objects.Buffers.Buffer;
   Render_Program     : GL.Objects.Programs.Program;
   Quad_Texture       : GL.Objects.Textures.Texture;
   Texture_ID         : GL.Uniforms.Uniform;
procedure Draw_Quad is
   begin
      Utilities.Clear_Background_Colour (Background_Colour);
      
      GL.Objects.Programs.Use_Program (Render_Program);

      GL.Objects.Textures.Set_Active_Unit (0);
      GL.Objects.Textures.Targets.Texture_2D.Bind (Quad_Texture);

      --  Set sampler to use Texture Unit 0
      GL.Uniforms.Set_Int (Texture_ID, 0);

      --  First attribute buffer : vertices
      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      GL.Objects.Buffers.Array_Buffer.Bind (Quad_Vertex_Buffer);
      --  Set Size = 2 to align OpenGL's vertex attribute stride
      --  with the 2D Vector2_Array rows
      GL.Attributes.Set_Vertex_Attrib_Pointer
          (0, 2, Single_Type, False, 0, 0);

      --  Second attribute buffer : UV coordinates
      GL.Attributes.Enable_Vertex_Attrib_Array (1);
      GL.Objects.Buffers.Array_Buffer.Bind (Quad_UV_Buffer);
      GL.Attributes.Set_Vertex_Attrib_Pointer
          (1, 2, Single_Type, False, 0, 0);

      GL.Objects.Vertex_Arrays.Draw_Arrays (Triangles, 0, 6 * 2);
      GL.Attributes.Disable_Vertex_Attrib_Array (0);
      GL.Attributes.Disable_Vertex_Attrib_Array (1);

   exception
     when anError : others =>
         Put_Line ("An exceptiom occurred in Draw_Quad.");
        Put_Line (Exception_Information (anError));
       raise;
   end Draw_Quad;

   procedure Setup is
      use GL.Objects.Buffers;
      use GL.Objects.Shaders;
      use Program_Loader;
   begin
      Quad_Vertex_Array.Initialize_Id;
      Quad_Vertex_Array.Bind;

      Quad_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Quad_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Quad_Vertex_Data, Static_Draw);

      Quad_UV_Array.Initialize_Id;
      Quad_UV_Array.Bind;

      Quad_UV_Buffer.Initialize_Id;
      Array_Buffer.Bind (Quad_UV_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Quad_UV_Data, Static_Draw);

      Render_Program := Program_From
         ([Src ("src/shaders/quad_vertex_shader.glsl", Vertex_Shader),
         Src ("src/shaders/quad_fragment_shader.glsl", Fragment_Shader)]);
      --  Utilities.Show_Shader_Program_Data (Render_Program);
      Texture_ID :=
       GL.Objects.Programs.Uniform_Location (Render_Program, "sampler");
      Quad_Texture := Load_BMP_Texture ("src/sample.bmp");

      GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
         (GL.Objects.Textures.Nearest);
      GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
         (GL.Objects.Textures.Nearest);
      
   exception
      when others =>
         Put_Line ("An exceptiom occurred in Setup.");
         raise;
   end Setup;

   use Glfw.Input;
   Running : Boolean := True;
begin
   Setup;
   while Running loop
      Draw_Quad;
      Glfw.Windows.Context.Swap_Buffers (Main_Window'Access);
      Glfw.Input.Poll_Events;
      Running := Running and not
         (Main_Window.Key_State (Glfw.Input.Keys.Escape) = Glfw.Input.Pressed);
      Running := Running and not Main_Window.Should_Close;
    end loop;
exception
    when anError : others =>
        Put_Line ("An exceptiom occurred in Main_Loop.");
        Put_Line (Exception_Information (anError));
        raise;

end Main_Loop;
