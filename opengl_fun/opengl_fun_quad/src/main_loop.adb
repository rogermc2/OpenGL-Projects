

with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Shaders;
with GL.Objects.Vertex_Arrays;
with GL.Types;

with Glfw;
with Glfw.Input;
with Glfw.Input.Keys;
with Glfw.Windows.Context;

with Program_Loader;
with Utilities;
with Vertex_Data;

procedure Main_Loop (Main_Window :  in out Glfw.Windows.Window) is

   Quad_Vertex_Array   : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Quad_Vertex_Buffer  : GL.Objects.Buffers.Buffer;
   Render_Program      : GL.Objects.Programs.Program;

   procedure Draw_Quad is
      use GL.Types;
      use GL.Objects.Buffers;
    begin
      GL.Objects.Programs.Use_Program (Render_Program);

      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      Array_Buffer.Bind (Quad_Vertex_Buffer);

      --  Setting Size = 2 aligns OpenGL's vertex attribute stride
      --  with the 2D Vector2_Array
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

      Render_Program := Program_From
         ([Src ("src/shaders/quad_vertex_shader.glsl", Vertex_Shader),
         Src ("src/shaders/quad_fragment_shader.glsl", Fragment_Shader)]);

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
