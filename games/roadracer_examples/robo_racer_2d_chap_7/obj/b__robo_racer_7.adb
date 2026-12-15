pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__robo_racer_7.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__robo_racer_7.adb");
pragma Suppress (Overflow_Check);

with System.Restrictions;
with Ada.Exceptions;

package body ada_main is

   E006 : Short_Integer; pragma Import (Ada, E006, "ada__exceptions_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "system__soft_links_E");
   E023 : Short_Integer; pragma Import (Ada, E023, "system__exception_table_E");
   E025 : Short_Integer; pragma Import (Ada, E025, "system__exceptions_E");
   E019 : Short_Integer; pragma Import (Ada, E019, "system__soft_links__initialize_E");
   E160 : Short_Integer; pragma Import (Ada, E160, "ada__containers_E");
   E068 : Short_Integer; pragma Import (Ada, E068, "ada__io_exceptions_E");
   E282 : Short_Integer; pragma Import (Ada, E282, "ada__numerics_E");
   E250 : Short_Integer; pragma Import (Ada, E250, "ada__strings_E");
   E087 : Short_Integer; pragma Import (Ada, E087, "interfaces__c_E");
   E091 : Short_Integer; pragma Import (Ada, E091, "interfaces__c__strings_E");
   E078 : Short_Integer; pragma Import (Ada, E078, "system__os_lib_E");
   E052 : Short_Integer; pragma Import (Ada, E052, "ada__tags_E");
   E067 : Short_Integer; pragma Import (Ada, E067, "ada__streams_E");
   E081 : Short_Integer; pragma Import (Ada, E081, "system__file_control_block_E");
   E076 : Short_Integer; pragma Import (Ada, E076, "system__finalization_root_E");
   E074 : Short_Integer; pragma Import (Ada, E074, "ada__finalization_E");
   E073 : Short_Integer; pragma Import (Ada, E073, "system__file_io_E");
   E327 : Short_Integer; pragma Import (Ada, E327, "ada__streams__stream_io_E");
   E173 : Short_Integer; pragma Import (Ada, E173, "system__storage_pools_E");
   E167 : Short_Integer; pragma Import (Ada, E167, "system__finalization_masters_E");
   E181 : Short_Integer; pragma Import (Ada, E181, "system__storage_pools__subpools_E");
   E293 : Short_Integer; pragma Import (Ada, E293, "ada__calendar_E");
   E401 : Short_Integer; pragma Import (Ada, E401, "ada__calendar__time_zones_E");
   E461 : Short_Integer; pragma Import (Ada, E461, "ada__real_time_E");
   E065 : Short_Integer; pragma Import (Ada, E065, "ada__text_io_E");
   E256 : Short_Integer; pragma Import (Ada, E256, "ada__strings__maps_E");
   E406 : Short_Integer; pragma Import (Ada, E406, "ada__strings__maps__constants_E");
   E252 : Short_Integer; pragma Import (Ada, E252, "ada__strings__unbounded_E");
   E417 : Short_Integer; pragma Import (Ada, E417, "system__direct_io_E");
   E177 : Short_Integer; pragma Import (Ada, E177, "system__pool_global_E");
   E291 : Short_Integer; pragma Import (Ada, E291, "system__random_seed_E");
   E413 : Short_Integer; pragma Import (Ada, E413, "system__regexp_E");
   E397 : Short_Integer; pragma Import (Ada, E397, "ada__directories_E");
   E439 : Short_Integer; pragma Import (Ada, E439, "system__tasking__initialization_E");
   E449 : Short_Integer; pragma Import (Ada, E449, "system__tasking__protected_objects_E");
   E451 : Short_Integer; pragma Import (Ada, E451, "system__tasking__protected_objects__entries_E");
   E447 : Short_Integer; pragma Import (Ada, E447, "system__tasking__queuing_E");
   E435 : Short_Integer; pragma Import (Ada, E435, "system__tasking__stages_E");
   E423 : Short_Integer; pragma Import (Ada, E423, "ft_E");
   E428 : Short_Integer; pragma Import (Ada, E428, "ft__faces_E");
   E430 : Short_Integer; pragma Import (Ada, E430, "ft__glyphs_E");
   E111 : Short_Integer; pragma Import (Ada, E111, "gl_E");
   E123 : Short_Integer; pragma Import (Ada, E123, "gl__types_E");
   E121 : Short_Integer; pragma Import (Ada, E121, "gl__errors_E");
   E157 : Short_Integer; pragma Import (Ada, E157, "gl__objects_E");
   E227 : Short_Integer; pragma Import (Ada, E227, "gl__objects__shaders_E");
   E229 : Short_Integer; pragma Import (Ada, E229, "gl__objects__shaders__lists_E");
   E159 : Short_Integer; pragma Import (Ada, E159, "gl__objects__buffers_E");
   E219 : Short_Integer; pragma Import (Ada, E219, "gl__objects__renderbuffers_E");
   E142 : Short_Integer; pragma Import (Ada, E142, "gl__types__colors_E");
   E147 : Short_Integer; pragma Import (Ada, E147, "gl__fixed__lighting_E");
   E221 : Short_Integer; pragma Import (Ada, E221, "gl__objects__textures_E");
   E214 : Short_Integer; pragma Import (Ada, E214, "gl__objects__framebuffers_E");
   E225 : Short_Integer; pragma Import (Ada, E225, "gl__objects__programs_E");
   E377 : Short_Integer; pragma Import (Ada, E377, "gl__objects__textures__targets_E");
   E315 : Short_Integer; pragma Import (Ada, E315, "fmod_E");
   E313 : Short_Integer; pragma Import (Ada, E313, "audio_manager_E");
   E331 : Short_Integer; pragma Import (Ada, E331, "gid_E");
   E335 : Short_Integer; pragma Import (Ada, E335, "gid__buffering_E");
   E339 : Short_Integer; pragma Import (Ada, E339, "gid__color_tables_E");
   E333 : Short_Integer; pragma Import (Ada, E333, "gid__decoding_bmp_E");
   E337 : Short_Integer; pragma Import (Ada, E337, "gid__decoding_gif_E");
   E341 : Short_Integer; pragma Import (Ada, E341, "gid__decoding_jpg_E");
   E361 : Short_Integer; pragma Import (Ada, E361, "gid__decoding_png_E");
   E363 : Short_Integer; pragma Import (Ada, E363, "gid__decoding_png__huffman_E");
   E367 : Short_Integer; pragma Import (Ada, E367, "gid__decoding_pnm_E");
   E369 : Short_Integer; pragma Import (Ada, E369, "gid__decoding_tga_E");
   E371 : Short_Integer; pragma Import (Ada, E371, "gid__headers_E");
   E415 : Short_Integer; pragma Import (Ada, E415, "gl__files_E");
   E325 : Short_Integer; pragma Import (Ada, E325, "gl__images_E");
   E385 : Short_Integer; pragma Import (Ada, E385, "gl__objects__vertex_arrays_E");
   E319 : Short_Integer; pragma Import (Ada, E319, "gl__window_E");
   E421 : Short_Integer; pragma Import (Ada, E421, "gl__text_E");
   E433 : Short_Integer; pragma Import (Ada, E433, "gl__text__utf8_E");
   E083 : Short_Integer; pragma Import (Ada, E083, "glfw_E");
   E089 : Short_Integer; pragma Import (Ada, E089, "glfw__errors_E");
   E093 : Short_Integer; pragma Import (Ada, E093, "glfw__input_E");
   E095 : Short_Integer; pragma Import (Ada, E095, "glfw__input__joysticks_E");
   E107 : Short_Integer; pragma Import (Ada, E107, "glfw__monitors_E");
   E109 : Short_Integer; pragma Import (Ada, E109, "glfw__windows_E");
   E243 : Short_Integer; pragma Import (Ada, E243, "glfw__windows__context_E");
   E084 : Short_Integer; pragma Import (Ada, E084, "glfw__api_E");
   E247 : Short_Integer; pragma Import (Ada, E247, "glfw__windows__hints_E");
   E309 : Short_Integer; pragma Import (Ada, E309, "input_callback_E");
   E395 : Short_Integer; pragma Import (Ada, E395, "program_loader_E");
   E281 : Short_Integer; pragma Import (Ada, E281, "maths_E");
   E419 : Short_Integer; pragma Import (Ada, E419, "text_management_E");
   E393 : Short_Integer; pragma Import (Ada, E393, "text_manager_E");
   E387 : Short_Integer; pragma Import (Ada, E387, "textures_manager_E");
   E249 : Short_Integer; pragma Import (Ada, E249, "utilities_E");
   E245 : Short_Integer; pragma Import (Ada, E245, "initialize_with_callbacks_E");
   E323 : Short_Integer; pragma Import (Ada, E323, "sprite_manager_E");
   E321 : Short_Integer; pragma Import (Ada, E321, "input_manager_E");
   E391 : Short_Integer; pragma Import (Ada, E391, "player_manager_E");
   E389 : Short_Integer; pragma Import (Ada, E389, "levels_manager_E");
   E311 : Short_Integer; pragma Import (Ada, E311, "main_loop_E");

   Sec_Default_Sized_Stacks : array (1 .. 1) of aliased System.Secondary_Stack.SS_Stack (System.Parameters.Runtime_Default_Sec_Stack_Size);

   Local_Priority_Specific_Dispatching : constant String := "";
   Local_Interrupt_States : constant String := "";

   Is_Elaborated : Boolean := False;

   procedure finalize_library is
   begin
      declare
         procedure F1;
         pragma Import (Ada, F1, "player_manager__finalize_body");
      begin
         E391 := E391 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "input_manager__finalize_body");
      begin
         E321 := E321 - 1;
         F2;
      end;
      declare
         procedure F3;
         pragma Import (Ada, F3, "sprite_manager__finalize_body");
      begin
         E323 := E323 - 1;
         F3;
      end;
      E387 := E387 - 1;
      declare
         procedure F4;
         pragma Import (Ada, F4, "textures_manager__finalize_spec");
      begin
         F4;
      end;
      declare
         procedure F5;
         pragma Import (Ada, F5, "text_manager__finalize_body");
      begin
         E393 := E393 - 1;
         F5;
      end;
      declare
         procedure F6;
         pragma Import (Ada, F6, "text_management__finalize_body");
      begin
         E419 := E419 - 1;
         F6;
      end;
      E309 := E309 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "input_callback__finalize_spec");
      begin
         F7;
      end;
      declare
         procedure F8;
         pragma Import (Ada, F8, "glfw__windows__finalize_body");
      begin
         E109 := E109 - 1;
         F8;
      end;
      E107 := E107 - 1;
      E095 := E095 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "glfw__windows__finalize_spec");
      begin
         F9;
      end;
      declare
         procedure F10;
         pragma Import (Ada, F10, "glfw__monitors__finalize_spec");
      begin
         F10;
      end;
      declare
         procedure F11;
         pragma Import (Ada, F11, "glfw__input__joysticks__finalize_spec");
      begin
         F11;
      end;
      E421 := E421 - 1;
      declare
         procedure F12;
         pragma Import (Ada, F12, "gl__text__finalize_spec");
      begin
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "gl__objects__vertex_arrays__finalize_body");
      begin
         E385 := E385 - 1;
         F13;
      end;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__objects__vertex_arrays__finalize_spec");
      begin
         F14;
      end;
      E331 := E331 - 1;
      declare
         procedure F15;
         pragma Import (Ada, F15, "gid__finalize_spec");
      begin
         F15;
      end;
      E377 := E377 - 1;
      declare
         procedure F16;
         pragma Import (Ada, F16, "gl__objects__textures__targets__finalize_spec");
      begin
         F16;
      end;
      declare
         procedure F17;
         pragma Import (Ada, F17, "gl__objects__textures__finalize_body");
      begin
         E221 := E221 - 1;
         F17;
      end;
      E227 := E227 - 1;
      declare
         procedure F18;
         pragma Import (Ada, F18, "gl__objects__renderbuffers__finalize_body");
      begin
         E219 := E219 - 1;
         F18;
      end;
      E225 := E225 - 1;
      declare
         procedure F19;
         pragma Import (Ada, F19, "gl__objects__framebuffers__finalize_body");
      begin
         E214 := E214 - 1;
         F19;
      end;
      declare
         procedure F20;
         pragma Import (Ada, F20, "gl__objects__buffers__finalize_body");
      begin
         E159 := E159 - 1;
         F20;
      end;
      E147 := E147 - 1;
      declare
         procedure F21;
         pragma Import (Ada, F21, "gl__objects__programs__finalize_spec");
      begin
         F21;
      end;
      declare
         procedure F22;
         pragma Import (Ada, F22, "gl__objects__framebuffers__finalize_spec");
      begin
         F22;
      end;
      declare
         procedure F23;
         pragma Import (Ada, F23, "gl__objects__textures__finalize_spec");
      begin
         F23;
      end;
      declare
         procedure F24;
         pragma Import (Ada, F24, "gl__fixed__lighting__finalize_spec");
      begin
         F24;
      end;
      declare
         procedure F25;
         pragma Import (Ada, F25, "gl__objects__renderbuffers__finalize_spec");
      begin
         F25;
      end;
      declare
         procedure F26;
         pragma Import (Ada, F26, "gl__objects__buffers__finalize_spec");
      begin
         F26;
      end;
      declare
         procedure F27;
         pragma Import (Ada, F27, "gl__objects__shaders__finalize_spec");
      begin
         F27;
      end;
      E430 := E430 - 1;
      declare
         procedure F28;
         pragma Import (Ada, F28, "ft__glyphs__finalize_spec");
      begin
         F28;
      end;
      E428 := E428 - 1;
      E423 := E423 - 1;
      declare
         procedure F29;
         pragma Import (Ada, F29, "ft__faces__finalize_spec");
      begin
         F29;
      end;
      declare
         procedure F30;
         pragma Import (Ada, F30, "ft__finalize_spec");
      begin
         F30;
      end;
      E451 := E451 - 1;
      declare
         procedure F31;
         pragma Import (Ada, F31, "system__tasking__protected_objects__entries__finalize_spec");
      begin
         F31;
      end;
      E397 := E397 - 1;
      declare
         procedure F32;
         pragma Import (Ada, F32, "ada__directories__finalize_spec");
      begin
         F32;
      end;
      E413 := E413 - 1;
      declare
         procedure F33;
         pragma Import (Ada, F33, "system__regexp__finalize_spec");
      begin
         F33;
      end;
      E177 := E177 - 1;
      declare
         procedure F34;
         pragma Import (Ada, F34, "system__pool_global__finalize_spec");
      begin
         F34;
      end;
      E417 := E417 - 1;
      declare
         procedure F35;
         pragma Import (Ada, F35, "system__direct_io__finalize_spec");
      begin
         F35;
      end;
      E252 := E252 - 1;
      declare
         procedure F36;
         pragma Import (Ada, F36, "ada__strings__unbounded__finalize_spec");
      begin
         F36;
      end;
      E065 := E065 - 1;
      declare
         procedure F37;
         pragma Import (Ada, F37, "ada__text_io__finalize_spec");
      begin
         F37;
      end;
      E181 := E181 - 1;
      declare
         procedure F38;
         pragma Import (Ada, F38, "system__storage_pools__subpools__finalize_spec");
      begin
         F38;
      end;
      E167 := E167 - 1;
      declare
         procedure F39;
         pragma Import (Ada, F39, "system__finalization_masters__finalize_spec");
      begin
         F39;
      end;
      E327 := E327 - 1;
      declare
         procedure F40;
         pragma Import (Ada, F40, "ada__streams__stream_io__finalize_spec");
      begin
         F40;
      end;
      declare
         procedure F41;
         pragma Import (Ada, F41, "system__file_io__finalize_body");
      begin
         E073 := E073 - 1;
         F41;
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
      System.Restrictions.Run_Time_Restrictions :=
        (Set =>
          (False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, True, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False),
         Value => (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
         Violated =>
          (False, False, False, False, True, True, False, False, 
           True, False, False, True, True, True, True, False, 
           False, True, False, False, True, True, False, True, 
           True, False, True, True, True, True, False, False, 
           False, False, False, True, False, False, True, False, 
           True, False, False, True, False, False, False, True, 
           False, False, False, True, False, True, False, False, 
           False, False, False, False, False, True, True, True, 
           False, False, True, False, True, True, True, False, 
           True, True, False, True, True, True, True, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False),
         Count => (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
         Unknown => (False, False, False, False, False, False, False, False, False, False));
      Priority_Specific_Dispatching :=
        Local_Priority_Specific_Dispatching'Address;
      Num_Specific_Dispatching := 0;
      Main_CPU := -1;
      Interrupt_States := Local_Interrupt_States'Address;
      Num_Interrupt_States := 0;
      Unreserve_All_Interrupts := 0;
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
      E023 := E023 + 1;
      System.Exceptions'Elab_Spec;
      E025 := E025 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E019 := E019 + 1;
      E011 := E011 + 1;
      E006 := E006 + 1;
      Ada.Containers'Elab_Spec;
      E160 := E160 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E068 := E068 + 1;
      Ada.Numerics'Elab_Spec;
      E282 := E282 + 1;
      Ada.Strings'Elab_Spec;
      E250 := E250 + 1;
      Interfaces.C'Elab_Spec;
      E087 := E087 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E091 := E091 + 1;
      System.Os_Lib'Elab_Body;
      E078 := E078 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E052 := E052 + 1;
      Ada.Streams'Elab_Spec;
      E067 := E067 + 1;
      System.File_Control_Block'Elab_Spec;
      E081 := E081 + 1;
      System.Finalization_Root'Elab_Spec;
      E076 := E076 + 1;
      Ada.Finalization'Elab_Spec;
      E074 := E074 + 1;
      System.File_Io'Elab_Body;
      E073 := E073 + 1;
      Ada.Streams.Stream_Io'Elab_Spec;
      E327 := E327 + 1;
      System.Storage_Pools'Elab_Spec;
      E173 := E173 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E167 := E167 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E181 := E181 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E293 := E293 + 1;
      Ada.Calendar.Time_Zones'Elab_Spec;
      E401 := E401 + 1;
      Ada.Real_Time'Elab_Spec;
      Ada.Real_Time'Elab_Body;
      E461 := E461 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E065 := E065 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E256 := E256 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E406 := E406 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E252 := E252 + 1;
      System.Direct_Io'Elab_Spec;
      E417 := E417 + 1;
      System.Pool_Global'Elab_Spec;
      E177 := E177 + 1;
      System.Random_Seed'Elab_Body;
      E291 := E291 + 1;
      System.Regexp'Elab_Spec;
      E413 := E413 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E397 := E397 + 1;
      System.Tasking.Initialization'Elab_Body;
      E439 := E439 + 1;
      System.Tasking.Protected_Objects'Elab_Body;
      E449 := E449 + 1;
      System.Tasking.Protected_Objects.Entries'Elab_Spec;
      E451 := E451 + 1;
      System.Tasking.Queuing'Elab_Body;
      E447 := E447 + 1;
      System.Tasking.Stages'Elab_Body;
      E435 := E435 + 1;
      FT'ELAB_SPEC;
      FT.FACES'ELAB_SPEC;
      FT'ELAB_BODY;
      E423 := E423 + 1;
      FT.FACES'ELAB_BODY;
      E428 := E428 + 1;
      FT.GLYPHS'ELAB_SPEC;
      FT.GLYPHS'ELAB_BODY;
      E430 := E430 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E123 := E123 + 1;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      GL.OBJECTS'ELAB_BODY;
      E157 := E157 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E229 := E229 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E142 := E142 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E111 := E111 + 1;
      E121 := E121 + 1;
      GL.FIXED.LIGHTING'ELAB_BODY;
      E147 := E147 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E159 := E159 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E214 := E214 + 1;
      GL.OBJECTS.PROGRAMS'ELAB_BODY;
      E225 := E225 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E219 := E219 + 1;
      GL.OBJECTS.SHADERS'ELAB_BODY;
      E227 := E227 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E221 := E221 + 1;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_SPEC;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_BODY;
      E377 := E377 + 1;
      Fmod'Elab_Spec;
      E315 := E315 + 1;
      Audio_Manager'Elab_Spec;
      E313 := E313 + 1;
      GID'ELAB_SPEC;
      E335 := E335 + 1;
      E339 := E339 + 1;
      E333 := E333 + 1;
      E337 := E337 + 1;
      GID.DECODING_JPG'ELAB_BODY;
      E341 := E341 + 1;
      GID.DECODING_PNG.HUFFMAN'ELAB_SPEC;
      E363 := E363 + 1;
      E361 := E361 + 1;
      E367 := E367 + 1;
      E369 := E369 + 1;
      E371 := E371 + 1;
      E331 := E331 + 1;
      E415 := E415 + 1;
      E325 := E325 + 1;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_SPEC;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_BODY;
      E385 := E385 + 1;
      E319 := E319 + 1;
      GL.TEXT'ELAB_SPEC;
      E433 := E433 + 1;
      GL.TEXT'ELAB_BODY;
      E421 := E421 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E084 := E084 + 1;
      E083 := E083 + 1;
      E089 := E089 + 1;
      E093 := E093 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E095 := E095 + 1;
      Glfw.Monitors'Elab_Body;
      E107 := E107 + 1;
      Glfw.Windows'Elab_Body;
      E109 := E109 + 1;
      E243 := E243 + 1;
      E247 := E247 + 1;
      Input_Callback'Elab_Spec;
      Input_Callback'Elab_Body;
      E309 := E309 + 1;
      Program_Loader'Elab_Spec;
      E395 := E395 + 1;
      Maths'Elab_Spec;
      Maths'Elab_Body;
      E281 := E281 + 1;
      Text_Management'Elab_Body;
      E419 := E419 + 1;
      Text_Manager'Elab_Body;
      E393 := E393 + 1;
      Textures_Manager'Elab_Spec;
      Textures_Manager'Elab_Body;
      E387 := E387 + 1;
      E249 := E249 + 1;
      E245 := E245 + 1;
      Sprite_Manager'Elab_Body;
      E323 := E323 + 1;
      Input_Manager'Elab_Body;
      E321 := E321 + 1;
      Player_Manager'Elab_Body;
      E391 := E391 + 1;
      E389 := E389 + 1;
      E311 := E311 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_robo_racer_7");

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
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/fmod_common.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/fmod-api.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/fmod.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/audio_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/text_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/textures_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/sprite_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/input_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/player_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/levels_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/main_loop.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/robo_racer_7.o
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/robo_racer_2d_chap_7/obj/
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/common/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/deps/FreeTypeAda/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/deps/gid/lib/
   --   -L/opt/gnat/2020/lib/gcc/x86_64-apple-darwin17.7.0/8.4.1/adalib/
   --   -static
   --   -lgnarl
   --   -lgnat
--  END Object file/option list   

end ada_main;
