pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__images_test_jpg.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__images_test_jpg.adb");
pragma Suppress (Overflow_Check);
with Ada.Exceptions;

package body ada_main is

   E005 : Short_Integer; pragma Import (Ada, E005, "ada__exceptions_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "system__soft_links_E");
   E022 : Short_Integer; pragma Import (Ada, E022, "system__exception_table_E");
   E029 : Short_Integer; pragma Import (Ada, E029, "ada__numerics_E");
   E023 : Short_Integer; pragma Import (Ada, E023, "system__exceptions_E");
   E018 : Short_Integer; pragma Import (Ada, E018, "system__soft_links__initialize_E");
   E166 : Short_Integer; pragma Import (Ada, E166, "ada__containers_E");
   E122 : Short_Integer; pragma Import (Ada, E122, "ada__io_exceptions_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings_E");
   E055 : Short_Integer; pragma Import (Ada, E055, "ada__strings__utf_encoding_E");
   E097 : Short_Integer; pragma Import (Ada, E097, "interfaces__c_E");
   E099 : Short_Integer; pragma Import (Ada, E099, "interfaces__c__strings_E");
   E216 : Short_Integer; pragma Import (Ada, E216, "system__os_lib_E");
   E063 : Short_Integer; pragma Import (Ada, E063, "ada__tags_E");
   E052 : Short_Integer; pragma Import (Ada, E052, "ada__strings__text_buffers_E");
   E121 : Short_Integer; pragma Import (Ada, E121, "ada__streams_E");
   E230 : Short_Integer; pragma Import (Ada, E230, "system__file_control_block_E");
   E128 : Short_Integer; pragma Import (Ada, E128, "system__finalization_root_E");
   E119 : Short_Integer; pragma Import (Ada, E119, "ada__finalization_E");
   E229 : Short_Integer; pragma Import (Ada, E229, "system__file_io_E");
   E223 : Short_Integer; pragma Import (Ada, E223, "ada__streams__stream_io_E");
   E130 : Short_Integer; pragma Import (Ada, E130, "system__storage_pools_E");
   E116 : Short_Integer; pragma Import (Ada, E116, "system__finalization_masters_E");
   E175 : Short_Integer; pragma Import (Ada, E175, "system__storage_pools__subpools_E");
   E214 : Short_Integer; pragma Import (Ada, E214, "ada__calendar_E");
   E240 : Short_Integer; pragma Import (Ada, E240, "ada__text_io_E");
   E278 : Short_Integer; pragma Import (Ada, E278, "ada__strings__maps_E");
   E274 : Short_Integer; pragma Import (Ada, E274, "ada__strings__unbounded_E");
   E133 : Short_Integer; pragma Import (Ada, E133, "system__pool_global_E");
   E077 : Short_Integer; pragma Import (Ada, E077, "gl_E");
   E089 : Short_Integer; pragma Import (Ada, E089, "gl__types_E");
   E114 : Short_Integer; pragma Import (Ada, E114, "gl__debug_E");
   E087 : Short_Integer; pragma Import (Ada, E087, "gl__errors_E");
   E163 : Short_Integer; pragma Import (Ada, E163, "gl__objects_E");
   E192 : Short_Integer; pragma Import (Ada, E192, "gl__objects__shaders_E");
   E194 : Short_Integer; pragma Import (Ada, E194, "gl__objects__shaders__lists_E");
   E165 : Short_Integer; pragma Import (Ada, E165, "gl__objects__buffers_E");
   E184 : Short_Integer; pragma Import (Ada, E184, "gl__objects__renderbuffers_E");
   E112 : Short_Integer; pragma Import (Ada, E112, "gl__types__colors_E");
   E153 : Short_Integer; pragma Import (Ada, E153, "gl__fixed__lighting_E");
   E186 : Short_Integer; pragma Import (Ada, E186, "gl__objects__textures_E");
   E179 : Short_Integer; pragma Import (Ada, E179, "gl__objects__framebuffers_E");
   E190 : Short_Integer; pragma Import (Ada, E190, "gl__objects__programs_E");
   E306 : Short_Integer; pragma Import (Ada, E306, "gl__immediate_E");
   E296 : Short_Integer; pragma Import (Ada, E296, "gl__objects__textures__targets_E");
   E232 : Short_Integer; pragma Import (Ada, E232, "gid_E");
   E236 : Short_Integer; pragma Import (Ada, E236, "gid__buffering_E");
   E242 : Short_Integer; pragma Import (Ada, E242, "gid__color_tables_E");
   E234 : Short_Integer; pragma Import (Ada, E234, "gid__decoding_bmp_E");
   E238 : Short_Integer; pragma Import (Ada, E238, "gid__decoding_gif_E");
   E244 : Short_Integer; pragma Import (Ada, E244, "gid__decoding_jpg_E");
   E265 : Short_Integer; pragma Import (Ada, E265, "gid__decoding_png_E");
   E267 : Short_Integer; pragma Import (Ada, E267, "gid__decoding_png__huffman_E");
   E272 : Short_Integer; pragma Import (Ada, E272, "gid__decoding_pnm_E");
   E288 : Short_Integer; pragma Import (Ada, E288, "gid__decoding_tga_E");
   E290 : Short_Integer; pragma Import (Ada, E290, "gid__headers_E");
   E210 : Short_Integer; pragma Import (Ada, E210, "gl__fixed__matrix_E");
   E212 : Short_Integer; pragma Import (Ada, E212, "gl__images_E");
   E330 : Short_Integer; pragma Import (Ada, E330, "glfw_E");
   E334 : Short_Integer; pragma Import (Ada, E334, "glfw__errors_E");
   E336 : Short_Integer; pragma Import (Ada, E336, "glfw__input_E");
   E338 : Short_Integer; pragma Import (Ada, E338, "glfw__input__joysticks_E");
   E341 : Short_Integer; pragma Import (Ada, E341, "glfw__input__mouse_E");
   E343 : Short_Integer; pragma Import (Ada, E343, "glfw__monitors_E");
   E345 : Short_Integer; pragma Import (Ada, E345, "glfw__windows_E");
   E347 : Short_Integer; pragma Import (Ada, E347, "glfw__windows__context_E");
   E331 : Short_Integer; pragma Import (Ada, E331, "glfw__api_E");
   E349 : Short_Integer; pragma Import (Ada, E349, "glfw__windows__hints_E");
   E328 : Short_Integer; pragma Import (Ada, E328, "gl_test__display_backend_E");

   Sec_Default_Sized_Stacks : array (1 .. 1) of aliased System.Secondary_Stack.SS_Stack (System.Parameters.Runtime_Default_Sec_Stack_Size);

   Local_Priority_Specific_Dispatching : constant String := "";
   Local_Interrupt_States : constant String := "";

   Is_Elaborated : Boolean := False;

   procedure finalize_library is
   begin
      declare
         procedure F1;
         pragma Import (Ada, F1, "gl_test__display_backend__finalize_body");
      begin
         E328 := E328 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "glfw__windows__finalize_body");
      begin
         E345 := E345 - 1;
         F2;
      end;
      E343 := E343 - 1;
      E338 := E338 - 1;
      declare
         procedure F3;
         pragma Import (Ada, F3, "glfw__windows__finalize_spec");
      begin
         F3;
      end;
      declare
         procedure F4;
         pragma Import (Ada, F4, "glfw__monitors__finalize_spec");
      begin
         F4;
      end;
      declare
         procedure F5;
         pragma Import (Ada, F5, "glfw__input__joysticks__finalize_spec");
      begin
         F5;
      end;
      E210 := E210 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "gl__fixed__matrix__finalize_spec");
      begin
         F6;
      end;
      E232 := E232 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "gid__finalize_spec");
      begin
         F7;
      end;
      E296 := E296 - 1;
      declare
         procedure F8;
         pragma Import (Ada, F8, "gl__objects__textures__targets__finalize_spec");
      begin
         F8;
      end;
      E306 := E306 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "gl__immediate__finalize_spec");
      begin
         F9;
      end;
      declare
         procedure F10;
         pragma Import (Ada, F10, "gl__objects__textures__finalize_body");
      begin
         E186 := E186 - 1;
         F10;
      end;
      E192 := E192 - 1;
      declare
         procedure F11;
         pragma Import (Ada, F11, "gl__objects__renderbuffers__finalize_body");
      begin
         E184 := E184 - 1;
         F11;
      end;
      E190 := E190 - 1;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__objects__framebuffers__finalize_body");
      begin
         E179 := E179 - 1;
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "gl__objects__buffers__finalize_body");
      begin
         E165 := E165 - 1;
         F13;
      end;
      E153 := E153 - 1;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__debug__finalize_body");
      begin
         E114 := E114 - 1;
         F14;
      end;
      declare
         procedure F15;
         pragma Import (Ada, F15, "gl__objects__programs__finalize_spec");
      begin
         F15;
      end;
      declare
         procedure F16;
         pragma Import (Ada, F16, "gl__objects__framebuffers__finalize_spec");
      begin
         F16;
      end;
      declare
         procedure F17;
         pragma Import (Ada, F17, "gl__objects__textures__finalize_spec");
      begin
         F17;
      end;
      declare
         procedure F18;
         pragma Import (Ada, F18, "gl__fixed__lighting__finalize_spec");
      begin
         F18;
      end;
      declare
         procedure F19;
         pragma Import (Ada, F19, "gl__objects__renderbuffers__finalize_spec");
      begin
         F19;
      end;
      declare
         procedure F20;
         pragma Import (Ada, F20, "gl__objects__buffers__finalize_spec");
      begin
         F20;
      end;
      E194 := E194 - 1;
      declare
         procedure F21;
         pragma Import (Ada, F21, "gl__objects__shaders__lists__finalize_spec");
      begin
         F21;
      end;
      declare
         procedure F22;
         pragma Import (Ada, F22, "gl__objects__shaders__finalize_spec");
      begin
         F22;
      end;
      declare
         procedure F23;
         pragma Import (Ada, F23, "gl__debug__finalize_spec");
      begin
         F23;
      end;
      E133 := E133 - 1;
      declare
         procedure F24;
         pragma Import (Ada, F24, "system__pool_global__finalize_spec");
      begin
         F24;
      end;
      E274 := E274 - 1;
      declare
         procedure F25;
         pragma Import (Ada, F25, "ada__strings__unbounded__finalize_spec");
      begin
         F25;
      end;
      E240 := E240 - 1;
      declare
         procedure F26;
         pragma Import (Ada, F26, "ada__text_io__finalize_spec");
      begin
         F26;
      end;
      E175 := E175 - 1;
      declare
         procedure F27;
         pragma Import (Ada, F27, "system__storage_pools__subpools__finalize_spec");
      begin
         F27;
      end;
      E116 := E116 - 1;
      declare
         procedure F28;
         pragma Import (Ada, F28, "system__finalization_masters__finalize_spec");
      begin
         F28;
      end;
      E223 := E223 - 1;
      declare
         procedure F29;
         pragma Import (Ada, F29, "ada__streams__stream_io__finalize_spec");
      begin
         F29;
      end;
      declare
         procedure F30;
         pragma Import (Ada, F30, "system__file_io__finalize_body");
      begin
         E229 := E229 - 1;
         F30;
      end;
      declare
         procedure Reraise_Library_Exception_If_Any;
            pragma Import (Ada, Reraise_Library_Exception_If_Any, "__gnat_reraise_library_exception_if_any");
      begin
         Reraise_Library_Exception_If_Any;
      end;
   end finalize_library;

   procedure adafinal is
      procedure s_stalib_adafinal;
      pragma Import (Ada, s_stalib_adafinal, "system__standard_library__adafinal");

      procedure Runtime_Finalize;
      pragma Import (C, Runtime_Finalize, "__gnat_runtime_finalize");

   begin
      if not Is_Elaborated then
         return;
      end if;
      Is_Elaborated := False;
      Runtime_Finalize;
      s_stalib_adafinal;
   end adafinal;

   type No_Param_Proc is access procedure;
   pragma Favor_Top_Level (No_Param_Proc);

   procedure adainit is
      Main_Priority : Integer;
      pragma Import (C, Main_Priority, "__gl_main_priority");
      Time_Slice_Value : Integer;
      pragma Import (C, Time_Slice_Value, "__gl_time_slice_val");
      WC_Encoding : Character;
      pragma Import (C, WC_Encoding, "__gl_wc_encoding");
      Locking_Policy : Character;
      pragma Import (C, Locking_Policy, "__gl_locking_policy");
      Queuing_Policy : Character;
      pragma Import (C, Queuing_Policy, "__gl_queuing_policy");
      Task_Dispatching_Policy : Character;
      pragma Import (C, Task_Dispatching_Policy, "__gl_task_dispatching_policy");
      Priority_Specific_Dispatching : System.Address;
      pragma Import (C, Priority_Specific_Dispatching, "__gl_priority_specific_dispatching");
      Num_Specific_Dispatching : Integer;
      pragma Import (C, Num_Specific_Dispatching, "__gl_num_specific_dispatching");
      Main_CPU : Integer;
      pragma Import (C, Main_CPU, "__gl_main_cpu");
      Interrupt_States : System.Address;
      pragma Import (C, Interrupt_States, "__gl_interrupt_states");
      Num_Interrupt_States : Integer;
      pragma Import (C, Num_Interrupt_States, "__gl_num_interrupt_states");
      Unreserve_All_Interrupts : Integer;
      pragma Import (C, Unreserve_All_Interrupts, "__gl_unreserve_all_interrupts");
      Exception_Tracebacks : Integer;
      pragma Import (C, Exception_Tracebacks, "__gl_exception_tracebacks");
      Exception_Tracebacks_Symbolic : Integer;
      pragma Import (C, Exception_Tracebacks_Symbolic, "__gl_exception_tracebacks_symbolic");
      Detect_Blocking : Integer;
      pragma Import (C, Detect_Blocking, "__gl_detect_blocking");
      Default_Stack_Size : Integer;
      pragma Import (C, Default_Stack_Size, "__gl_default_stack_size");
      Default_Secondary_Stack_Size : System.Parameters.Size_Type;
      pragma Import (C, Default_Secondary_Stack_Size, "__gnat_default_ss_size");
      Bind_Env_Addr : System.Address;
      pragma Import (C, Bind_Env_Addr, "__gl_bind_env_addr");

      procedure Runtime_Initialize (Install_Handler : Integer);
      pragma Import (C, Runtime_Initialize, "__gnat_runtime_initialize");

      Finalize_Library_Objects : No_Param_Proc;
      pragma Import (C, Finalize_Library_Objects, "__gnat_finalize_library_objects");
      Binder_Sec_Stacks_Count : Natural;
      pragma Import (Ada, Binder_Sec_Stacks_Count, "__gnat_binder_ss_count");
      Default_Sized_SS_Pool : System.Address;
      pragma Import (Ada, Default_Sized_SS_Pool, "__gnat_default_ss_pool");

   begin
      if Is_Elaborated then
         return;
      end if;
      Is_Elaborated := True;
      Main_Priority := -1;
      Time_Slice_Value := -1;
      WC_Encoding := 'b';
      Locking_Policy := ' ';
      Queuing_Policy := ' ';
      Task_Dispatching_Policy := ' ';
      Priority_Specific_Dispatching :=
        Local_Priority_Specific_Dispatching'Address;
      Num_Specific_Dispatching := 0;
      Main_CPU := -1;
      Interrupt_States := Local_Interrupt_States'Address;
      Num_Interrupt_States := 0;
      Unreserve_All_Interrupts := 0;
      Exception_Tracebacks := 1;
      Exception_Tracebacks_Symbolic := 1;
      Detect_Blocking := 0;
      Default_Stack_Size := -1;

      ada_main'Elab_Body;
      Default_Secondary_Stack_Size := System.Parameters.Runtime_Default_Sec_Stack_Size;
      Binder_Sec_Stacks_Count := 1;
      Default_Sized_SS_Pool := Sec_Default_Sized_Stacks'Address;

      Runtime_Initialize (1);

      System.Scalar_Values.Initialize ('I', 'N');

      Finalize_Library_Objects := finalize_library'access;

      Ada.Exceptions'Elab_Spec;
      System.Soft_Links'Elab_Spec;
      System.Exception_Table'Elab_Body;
      E022 := E022 + 1;
      Ada.Numerics'Elab_Spec;
      E029 := E029 + 1;
      System.Exceptions'Elab_Spec;
      E023 := E023 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E018 := E018 + 1;
      E011 := E011 + 1;
      E005 := E005 + 1;
      Ada.Containers'Elab_Spec;
      E166 := E166 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E122 := E122 + 1;
      Ada.Strings'Elab_Spec;
      E053 := E053 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E055 := E055 + 1;
      Interfaces.C'Elab_Spec;
      E097 := E097 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E099 := E099 + 1;
      System.Os_Lib'Elab_Body;
      E216 := E216 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E063 := E063 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E052 := E052 + 1;
      Ada.Streams'Elab_Spec;
      E121 := E121 + 1;
      System.File_Control_Block'Elab_Spec;
      E230 := E230 + 1;
      System.Finalization_Root'Elab_Spec;
      E128 := E128 + 1;
      Ada.Finalization'Elab_Spec;
      E119 := E119 + 1;
      System.File_Io'Elab_Body;
      E229 := E229 + 1;
      Ada.Streams.Stream_Io'Elab_Spec;
      E223 := E223 + 1;
      System.Storage_Pools'Elab_Spec;
      E130 := E130 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E116 := E116 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E175 := E175 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E214 := E214 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E240 := E240 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E278 := E278 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E274 := E274 + 1;
      System.Pool_Global'Elab_Spec;
      E133 := E133 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E089 := E089 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      E163 := E163 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E194 := E194 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E112 := E112 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E077 := E077 + 1;
      GL.DEBUG'ELAB_BODY;
      E114 := E114 + 1;
      E087 := E087 + 1;
      E153 := E153 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E165 := E165 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E179 := E179 + 1;
      E190 := E190 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E184 := E184 + 1;
      E192 := E192 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E186 := E186 + 1;
      GL.IMMEDIATE'ELAB_SPEC;
      E306 := E306 + 1;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_SPEC;
      E296 := E296 + 1;
      GID'ELAB_SPEC;
      E236 := E236 + 1;
      E242 := E242 + 1;
      E234 := E234 + 1;
      E238 := E238 + 1;
      E244 := E244 + 1;
      GID.DECODING_PNG.HUFFMAN'ELAB_SPEC;
      E267 := E267 + 1;
      GID.DECODING_PNG'ELAB_BODY;
      E265 := E265 + 1;
      E272 := E272 + 1;
      E288 := E288 + 1;
      E290 := E290 + 1;
      GID'ELAB_BODY;
      E232 := E232 + 1;
      GL.FIXED.MATRIX'ELAB_SPEC;
      GL.FIXED.MATRIX'ELAB_BODY;
      E210 := E210 + 1;
      E212 := E212 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E331 := E331 + 1;
      E330 := E330 + 1;
      E334 := E334 + 1;
      E336 := E336 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E338 := E338 + 1;
      E341 := E341 + 1;
      Glfw.Monitors'Elab_Body;
      E343 := E343 + 1;
      Glfw.Windows'Elab_Body;
      E345 := E345 + 1;
      E347 := E347 + 1;
      E349 := E349 + 1;
      Gl_Test.Display_Backend'Elab_Body;
      E328 := E328 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_images_test_jpg");

   function main
     (argc : Integer;
      argv : System.Address;
      envp : System.Address)
      return Integer
   is
      procedure Initialize (Addr : System.Address);
      pragma Import (C, Initialize, "__gnat_initialize");

      procedure Finalize;
      pragma Import (C, Finalize, "__gnat_finalize");
      SEH : aliased array (1 .. 2) of Integer;

      Ensure_Reference : aliased System.Address := Ada_Main_Program_Name'Address;
      pragma Volatile (Ensure_Reference);

   begin
      if gnat_argc = 0 then
         gnat_argc := argc;
         gnat_argv := argv;
      end if;
      gnat_envp := envp;

      Initialize (SEH'Address);
      adainit;
      Ada_Main_Program;
      adafinal;
      Finalize;
      return (gnat_exit_status);
   end;

--  BEGIN Object file/option list
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-buffering.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-color_tables.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_bmp.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_gif.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_jpg.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_png-huffman.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_png.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_pnm.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-decoding_tga.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid-headers.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/gid.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test-display_backend.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/images_test_jpg.o
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-glfw/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-images/lib/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/gid_9.0.0_17722960/obj_debug/
   --   -L/opt/gnat-arm-elf-darwin-aarch64-14.2.0/arm-eabi/lib/
   --   -L/opt/gcc-14.2.0-3-aarch64/lib/gcc/aarch64-apple-darwin23/14.2.0/adalib/
   --   -static
   --   -lgnarl
   --   -lgnat
--  END Object file/option list   

end ada_main;
