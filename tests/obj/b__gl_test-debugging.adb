pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__gl_test-debugging.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__gl_test-debugging.adb");
pragma Suppress (Overflow_Check);
with Ada.Exceptions;

package body ada_main is

   E006 : Short_Integer; pragma Import (Ada, E006, "ada__exceptions_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "system__soft_links_E");
   E022 : Short_Integer; pragma Import (Ada, E022, "system__exception_table_E");
   E029 : Short_Integer; pragma Import (Ada, E029, "ada__numerics_E");
   E023 : Short_Integer; pragma Import (Ada, E023, "system__exceptions_E");
   E018 : Short_Integer; pragma Import (Ada, E018, "system__soft_links__initialize_E");
   E182 : Short_Integer; pragma Import (Ada, E182, "ada__containers_E");
   E080 : Short_Integer; pragma Import (Ada, E080, "ada__io_exceptions_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings_E");
   E055 : Short_Integer; pragma Import (Ada, E055, "ada__strings__utf_encoding_E");
   E101 : Short_Integer; pragma Import (Ada, E101, "interfaces__c_E");
   E128 : Short_Integer; pragma Import (Ada, E128, "interfaces__c__strings_E");
   E094 : Short_Integer; pragma Import (Ada, E094, "system__os_lib_E");
   E063 : Short_Integer; pragma Import (Ada, E063, "ada__tags_E");
   E052 : Short_Integer; pragma Import (Ada, E052, "ada__strings__text_buffers_E");
   E079 : Short_Integer; pragma Import (Ada, E079, "ada__streams_E");
   E104 : Short_Integer; pragma Import (Ada, E104, "system__file_control_block_E");
   E092 : Short_Integer; pragma Import (Ada, E092, "system__finalization_root_E");
   E090 : Short_Integer; pragma Import (Ada, E090, "ada__finalization_E");
   E089 : Short_Integer; pragma Import (Ada, E089, "system__file_io_E");
   E149 : Short_Integer; pragma Import (Ada, E149, "system__storage_pools_E");
   E145 : Short_Integer; pragma Import (Ada, E145, "system__finalization_masters_E");
   E189 : Short_Integer; pragma Import (Ada, E189, "system__storage_pools__subpools_E");
   E228 : Short_Integer; pragma Import (Ada, E228, "ada__calendar_E");
   E077 : Short_Integer; pragma Import (Ada, E077, "ada__text_io_E");
   E106 : Short_Integer; pragma Import (Ada, E106, "ada__text_io__text_streams_E");
   E236 : Short_Integer; pragma Import (Ada, E236, "ada__strings__maps_E");
   E239 : Short_Integer; pragma Import (Ada, E239, "ada__strings__maps__constants_E");
   E249 : Short_Integer; pragma Import (Ada, E249, "ada__strings__unbounded_E");
   E259 : Short_Integer; pragma Import (Ada, E259, "system__direct_io_E");
   E152 : Short_Integer; pragma Import (Ada, E152, "system__pool_global_E");
   E257 : Short_Integer; pragma Import (Ada, E257, "system__regexp_E");
   E226 : Short_Integer; pragma Import (Ada, E226, "ada__directories_E");
   E108 : Short_Integer; pragma Import (Ada, E108, "gl_E");
   E120 : Short_Integer; pragma Import (Ada, E120, "gl__types_E");
   E143 : Short_Integer; pragma Import (Ada, E143, "gl__debug_E");
   E118 : Short_Integer; pragma Import (Ada, E118, "gl__errors_E");
   E179 : Short_Integer; pragma Import (Ada, E179, "gl__objects_E");
   E206 : Short_Integer; pragma Import (Ada, E206, "gl__objects__shaders_E");
   E208 : Short_Integer; pragma Import (Ada, E208, "gl__objects__shaders__lists_E");
   E181 : Short_Integer; pragma Import (Ada, E181, "gl__objects__buffers_E");
   E198 : Short_Integer; pragma Import (Ada, E198, "gl__objects__renderbuffers_E");
   E141 : Short_Integer; pragma Import (Ada, E141, "gl__types__colors_E");
   E169 : Short_Integer; pragma Import (Ada, E169, "gl__fixed__lighting_E");
   E200 : Short_Integer; pragma Import (Ada, E200, "gl__objects__textures_E");
   E193 : Short_Integer; pragma Import (Ada, E193, "gl__objects__framebuffers_E");
   E204 : Short_Integer; pragma Import (Ada, E204, "gl__objects__programs_E");
   E224 : Short_Integer; pragma Import (Ada, E224, "gl__files_E");
   E261 : Short_Integer; pragma Import (Ada, E261, "gl__objects__vertex_arrays_E");
   E266 : Short_Integer; pragma Import (Ada, E266, "glfw_E");
   E270 : Short_Integer; pragma Import (Ada, E270, "glfw__errors_E");
   E272 : Short_Integer; pragma Import (Ada, E272, "glfw__input_E");
   E274 : Short_Integer; pragma Import (Ada, E274, "glfw__input__joysticks_E");
   E277 : Short_Integer; pragma Import (Ada, E277, "glfw__input__mouse_E");
   E279 : Short_Integer; pragma Import (Ada, E279, "glfw__monitors_E");
   E281 : Short_Integer; pragma Import (Ada, E281, "glfw__windows_E");
   E283 : Short_Integer; pragma Import (Ada, E283, "glfw__windows__context_E");
   E267 : Short_Integer; pragma Import (Ada, E267, "glfw__api_E");
   E285 : Short_Integer; pragma Import (Ada, E285, "glfw__windows__hints_E");
   E264 : Short_Integer; pragma Import (Ada, E264, "gl_test__display_backend_E");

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
         E264 := E264 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "glfw__windows__finalize_body");
      begin
         E281 := E281 - 1;
         F2;
      end;
      E279 := E279 - 1;
      E274 := E274 - 1;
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
      declare
         procedure F6;
         pragma Import (Ada, F6, "gl__objects__vertex_arrays__finalize_body");
      begin
         E261 := E261 - 1;
         F6;
      end;
      declare
         procedure F7;
         pragma Import (Ada, F7, "gl__objects__vertex_arrays__finalize_spec");
      begin
         F7;
      end;
      declare
         procedure F8;
         pragma Import (Ada, F8, "gl__objects__textures__finalize_body");
      begin
         E200 := E200 - 1;
         F8;
      end;
      E206 := E206 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "gl__objects__renderbuffers__finalize_body");
      begin
         E198 := E198 - 1;
         F9;
      end;
      E204 := E204 - 1;
      declare
         procedure F10;
         pragma Import (Ada, F10, "gl__objects__framebuffers__finalize_body");
      begin
         E193 := E193 - 1;
         F10;
      end;
      declare
         procedure F11;
         pragma Import (Ada, F11, "gl__objects__buffers__finalize_body");
      begin
         E181 := E181 - 1;
         F11;
      end;
      E169 := E169 - 1;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__debug__finalize_body");
      begin
         E143 := E143 - 1;
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "gl__objects__programs__finalize_spec");
      begin
         F13;
      end;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__objects__framebuffers__finalize_spec");
      begin
         F14;
      end;
      declare
         procedure F15;
         pragma Import (Ada, F15, "gl__objects__textures__finalize_spec");
      begin
         F15;
      end;
      declare
         procedure F16;
         pragma Import (Ada, F16, "gl__fixed__lighting__finalize_spec");
      begin
         F16;
      end;
      declare
         procedure F17;
         pragma Import (Ada, F17, "gl__objects__renderbuffers__finalize_spec");
      begin
         F17;
      end;
      declare
         procedure F18;
         pragma Import (Ada, F18, "gl__objects__buffers__finalize_spec");
      begin
         F18;
      end;
      E208 := E208 - 1;
      declare
         procedure F19;
         pragma Import (Ada, F19, "gl__objects__shaders__lists__finalize_spec");
      begin
         F19;
      end;
      declare
         procedure F20;
         pragma Import (Ada, F20, "gl__objects__shaders__finalize_spec");
      begin
         F20;
      end;
      declare
         procedure F21;
         pragma Import (Ada, F21, "gl__debug__finalize_spec");
      begin
         F21;
      end;
      declare
         procedure F22;
         pragma Import (Ada, F22, "ada__directories__finalize_body");
      begin
         E226 := E226 - 1;
         F22;
      end;
      declare
         procedure F23;
         pragma Import (Ada, F23, "ada__directories__finalize_spec");
      begin
         F23;
      end;
      E257 := E257 - 1;
      declare
         procedure F24;
         pragma Import (Ada, F24, "system__regexp__finalize_spec");
      begin
         F24;
      end;
      E152 := E152 - 1;
      declare
         procedure F25;
         pragma Import (Ada, F25, "system__pool_global__finalize_spec");
      begin
         F25;
      end;
      E259 := E259 - 1;
      declare
         procedure F26;
         pragma Import (Ada, F26, "system__direct_io__finalize_spec");
      begin
         F26;
      end;
      E249 := E249 - 1;
      declare
         procedure F27;
         pragma Import (Ada, F27, "ada__strings__unbounded__finalize_spec");
      begin
         F27;
      end;
      E077 := E077 - 1;
      declare
         procedure F28;
         pragma Import (Ada, F28, "ada__text_io__finalize_spec");
      begin
         F28;
      end;
      E189 := E189 - 1;
      declare
         procedure F29;
         pragma Import (Ada, F29, "system__storage_pools__subpools__finalize_spec");
      begin
         F29;
      end;
      E145 := E145 - 1;
      declare
         procedure F30;
         pragma Import (Ada, F30, "system__finalization_masters__finalize_spec");
      begin
         F30;
      end;
      declare
         procedure F31;
         pragma Import (Ada, F31, "system__file_io__finalize_body");
      begin
         E089 := E089 - 1;
         F31;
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
      E182 := E182 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E080 := E080 + 1;
      Ada.Strings'Elab_Spec;
      E053 := E053 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E055 := E055 + 1;
      Interfaces.C'Elab_Spec;
      E101 := E101 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E128 := E128 + 1;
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
      E149 := E149 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E145 := E145 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E189 := E189 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E228 := E228 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E077 := E077 + 1;
      Ada.Text_Io.Text_Streams'Elab_Spec;
      E106 := E106 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E236 := E236 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E239 := E239 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E249 := E249 + 1;
      System.Direct_Io'Elab_Spec;
      E259 := E259 + 1;
      System.Pool_Global'Elab_Spec;
      E152 := E152 + 1;
      System.Regexp'Elab_Spec;
      E257 := E257 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E226 := E226 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E120 := E120 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      E179 := E179 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E208 := E208 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E141 := E141 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E108 := E108 + 1;
      GL.DEBUG'ELAB_BODY;
      E143 := E143 + 1;
      E118 := E118 + 1;
      E169 := E169 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E181 := E181 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E193 := E193 + 1;
      E204 := E204 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E198 := E198 + 1;
      E206 := E206 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E200 := E200 + 1;
      E224 := E224 + 1;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_SPEC;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_BODY;
      E261 := E261 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E267 := E267 + 1;
      E266 := E266 + 1;
      E270 := E270 + 1;
      E272 := E272 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E274 := E274 + 1;
      E277 := E277 + 1;
      Glfw.Monitors'Elab_Body;
      E279 := E279 + 1;
      Glfw.Windows'Elab_Body;
      E281 := E281 + 1;
      E283 := E283 + 1;
      E285 := E285 + 1;
      Gl_Test.Display_Backend'Elab_Body;
      E264 := E264 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_gl_test__debugging");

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
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test-display_backend.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test-debugging.o
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-glfw/lib/
   --   -L/opt/gnat-arm-elf-darwin-aarch64-14.2.0/arm-eabi/lib/
   --   -L/opt/gcc-14.2.0-3-aarch64/lib/gcc/aarch64-apple-darwin23/14.2.0/adalib/
   --   -static
   --   -lgnat
--  END Object file/option list   

end ada_main;
