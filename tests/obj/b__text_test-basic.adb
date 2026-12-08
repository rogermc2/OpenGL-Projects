pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__text_test-basic.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__text_test-basic.adb");
pragma Suppress (Overflow_Check);
with Ada.Exceptions;

package body ada_main is

   E006 : Short_Integer; pragma Import (Ada, E006, "ada__exceptions_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "system__soft_links_E");
   E022 : Short_Integer; pragma Import (Ada, E022, "system__exception_table_E");
   E029 : Short_Integer; pragma Import (Ada, E029, "ada__numerics_E");
   E023 : Short_Integer; pragma Import (Ada, E023, "system__exceptions_E");
   E018 : Short_Integer; pragma Import (Ada, E018, "system__soft_links__initialize_E");
   E180 : Short_Integer; pragma Import (Ada, E180, "ada__containers_E");
   E080 : Short_Integer; pragma Import (Ada, E080, "ada__io_exceptions_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings_E");
   E055 : Short_Integer; pragma Import (Ada, E055, "ada__strings__utf_encoding_E");
   E101 : Short_Integer; pragma Import (Ada, E101, "interfaces__c_E");
   E126 : Short_Integer; pragma Import (Ada, E126, "interfaces__c__strings_E");
   E094 : Short_Integer; pragma Import (Ada, E094, "system__os_lib_E");
   E063 : Short_Integer; pragma Import (Ada, E063, "ada__tags_E");
   E052 : Short_Integer; pragma Import (Ada, E052, "ada__strings__text_buffers_E");
   E079 : Short_Integer; pragma Import (Ada, E079, "ada__streams_E");
   E104 : Short_Integer; pragma Import (Ada, E104, "system__file_control_block_E");
   E092 : Short_Integer; pragma Import (Ada, E092, "system__finalization_root_E");
   E090 : Short_Integer; pragma Import (Ada, E090, "ada__finalization_E");
   E089 : Short_Integer; pragma Import (Ada, E089, "system__file_io_E");
   E147 : Short_Integer; pragma Import (Ada, E147, "system__storage_pools_E");
   E143 : Short_Integer; pragma Import (Ada, E143, "system__finalization_masters_E");
   E187 : Short_Integer; pragma Import (Ada, E187, "system__storage_pools__subpools_E");
   E226 : Short_Integer; pragma Import (Ada, E226, "ada__calendar_E");
   E077 : Short_Integer; pragma Import (Ada, E077, "ada__text_io_E");
   E234 : Short_Integer; pragma Import (Ada, E234, "ada__strings__maps_E");
   E237 : Short_Integer; pragma Import (Ada, E237, "ada__strings__maps__constants_E");
   E247 : Short_Integer; pragma Import (Ada, E247, "ada__strings__unbounded_E");
   E257 : Short_Integer; pragma Import (Ada, E257, "system__direct_io_E");
   E150 : Short_Integer; pragma Import (Ada, E150, "system__pool_global_E");
   E255 : Short_Integer; pragma Import (Ada, E255, "system__regexp_E");
   E224 : Short_Integer; pragma Import (Ada, E224, "ada__directories_E");
   E271 : Short_Integer; pragma Import (Ada, E271, "ft_E");
   E276 : Short_Integer; pragma Import (Ada, E276, "ft__faces_E");
   E283 : Short_Integer; pragma Import (Ada, E283, "ft__glyphs_E");
   E106 : Short_Integer; pragma Import (Ada, E106, "gl_E");
   E118 : Short_Integer; pragma Import (Ada, E118, "gl__types_E");
   E141 : Short_Integer; pragma Import (Ada, E141, "gl__debug_E");
   E116 : Short_Integer; pragma Import (Ada, E116, "gl__errors_E");
   E177 : Short_Integer; pragma Import (Ada, E177, "gl__objects_E");
   E204 : Short_Integer; pragma Import (Ada, E204, "gl__objects__shaders_E");
   E206 : Short_Integer; pragma Import (Ada, E206, "gl__objects__shaders__lists_E");
   E179 : Short_Integer; pragma Import (Ada, E179, "gl__objects__buffers_E");
   E196 : Short_Integer; pragma Import (Ada, E196, "gl__objects__renderbuffers_E");
   E139 : Short_Integer; pragma Import (Ada, E139, "gl__types__colors_E");
   E167 : Short_Integer; pragma Import (Ada, E167, "gl__fixed__lighting_E");
   E198 : Short_Integer; pragma Import (Ada, E198, "gl__objects__textures_E");
   E191 : Short_Integer; pragma Import (Ada, E191, "gl__objects__framebuffers_E");
   E202 : Short_Integer; pragma Import (Ada, E202, "gl__objects__programs_E");
   E259 : Short_Integer; pragma Import (Ada, E259, "gl__objects__textures__targets_E");
   E222 : Short_Integer; pragma Import (Ada, E222, "gl__files_E");
   E267 : Short_Integer; pragma Import (Ada, E267, "gl__objects__vertex_arrays_E");
   E288 : Short_Integer; pragma Import (Ada, E288, "gl__window_E");
   E269 : Short_Integer; pragma Import (Ada, E269, "gl__text_E");
   E286 : Short_Integer; pragma Import (Ada, E286, "gl__text__utf8_E");
   E293 : Short_Integer; pragma Import (Ada, E293, "glfw_E");
   E297 : Short_Integer; pragma Import (Ada, E297, "glfw__errors_E");
   E299 : Short_Integer; pragma Import (Ada, E299, "glfw__input_E");
   E301 : Short_Integer; pragma Import (Ada, E301, "glfw__input__joysticks_E");
   E304 : Short_Integer; pragma Import (Ada, E304, "glfw__input__mouse_E");
   E306 : Short_Integer; pragma Import (Ada, E306, "glfw__monitors_E");
   E308 : Short_Integer; pragma Import (Ada, E308, "glfw__windows_E");
   E310 : Short_Integer; pragma Import (Ada, E310, "glfw__windows__context_E");
   E294 : Short_Integer; pragma Import (Ada, E294, "glfw__api_E");
   E312 : Short_Integer; pragma Import (Ada, E312, "glfw__windows__hints_E");
   E291 : Short_Integer; pragma Import (Ada, E291, "gl_test__display_backend_E");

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
         E291 := E291 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "glfw__windows__finalize_body");
      begin
         E308 := E308 - 1;
         F2;
      end;
      E306 := E306 - 1;
      E301 := E301 - 1;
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
      E269 := E269 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "gl__text__finalize_spec");
      begin
         F6;
      end;
      declare
         procedure F7;
         pragma Import (Ada, F7, "gl__objects__vertex_arrays__finalize_body");
      begin
         E267 := E267 - 1;
         F7;
      end;
      declare
         procedure F8;
         pragma Import (Ada, F8, "gl__objects__vertex_arrays__finalize_spec");
      begin
         F8;
      end;
      E259 := E259 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "gl__objects__textures__targets__finalize_spec");
      begin
         F9;
      end;
      declare
         procedure F10;
         pragma Import (Ada, F10, "gl__objects__textures__finalize_body");
      begin
         E198 := E198 - 1;
         F10;
      end;
      E204 := E204 - 1;
      declare
         procedure F11;
         pragma Import (Ada, F11, "gl__objects__renderbuffers__finalize_body");
      begin
         E196 := E196 - 1;
         F11;
      end;
      E202 := E202 - 1;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__objects__framebuffers__finalize_body");
      begin
         E191 := E191 - 1;
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "gl__objects__buffers__finalize_body");
      begin
         E179 := E179 - 1;
         F13;
      end;
      E167 := E167 - 1;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__debug__finalize_body");
      begin
         E141 := E141 - 1;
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
      E206 := E206 - 1;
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
      E283 := E283 - 1;
      declare
         procedure F24;
         pragma Import (Ada, F24, "ft__glyphs__finalize_spec");
      begin
         F24;
      end;
      E276 := E276 - 1;
      E271 := E271 - 1;
      declare
         procedure F25;
         pragma Import (Ada, F25, "ft__faces__finalize_spec");
      begin
         F25;
      end;
      declare
         procedure F26;
         pragma Import (Ada, F26, "ft__finalize_spec");
      begin
         F26;
      end;
      declare
         procedure F27;
         pragma Import (Ada, F27, "ada__directories__finalize_body");
      begin
         E224 := E224 - 1;
         F27;
      end;
      declare
         procedure F28;
         pragma Import (Ada, F28, "ada__directories__finalize_spec");
      begin
         F28;
      end;
      E255 := E255 - 1;
      declare
         procedure F29;
         pragma Import (Ada, F29, "system__regexp__finalize_spec");
      begin
         F29;
      end;
      E150 := E150 - 1;
      declare
         procedure F30;
         pragma Import (Ada, F30, "system__pool_global__finalize_spec");
      begin
         F30;
      end;
      E257 := E257 - 1;
      declare
         procedure F31;
         pragma Import (Ada, F31, "system__direct_io__finalize_spec");
      begin
         F31;
      end;
      E247 := E247 - 1;
      declare
         procedure F32;
         pragma Import (Ada, F32, "ada__strings__unbounded__finalize_spec");
      begin
         F32;
      end;
      E077 := E077 - 1;
      declare
         procedure F33;
         pragma Import (Ada, F33, "ada__text_io__finalize_spec");
      begin
         F33;
      end;
      E187 := E187 - 1;
      declare
         procedure F34;
         pragma Import (Ada, F34, "system__storage_pools__subpools__finalize_spec");
      begin
         F34;
      end;
      E143 := E143 - 1;
      declare
         procedure F35;
         pragma Import (Ada, F35, "system__finalization_masters__finalize_spec");
      begin
         F35;
      end;
      declare
         procedure F36;
         pragma Import (Ada, F36, "system__file_io__finalize_body");
      begin
         E089 := E089 - 1;
         F36;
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
      E006 := E006 + 1;
      Ada.Containers'Elab_Spec;
      E180 := E180 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E080 := E080 + 1;
      Ada.Strings'Elab_Spec;
      E053 := E053 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E055 := E055 + 1;
      Interfaces.C'Elab_Spec;
      E101 := E101 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E126 := E126 + 1;
      System.Os_Lib'Elab_Body;
      E094 := E094 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E063 := E063 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E052 := E052 + 1;
      Ada.Streams'Elab_Spec;
      E079 := E079 + 1;
      System.File_Control_Block'Elab_Spec;
      E104 := E104 + 1;
      System.Finalization_Root'Elab_Spec;
      E092 := E092 + 1;
      Ada.Finalization'Elab_Spec;
      E090 := E090 + 1;
      System.File_Io'Elab_Body;
      E089 := E089 + 1;
      System.Storage_Pools'Elab_Spec;
      E147 := E147 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E143 := E143 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E187 := E187 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E226 := E226 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E077 := E077 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E234 := E234 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E237 := E237 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E247 := E247 + 1;
      System.Direct_Io'Elab_Spec;
      E257 := E257 + 1;
      System.Pool_Global'Elab_Spec;
      E150 := E150 + 1;
      System.Regexp'Elab_Spec;
      E255 := E255 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E224 := E224 + 1;
      FT'ELAB_SPEC;
      FT.FACES'ELAB_SPEC;
      E271 := E271 + 1;
      E276 := E276 + 1;
      FT.GLYPHS'ELAB_SPEC;
      E283 := E283 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E118 := E118 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      E177 := E177 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E206 := E206 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E139 := E139 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E106 := E106 + 1;
      GL.DEBUG'ELAB_BODY;
      E141 := E141 + 1;
      E116 := E116 + 1;
      E167 := E167 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E179 := E179 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E191 := E191 + 1;
      E202 := E202 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E196 := E196 + 1;
      E204 := E204 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E198 := E198 + 1;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_SPEC;
      E259 := E259 + 1;
      E222 := E222 + 1;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_SPEC;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_BODY;
      E267 := E267 + 1;
      E288 := E288 + 1;
      GL.TEXT'ELAB_SPEC;
      E286 := E286 + 1;
      GL.TEXT'ELAB_BODY;
      E269 := E269 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E294 := E294 + 1;
      E293 := E293 + 1;
      E297 := E297 + 1;
      E299 := E299 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E301 := E301 + 1;
      E304 := E304 + 1;
      Glfw.Monitors'Elab_Body;
      E306 := E306 + 1;
      Glfw.Windows'Elab_Body;
      E308 := E308 + 1;
      E310 := E310 + 1;
      E312 := E312 + 1;
      Gl_Test.Display_Backend'Elab_Body;
      E291 := E291 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_text_test__basic");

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
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/text_test.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test-display_backend.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/text_test-basic.o
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-glfw/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-text/lib/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/alire/cache/dependencies/freetypeada_0.1.0_4fd90f57/lib/
   --   -L/opt/gnat-arm-elf-darwin-aarch64-14.2.0/arm-eabi/lib/
   --   -L/opt/gcc-14.2.0-3-aarch64/lib/gcc/aarch64-apple-darwin23/14.2.0/adalib/
   --   -static
   --   -lgnat
--  END Object file/option list   

end ada_main;
