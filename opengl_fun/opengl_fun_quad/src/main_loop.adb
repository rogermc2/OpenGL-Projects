
with Ada.Exceptions; use Ada.Exceptions;
with Ada.Text_IO; use Ada.Text_IO;

with GL.Attributes;
with GL.Objects.Buffers;
with GL.Objects.Programs;
with GL.Objects.Shaders;
with GL.Objects.Textures;
with GL.Objects.Textures.Targets;
with GL.Objects.Vertex_Arrays;
with GL.Toggles;
with GL.Uniforms;
with GL.Window;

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
   Quad_Vertex_Array   : GL.Objects.Vertex_Arrays.Vertex_Array_Object;
   Quad_Vertex_Buffer  : GL.Objects.Buffers.Buffer;
   Render_Program      : GL.Objects.Programs.Program;
   Quad_Texture        : GL.Objects.Textures.Texture;
   Texture_ID          : GL.Uniforms.Uniform;
procedure Draw_Quad is
   begin
      GL.Objects.Programs.Use_Program (Render_Program);
      GL.Objects.Textures.Set_Active_Unit (0);

      GL.Attributes.Enable_Vertex_Attrib_Array (0);
      GL.Objects.Textures.Targets.Texture_2D.Bind (Quad_Texture);
      --  Set sampler to use Texture Unit 0
      GL.Uniforms.Set_Int (Texture_ID, 0);

      GL.Objects.Buffers.Array_Buffer.Bind (Quad_Vertex_Buffer);
      --  Set Size = 2 to align OpenGL's vertex attribute stride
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

   procedure Setup is
      use GL.Objects.Buffers;
      use GL.Objects.Shaders;
      use Program_Loader;
      Window_Width  : Glfw.Size;
      Window_Height : Glfw.Size;
   begin
      GL.Toggles.Disable (GL.Toggles.Cull_Face);
      -- Get_Framebuffer_Size returns (1280, 852) on Retina for a 640x426 window
      Glfw.Windows.Get_Framebuffer_Size 
         (Main_Window'Access, Window_Width, Window_Height);
      GL.Window.Set_Viewport
          (0, 0, GL.Types.Size (Window_Width), GL.Types.Size (Window_Height));
      Put_Line ("Framebuffer size: " & Window_Width'Image & " x " &
         Window_Height'Image);

      Quad_Vertex_Array.Initialize_Id;
      Quad_Vertex_Array.Bind;

      Quad_Vertex_Buffer.Initialize_Id;
      Array_Buffer.Bind (Quad_Vertex_Buffer);
      Utilities.Load_Vertex_Buffer
          (Array_Buffer, Vertex_Data.Quad_Vertex_Data, Static_Draw);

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
