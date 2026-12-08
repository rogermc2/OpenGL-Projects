pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__glfw_test-monitors.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__glfw_test-monitors.adb");
pragma Suppress (Overflow_Check);
with Ada.Exceptions;

package body ada_main is

   E016 : Short_Integer; pragma Import (Ada, E016, "ada__exceptions_E");
   E012 : Short_Integer; pragma Import (Ada, E012, "system__soft_links_E");
   E010 : Short_Integer; pragma Import (Ada, E010, "system__exception_table_E");
   E025 : Short_Integer; pragma Import (Ada, E025, "ada__numerics_E");
   E019 : Short_Integer; pragma Import (Ada, E019, "system__exceptions_E");
   E051 : Short_Integer; pragma Import (Ada, E051, "system__soft_links__initialize_E");
   E197 : Short_Integer; pragma Import (Ada, E197, "ada__containers_E");
   E080 : Short_Integer; pragma Import (Ada, E080, "ada__io_exceptions_E");
   E007 : Short_Integer; pragma Import (Ada, E007, "ada__strings_E");
   E055 : Short_Integer; pragma Import (Ada, E055, "ada__strings__utf_encoding_E");
   E101 : Short_Integer; pragma Import (Ada, E101, "interfaces__c_E");
   E112 : Short_Integer; pragma Import (Ada, E112, "interfaces__c__strings_E");
   E094 : Short_Integer; pragma Import (Ada, E094, "system__os_lib_E");
   E063 : Short_Integer; pragma Import (Ada, E063, "ada__tags_E");
   E006 : Short_Integer; pragma Import (Ada, E006, "ada__strings__text_buffers_E");
   E079 : Short_Integer; pragma Import (Ada, E079, "ada__streams_E");
   E104 : Short_Integer; pragma Import (Ada, E104, "system__file_control_block_E");
   E092 : Short_Integer; pragma Import (Ada, E092, "system__finalization_root_E");
   E090 : Short_Integer; pragma Import (Ada, E090, "ada__finalization_E");
   E089 : Short_Integer; pragma Import (Ada, E089, "system__file_io_E");
   E172 : Short_Integer; pragma Import (Ada, E172, "system__storage_pools_E");
   E168 : Short_Integer; pragma Import (Ada, E168, "system__finalization_masters_E");
   E204 : Short_Integer; pragma Import (Ada, E204, "system__storage_pools__subpools_E");
   E077 : Short_Integer; pragma Import (Ada, E077, "ada__text_io_E");
   E175 : Short_Integer; pragma Import (Ada, E175, "system__pool_global_E");
   E133 : Short_Integer; pragma Import (Ada, E133, "gl_E");
   E145 : Short_Integer; pragma Import (Ada, E145, "gl__types_E");
   E166 : Short_Integer; pragma Import (Ada, E166, "gl__debug_E");
   E143 : Short_Integer; pragma Import (Ada, E143, "gl__errors_E");
   E194 : Short_Integer; pragma Import (Ada, E194, "gl__objects_E");
   E221 : Short_Integer; pragma Import (Ada, E221, "gl__objects__shaders_E");
   E223 : Short_Integer; pragma Import (Ada, E223, "gl__objects__shaders__lists_E");
   E196 : Short_Integer; pragma Import (Ada, E196, "gl__objects__buffers_E");
   E213 : Short_Integer; pragma Import (Ada, E213, "gl__objects__renderbuffers_E");
   E164 : Short_Integer; pragma Import (Ada, E164, "gl__types__colors_E");
   E184 : Short_Integer; pragma Import (Ada, E184, "gl__fixed__lighting_E");
   E215 : Short_Integer; pragma Import (Ada, E215, "gl__objects__textures_E");
   E208 : Short_Integer; pragma Import (Ada, E208, "gl__objects__framebuffers_E");
   E219 : Short_Integer; pragma Import (Ada, E219, "gl__objects__programs_E");
   E106 : Short_Integer; pragma Import (Ada, E106, "glfw_E");
   E110 : Short_Integer; pragma Import (Ada, E110, "glfw__errors_E");
   E114 : Short_Integer; pragma Import (Ada, E114, "glfw__input_E");
   E116 : Short_Integer; pragma Import (Ada, E116, "glfw__input__joysticks_E");
   E127 : Short_Integer; pragma Import (Ada, E127, "glfw__input__mouse_E");
   E129 : Short_Integer; pragma Import (Ada, E129, "glfw__monitors_E");
   E131 : Short_Integer; pragma Import (Ada, E131, "glfw__windows_E");
   E239 : Short_Integer; pragma Import (Ada, E239, "glfw__windows__context_E");
   E107 : Short_Integer; pragma Import (Ada, E107, "glfw__api_E");
   E241 : Short_Integer; pragma Import (Ada, E241, "glfw_test_E");

   Sec_Default_Sized_Stacks : array (1 .. 1) of aliased System.Secondary_Stack.SS_Stack (System.Parameters.Runtime_Default_Sec_Stack_Size);

   Local_Priority_Specific_Dispatching : constant String := "";
   Local_Interrupt_States : constant String := "";

   Is_Elaborated : Boolean := False;

   procedure finalize_library is
   begin
      declare
         procedure F1;
         pragma Import (Ada, F1, "glfw__windows__finalize_body");
      begin
         E131 := E131 - 1;
         F1;
      end;
      E129 := E129 - 1;
      E116 := E116 - 1;
      declare
         procedure F2;
         pragma Import (Ada, F2, "glfw__windows__finalize_spec");
      begin
         F2;
      end;
      declare
         procedure F3;
         pragma Import (Ada, F3, "glfw__monitors__finalize_spec");
      begin
         F3;
      end;
      declare
         procedure F4;
         pragma Import (Ada, F4, "glfw__input__joysticks__finalize_spec");
      begin
         F4;
      end;
      declare
         procedure F5;
         pragma Import (Ada, F5, "gl__objects__textures__finalize_body");
      begin
         E215 := E215 - 1;
         F5;
      end;
      E221 := E221 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "gl__objects__renderbuffers__finalize_body");
      begin
         E213 := E213 - 1;
         F6;
      end;
      E219 := E219 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "gl__objects__framebuffers__finalize_body");
      begin
         E208 := E208 - 1;
         F7;
      end;
      declare
         procedure F8;
         pragma Import (Ada, F8, "gl__objects__buffers__finalize_body");
      begin
         E196 := E196 - 1;
         F8;
      end;
      E184 := E184 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "gl__debug__finalize_body");
      begin
         E166 := E166 - 1;
         F9;
      end;
      declare
         procedure F10;
         pragma Import (Ada, F10, "gl__objects__programs__finalize_spec");
      begin
         F10;
      end;
      declare
         procedure F11;
         pragma Import (Ada, F11, "gl__objects__framebuffers__finalize_spec");
      begin
         F11;
      end;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__objects__textures__finalize_spec");
      begin
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "gl__fixed__lighting__finalize_spec");
      begin
         F13;
      end;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__objects__renderbuffers__finalize_spec");
      begin
         F14;
      end;
      declare
         procedure F15;
         pragma Import (Ada, F15, "gl__objects__buffers__finalize_spec");
      begin
         F15;
      end;
      E223 := E223 - 1;
      declare
         procedure F16;
         pragma Import (Ada, F16, "gl__objects__shaders__lists__finalize_spec");
      begin
         F16;
      end;
      declare
         procedure F17;
         pragma Import (Ada, F17, "gl__objects__shaders__finalize_spec");
      begin
         F17;
      end;
      declare
         procedure F18;
         pragma Import (Ada, F18, "gl__debug__finalize_spec");
      begin
         F18;
      end;
      E175 := E175 - 1;
      declare
         procedure F19;
         pragma Import (Ada, F19, "system__pool_global__finalize_spec");
      begin
         F19;
      end;
      E077 := E077 - 1;
      declare
         procedure F20;
         pragma Import (Ada, F20, "ada__text_io__finalize_spec");
      begin
         F20;
      end;
      E204 := E204 - 1;
      declare
         procedure F21;
         pragma Import (Ada, F21, "system__storage_pools__subpools__finalize_spec");
      begin
         F21;
      end;
      E168 := E168 - 1;
      declare
         procedure F22;
         pragma Import (Ada, F22, "system__finalization_masters__finalize_spec");
      begin
         F22;
      end;
      declare
         procedure F23;
         pragma Import (Ada, F23, "system__file_io__finalize_body");
      begin
         E089 := E089 - 1;
         F23;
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
      E010 := E010 + 1;
      Ada.Numerics'Elab_Spec;
      E025 := E025 + 1;
      System.Exceptions'Elab_Spec;
      E019 := E019 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E051 := E051 + 1;
      E012 := E012 + 1;
      E016 := E016 + 1;
      Ada.Containers'Elab_Spec;
      E197 := E197 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E080 := E080 + 1;
      Ada.Strings'Elab_Spec;
      E007 := E007 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E055 := E055 + 1;
      Interfaces.C'Elab_Spec;
      E101 := E101 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E112 := E112 + 1;
      System.Os_Lib'Elab_Body;
      E094 := E094 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E063 := E063 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E006 := E006 + 1;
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
      E172 := E172 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E168 := E168 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E204 := E204 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E077 := E077 + 1;
      System.Pool_Global'Elab_Spec;
      E175 := E175 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E145 := E145 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      E194 := E194 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E223 := E223 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E164 := E164 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E133 := E133 + 1;
      GL.DEBUG'ELAB_BODY;
      E166 := E166 + 1;
      E143 := E143 + 1;
      E184 := E184 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E196 := E196 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E208 := E208 + 1;
      E219 := E219 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E213 := E213 + 1;
      E221 := E221 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E215 := E215 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E107 := E107 + 1;
      E106 := E106 + 1;
      E110 := E110 + 1;
      E114 := E114 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E116 := E116 + 1;
      E127 := E127 + 1;
      Glfw.Monitors'Elab_Body;
      E129 := E129 + 1;
      Glfw.Windows'Elab_Body;
      E131 := E131 + 1;
      E239 := E239 + 1;
      E241 := E241 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_glfw_test__monitors");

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
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/glfw_test.o
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/glfw_test-monitors.o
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
