pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__gl_test-vbos.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__gl_test-vbos.adb");
pragma Suppress (Overflow_Check);
with Ada.Exceptions;

package body ada_main is

   E008 : Short_Integer; pragma Import (Ada, E008, "ada__exceptions_E");
   E013 : Short_Integer; pragma Import (Ada, E013, "system__soft_links_E");
   E024 : Short_Integer; pragma Import (Ada, E024, "system__exception_table_E");
   E031 : Short_Integer; pragma Import (Ada, E031, "ada__numerics_E");
   E025 : Short_Integer; pragma Import (Ada, E025, "system__exceptions_E");
   E020 : Short_Integer; pragma Import (Ada, E020, "system__soft_links__initialize_E");
   E179 : Short_Integer; pragma Import (Ada, E179, "ada__containers_E");
   E138 : Short_Integer; pragma Import (Ada, E138, "ada__io_exceptions_E");
   E073 : Short_Integer; pragma Import (Ada, E073, "ada__strings_E");
   E075 : Short_Integer; pragma Import (Ada, E075, "ada__strings__utf_encoding_E");
   E054 : Short_Integer; pragma Import (Ada, E054, "interfaces__c_E");
   E115 : Short_Integer; pragma Import (Ada, E115, "interfaces__c__strings_E");
   E056 : Short_Integer; pragma Import (Ada, E056, "system__os_lib_E");
   E083 : Short_Integer; pragma Import (Ada, E083, "ada__tags_E");
   E072 : Short_Integer; pragma Import (Ada, E072, "ada__strings__text_buffers_E");
   E137 : Short_Integer; pragma Import (Ada, E137, "ada__streams_E");
   E255 : Short_Integer; pragma Import (Ada, E255, "system__file_control_block_E");
   E144 : Short_Integer; pragma Import (Ada, E144, "system__finalization_root_E");
   E135 : Short_Integer; pragma Import (Ada, E135, "ada__finalization_E");
   E254 : Short_Integer; pragma Import (Ada, E254, "system__file_io_E");
   E146 : Short_Integer; pragma Import (Ada, E146, "system__storage_pools_E");
   E132 : Short_Integer; pragma Import (Ada, E132, "system__finalization_masters_E");
   E186 : Short_Integer; pragma Import (Ada, E186, "system__storage_pools__subpools_E");
   E006 : Short_Integer; pragma Import (Ada, E006, "ada__calendar_E");
   E070 : Short_Integer; pragma Import (Ada, E070, "ada__calendar__delays_E");
   E250 : Short_Integer; pragma Import (Ada, E250, "ada__text_io_E");
   E149 : Short_Integer; pragma Import (Ada, E149, "system__pool_global_E");
   E095 : Short_Integer; pragma Import (Ada, E095, "gl_E");
   E107 : Short_Integer; pragma Import (Ada, E107, "gl__types_E");
   E130 : Short_Integer; pragma Import (Ada, E130, "gl__debug_E");
   E105 : Short_Integer; pragma Import (Ada, E105, "gl__errors_E");
   E176 : Short_Integer; pragma Import (Ada, E176, "gl__objects_E");
   E203 : Short_Integer; pragma Import (Ada, E203, "gl__objects__shaders_E");
   E205 : Short_Integer; pragma Import (Ada, E205, "gl__objects__shaders__lists_E");
   E178 : Short_Integer; pragma Import (Ada, E178, "gl__objects__buffers_E");
   E195 : Short_Integer; pragma Import (Ada, E195, "gl__objects__renderbuffers_E");
   E128 : Short_Integer; pragma Import (Ada, E128, "gl__types__colors_E");
   E166 : Short_Integer; pragma Import (Ada, E166, "gl__fixed__lighting_E");
   E197 : Short_Integer; pragma Import (Ada, E197, "gl__objects__textures_E");
   E190 : Short_Integer; pragma Import (Ada, E190, "gl__objects__framebuffers_E");
   E201 : Short_Integer; pragma Import (Ada, E201, "gl__objects__programs_E");
   E223 : Short_Integer; pragma Import (Ada, E223, "gl__immediate_E");
   E221 : Short_Integer; pragma Import (Ada, E221, "gl__fixed__matrix_E");
   E257 : Short_Integer; pragma Import (Ada, E257, "glfw_E");
   E261 : Short_Integer; pragma Import (Ada, E261, "glfw__errors_E");
   E263 : Short_Integer; pragma Import (Ada, E263, "glfw__input_E");
   E265 : Short_Integer; pragma Import (Ada, E265, "glfw__input__joysticks_E");
   E268 : Short_Integer; pragma Import (Ada, E268, "glfw__input__mouse_E");
   E270 : Short_Integer; pragma Import (Ada, E270, "glfw__monitors_E");
   E272 : Short_Integer; pragma Import (Ada, E272, "glfw__windows_E");
   E274 : Short_Integer; pragma Import (Ada, E274, "glfw__windows__context_E");
   E258 : Short_Integer; pragma Import (Ada, E258, "glfw__api_E");
   E276 : Short_Integer; pragma Import (Ada, E276, "glfw__windows__hints_E");
   E248 : Short_Integer; pragma Import (Ada, E248, "gl_test__display_backend_E");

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
         E248 := E248 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "glfw__windows__finalize_body");
      begin
         E272 := E272 - 1;
         F2;
      end;
      E270 := E270 - 1;
      E265 := E265 - 1;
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
      E221 := E221 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "gl__fixed__matrix__finalize_spec");
      begin
         F6;
      end;
      E223 := E223 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "gl__immediate__finalize_spec");
      begin
         F7;
      end;
      declare
         procedure F8;
         pragma Import (Ada, F8, "gl__objects__textures__finalize_body");
      begin
         E197 := E197 - 1;
         F8;
      end;
      E203 := E203 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "gl__objects__renderbuffers__finalize_body");
      begin
         E195 := E195 - 1;
         F9;
      end;
      E201 := E201 - 1;
      declare
         procedure F10;
         pragma Import (Ada, F10, "gl__objects__framebuffers__finalize_body");
      begin
         E190 := E190 - 1;
         F10;
      end;
      declare
         procedure F11;
         pragma Import (Ada, F11, "gl__objects__buffers__finalize_body");
      begin
         E178 := E178 - 1;
         F11;
      end;
      E166 := E166 - 1;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__debug__finalize_body");
      begin
         E130 := E130 - 1;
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
      E205 := E205 - 1;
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
      E149 := E149 - 1;
      declare
         procedure F22;
         pragma Import (Ada, F22, "system__pool_global__finalize_spec");
      begin
         F22;
      end;
      E250 := E250 - 1;
      declare
         procedure F23;
         pragma Import (Ada, F23, "ada__text_io__finalize_spec");
      begin
         F23;
      end;
      E186 := E186 - 1;
      declare
         procedure F24;
         pragma Import (Ada, F24, "system__storage_pools__subpools__finalize_spec");
      begin
         F24;
      end;
      E132 := E132 - 1;
      declare
         procedure F25;
         pragma Import (Ada, F25, "system__finalization_masters__finalize_spec");
      begin
         F25;
      end;
      declare
         procedure F26;
         pragma Import (Ada, F26, "system__file_io__finalize_body");
      begin
         E254 := E254 - 1;
         F26;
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
      E024 := E024 + 1;
      Ada.Numerics'Elab_Spec;
      E031 := E031 + 1;
      System.Exceptions'Elab_Spec;
      E025 := E025 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E020 := E020 + 1;
      E013 := E013 + 1;
      E008 := E008 + 1;
      Ada.Containers'Elab_Spec;
      E179 := E179 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E138 := E138 + 1;
      Ada.Strings'Elab_Spec;
      E073 := E073 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E075 := E075 + 1;
      Interfaces.C'Elab_Spec;
      E054 := E054 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E115 := E115 + 1;
      System.Os_Lib'Elab_Body;
      E056 := E056 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E083 := E083 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E072 := E072 + 1;
      Ada.Streams'Elab_Spec;
      E137 := E137 + 1;
      System.File_Control_Block'Elab_Spec;
      E255 := E255 + 1;
      System.Finalization_Root'Elab_Spec;
      E144 := E144 + 1;
      Ada.Finalization'Elab_Spec;
      E135 := E135 + 1;
      System.File_Io'Elab_Body;
      E254 := E254 + 1;
      System.Storage_Pools'Elab_Spec;
      E146 := E146 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E132 := E132 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E186 := E186 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E006 := E006 + 1;
      Ada.Calendar.Delays'Elab_Body;
      E070 := E070 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E250 := E250 + 1;
      System.Pool_Global'Elab_Spec;
      E149 := E149 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E107 := E107 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      E176 := E176 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E205 := E205 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E128 := E128 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E095 := E095 + 1;
      GL.DEBUG'ELAB_BODY;
      E130 := E130 + 1;
      E105 := E105 + 1;
      E166 := E166 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E178 := E178 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E190 := E190 + 1;
      E201 := E201 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E195 := E195 + 1;
      E203 := E203 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E197 := E197 + 1;
      GL.IMMEDIATE'ELAB_SPEC;
      E223 := E223 + 1;
      GL.FIXED.MATRIX'ELAB_SPEC;
      GL.FIXED.MATRIX'ELAB_BODY;
      E221 := E221 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E258 := E258 + 1;
      E257 := E257 + 1;
      E261 := E261 + 1;
      E263 := E263 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E265 := E265 + 1;
      E268 := E268 + 1;
      Glfw.Monitors'Elab_Body;
      E270 := E270 + 1;
      Glfw.Windows'Elab_Body;
      E272 := E272 + 1;
      E274 := E274 + 1;
      E276 := E276 + 1;
      Gl_Test.Display_Backend'Elab_Body;
      E248 := E248 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_gl_test__vbos");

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
   --   /System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/gl_test-vbos.o
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Projects/opengl_projects/tests/obj/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-glfw/lib/
   --   -L/opt/gnat-arm-elf-darwin-aarch64-14.2.0/arm-eabi/lib/
   --   -L/opt/gcc-14.2.0-3-aarch64/lib/gcc/aarch64-apple-darwin23/14.2.0/adalib/
   --   -static
   --   -lgnarl
   --   -lgnat
--  END Object file/option list   

end ada_main;
