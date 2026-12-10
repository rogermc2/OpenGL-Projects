
--  with Ada.Assertions; use Ada.Assertions;
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Shaders;
with GL.Objects.Vertex_Arrays;
with GL.Types;
--  with GL.Uniforms;

with Glfw;
with Glfw.Input;
with Glfw.Input.Keys;
with Glfw.Windows.Context;

with Program_Loader;
with Utilities;
with Vertex_Data;

procedure Main_Loop (Main_Window :  in out Glfw.Windows.Window) is

   Gradient_Vertex_Array  : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Solid_Vertex_Array     : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Gradient_Vertex_Buffer : GL.Objects.Buffers.Buffer;
   Solid_Vertex_Buffer    : GL.Objects.Buffers.Buffer;
   Solid_Render_Program   : GL.Objects.Programs.Program;
   Gradient_Render_Program : GL.Objects.Programs.Program;

   procedure Draw_Gradient_Triangle is
      use GL.Types;
      use GL.Objects.Buffers;
      --  use GL.Uniforms;
      --  Color_Location : GL.Uniforms.Uniform;
    begin
      GL.Objects.Programs.Use_Program (Gradient_Render_Program);

      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      Array_Buffer.Bind (Gradient_Vertex_Buffer);

      GL.Attributes.Set_Vertex_Attrib_Pointer
         (0, 2, Single_Type, False, 0, 0);
      --  Color_Location :=
      --     GL.Objects.Programs.Uniform_Location (Gradient_Render_Program, "u_Colour");
      --     Assert (Color_Location >= 0,
      --     "Invalid uniform location for u_Colour: " &
      --  GL.Uniforms.Uniform'Image (Color_Location));

   --  Send the parameter value to the GPU
      --  GL.Uniforms.Set_Single 
      --     (Color_Location, Vertex_Data.Gradient_Colour_Data);
      --  Set_Single (Color_Location, Singles.Vector4'(1.0, 0.5, 0.2, 1.0));

      GL.Objects.Vertex_Arrays.Draw_Arrays (Triangles, 0, 3);
      GL.Attributes.Disable_Vertex_Attrib_Array (0);

   exception
      when anError : others =>
         Put_Line ("An exceptiom occurred in Draw_Gradient_Triangle.");
         Put_Line (Exception_Information (anError));
         raise;
   end Draw_Gradient_Triangle;

   procedure Draw_Solid_Triangle is
      use GL.Types;
      use GL.Objects.Buffers;
    begin
      GL.Objects.Programs.Use_Program (Solid_Render_Program);

      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      Array_Buffer.Bind (Solid_Vertex_Buffer);

      GL.Attributes.Set_Vertex_Attrib_Pointer
         (0, 2, Single_Type, False, 0, 0);

      GL.Objects.Vertex_Arrays.Draw_Arrays (Triangles, 0, 3);
      GL.Attributes.Disable_Vertex_Attrib_Array (0);

   exception
      when anError : others =>
         Put_Line ("An exceptiom occurred in Draw_Solid_Triangle.");
         Put_Line (Exception_Information (anError));
         raise;
   end Draw_Solid_Triangle;

   procedure Setup is
      use GL.Objects.Buffers;
      use GL.Objects.Shaders;
      use Program_Loader;
   begin
      Solid_Vertex_Array.Initialize_Id;
      Solid_Vertex_Array.Bind;
      Solid_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Solid_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Solid_Vertex_Data, Static_Draw);

      Gradient_Vertex_Array.Initialize_Id;
      Gradient_Vertex_Array.Bind;
      Gradient_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Gradient_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Gradient_Vertex_Data, Static_Draw);
      Put_Line ("Gradient vertex data loaded.");

      Solid_Render_Program := Program_From
         ([Src ("src/shaders/vertex_shader.glsl", Vertex_Shader),
         Src ("src/shaders/fragment_shader_1.glsl", Fragment_Shader)]);
      Put_Line ("Solid render program initialized.");

      Gradient_Render_Program := Program_From
         ([Src ("src/shaders/vertex_shader.glsl", Vertex_Shader),
         Src ("src/shaders/fragment_shader_2.glsl", Fragment_Shader)]);
      Put_Line ("Gradient render program initialized.");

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
      Draw_Solid_Triangle;
      Draw_Gradient_Triangle;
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
