

with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Shaders;
with GL.Objects.Vertex_Arrays;
with GL.Rasterization;
with GL.Types;

with Glfw;
with Glfw.Input;
with Glfw.Input.Keys;
with Glfw.Windows.Context;

with Program_Loader;
with Utilities;
with Vertex_Data;

procedure Main_Loop (Main_Window :  in out Glfw.Windows.Window) is

   Row_Vertex_Array   : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Row_Vertex_Buffer  : GL.Objects.Buffers.Buffer;
   Line_Vertex_Array  : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Line_Vertex_Buffer : GL.Objects.Buffers.Buffer;
   Render_Program     : GL.Objects.Programs.Program;

   procedure Draw_Lines is
      use GL.Types;
      use GL.Objects.Buffers;
    begin
      GL.Objects.Programs.Use_Program (Render_Program);

      Array_Buffer.Bind (Line_Vertex_Buffer);
      GL.Attributes.Enable_Vertex_Attrib_Array (0);

      --  second parameter, Component_Count, is the number of
      --  components per vertex 1 .. 4
      --  Draw 4 vertices as independent line segments
      GL.Attributes.Set_Vertex_Attrib_Pointer
         (0, 3, Single_Type, False, 0, 0);

      GL.Objects.Vertex_Arrays.Draw_Arrays (Lines, 0, 6);
      GL.Attributes.Disable_Vertex_Attrib_Array (0);

   exception
      when anError : others =>
         Put_Line ("An exceptiom occurred in Draw_Lines.");
         Put_Line (Exception_Information (anError));
         raise;
   end Draw_Lines;

   procedure Draw_Points is
      use GL.Types;
      use GL.Objects.Buffers;
    begin
      GL.Objects.Programs.Use_Program (Render_Program);

      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      Array_Buffer.Bind (Row_Vertex_Buffer);

      GL.Attributes.Set_Vertex_Attrib_Pointer
         (0, 2, Single_Type, False, 0, 0);

      GL.Rasterization.Set_Point_Size (10.0);
      GL.Objects.Vertex_Arrays.Draw_Arrays (Points, 0, 3);
      GL.Attributes.Disable_Vertex_Attrib_Array (0);

   exception
      when anError : others =>
         Put_Line ("An exceptiom occurred in Draw_Points.");
         Put_Line (Exception_Information (anError));
         raise;
   end Draw_Points;

   procedure Setup is
      use GL.Objects.Buffers;
      use GL.Objects.Shaders;
      use Program_Loader;
   begin
      Row_Vertex_Array.Initialize_Id;
      Row_Vertex_Array.Bind;

      Row_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Row_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Row_Vertex_Buffer_Data, Static_Draw);

      Line_Vertex_Array.Initialize_Id;
      Line_Vertex_Array.Bind;
      
      Line_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Line_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Line_Vertex_Buffer_Data, Static_Draw);

      Render_Program := Program_From
         ([Src ("src/shaders/simple_vertex_shader.glsl", Vertex_Shader),
         Src ("src/shaders/simple_fragment_shader.glsl", Fragment_Shader)]);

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
      Draw_Points;
      Draw_Lines;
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
