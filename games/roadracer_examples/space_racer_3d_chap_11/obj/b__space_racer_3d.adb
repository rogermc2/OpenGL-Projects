pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__space_racer_3d.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__space_racer_3d.adb");
pragma Suppress (Overflow_Check);

with System.Restrictions;
with Ada.Exceptions;

package body ada_main is

   E006 : Short_Integer; pragma Import (Ada, E006, "ada__exceptions_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "system__soft_links_E");
   E023 : Short_Integer; pragma Import (Ada, E023, "system__exception_table_E");
   E024 : Short_Integer; pragma Import (Ada, E024, "system__exceptions_E");
   E019 : Short_Integer; pragma Import (Ada, E019, "system__soft_links__initialize_E");
   E185 : Short_Integer; pragma Import (Ada, E185, "ada__containers_E");
   E074 : Short_Integer; pragma Import (Ada, E074, "ada__io_exceptions_E");
   E264 : Short_Integer; pragma Import (Ada, E264, "ada__numerics_E");
   E051 : Short_Integer; pragma Import (Ada, E051, "ada__strings_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings__utf_encoding_E");
   E097 : Short_Integer; pragma Import (Ada, E097, "interfaces__c_E");
   E101 : Short_Integer; pragma Import (Ada, E101, "interfaces__c__strings_E");
   E088 : Short_Integer; pragma Import (Ada, E088, "system__os_lib_E");
   E059 : Short_Integer; pragma Import (Ada, E059, "ada__tags_E");
   E050 : Short_Integer; pragma Import (Ada, E050, "ada__strings__text_buffers_E");
   E073 : Short_Integer; pragma Import (Ada, E073, "ada__streams_E");
   E091 : Short_Integer; pragma Import (Ada, E091, "system__file_control_block_E");
   E086 : Short_Integer; pragma Import (Ada, E086, "system__finalization_root_E");
   E084 : Short_Integer; pragma Import (Ada, E084, "ada__finalization_E");
   E083 : Short_Integer; pragma Import (Ada, E083, "system__file_io_E");
   E326 : Short_Integer; pragma Import (Ada, E326, "ada__streams__stream_io_E");
   E160 : Short_Integer; pragma Import (Ada, E160, "system__storage_pools_E");
   E156 : Short_Integer; pragma Import (Ada, E156, "system__finalization_masters_E");
   E192 : Short_Integer; pragma Import (Ada, E192, "system__storage_pools__subpools_E");
   E277 : Short_Integer; pragma Import (Ada, E277, "ada__calendar_E");
   E472 : Short_Integer; pragma Import (Ada, E472, "ada__real_time_E");
   E071 : Short_Integer; pragma Import (Ada, E071, "ada__text_io_E");
   E239 : Short_Integer; pragma Import (Ada, E239, "ada__strings__maps_E");
   E308 : Short_Integer; pragma Import (Ada, E308, "ada__strings__maps__constants_E");
   E235 : Short_Integer; pragma Import (Ada, E235, "ada__strings__unbounded_E");
   E320 : Short_Integer; pragma Import (Ada, E320, "system__direct_io_E");
   E163 : Short_Integer; pragma Import (Ada, E163, "system__pool_global_E");
   E275 : Short_Integer; pragma Import (Ada, E275, "system__random_seed_E");
   E316 : Short_Integer; pragma Import (Ada, E316, "system__regexp_E");
   E305 : Short_Integer; pragma Import (Ada, E305, "ada__directories_E");
   E450 : Short_Integer; pragma Import (Ada, E450, "system__tasking__initialization_E");
   E460 : Short_Integer; pragma Import (Ada, E460, "system__tasking__protected_objects_E");
   E462 : Short_Integer; pragma Import (Ada, E462, "system__tasking__protected_objects__entries_E");
   E458 : Short_Integer; pragma Import (Ada, E458, "system__tasking__queuing_E");
   E446 : Short_Integer; pragma Import (Ada, E446, "system__tasking__stages_E");
   E416 : Short_Integer; pragma Import (Ada, E416, "ft_E");
   E421 : Short_Integer; pragma Import (Ada, E421, "ft__faces_E");
   E423 : Short_Integer; pragma Import (Ada, E423, "ft__glyphs_E");
   E121 : Short_Integer; pragma Import (Ada, E121, "gl_E");
   E133 : Short_Integer; pragma Import (Ada, E133, "gl__types_E");
   E154 : Short_Integer; pragma Import (Ada, E154, "gl__debug_E");
   E131 : Short_Integer; pragma Import (Ada, E131, "gl__errors_E");
   E182 : Short_Integer; pragma Import (Ada, E182, "gl__objects_E");
   E209 : Short_Integer; pragma Import (Ada, E209, "gl__objects__shaders_E");
   E211 : Short_Integer; pragma Import (Ada, E211, "gl__objects__shaders__lists_E");
   E184 : Short_Integer; pragma Import (Ada, E184, "gl__objects__buffers_E");
   E201 : Short_Integer; pragma Import (Ada, E201, "gl__objects__renderbuffers_E");
   E152 : Short_Integer; pragma Import (Ada, E152, "gl__types__colors_E");
   E172 : Short_Integer; pragma Import (Ada, E172, "gl__fixed__lighting_E");
   E203 : Short_Integer; pragma Import (Ada, E203, "gl__objects__textures_E");
   E196 : Short_Integer; pragma Import (Ada, E196, "gl__objects__framebuffers_E");
   E207 : Short_Integer; pragma Import (Ada, E207, "gl__objects__programs_E");
   E373 : Short_Integer; pragma Import (Ada, E373, "gl__objects__textures__targets_E");
   E330 : Short_Integer; pragma Import (Ada, E330, "gid_E");
   E334 : Short_Integer; pragma Import (Ada, E334, "gid__buffering_E");
   E338 : Short_Integer; pragma Import (Ada, E338, "gid__color_tables_E");
   E332 : Short_Integer; pragma Import (Ada, E332, "gid__decoding_bmp_E");
   E336 : Short_Integer; pragma Import (Ada, E336, "gid__decoding_gif_E");
   E340 : Short_Integer; pragma Import (Ada, E340, "gid__decoding_jpg_E");
   E358 : Short_Integer; pragma Import (Ada, E358, "gid__decoding_png_E");
   E360 : Short_Integer; pragma Import (Ada, E360, "gid__decoding_png__huffman_E");
   E363 : Short_Integer; pragma Import (Ada, E363, "gid__decoding_pnm_E");
   E365 : Short_Integer; pragma Import (Ada, E365, "gid__decoding_tga_E");
   E367 : Short_Integer; pragma Import (Ada, E367, "gid__headers_E");
   E318 : Short_Integer; pragma Import (Ada, E318, "gl__files_E");
   E324 : Short_Integer; pragma Import (Ada, E324, "gl__images_E");
   E381 : Short_Integer; pragma Import (Ada, E381, "gl__objects__vertex_arrays_E");
   E297 : Short_Integer; pragma Import (Ada, E297, "gl__window_E");
   E414 : Short_Integer; pragma Import (Ada, E414, "gl__text_E");
   E426 : Short_Integer; pragma Import (Ada, E426, "gl__text__utf8_E");
   E093 : Short_Integer; pragma Import (Ada, E093, "glfw_E");
   E099 : Short_Integer; pragma Import (Ada, E099, "glfw__errors_E");
   E103 : Short_Integer; pragma Import (Ada, E103, "glfw__input_E");
   E105 : Short_Integer; pragma Import (Ada, E105, "glfw__input__joysticks_E");
   E115 : Short_Integer; pragma Import (Ada, E115, "glfw__input__mouse_E");
   E117 : Short_Integer; pragma Import (Ada, E117, "glfw__monitors_E");
   E119 : Short_Integer; pragma Import (Ada, E119, "glfw__windows_E");
   E227 : Short_Integer; pragma Import (Ada, E227, "glfw__windows__context_E");
   E094 : Short_Integer; pragma Import (Ada, E094, "glfw__api_E");
   E231 : Short_Integer; pragma Import (Ada, E231, "glfw__windows__hints_E");
   E293 : Short_Integer; pragma Import (Ada, E293, "input_callback_E");
   E385 : Short_Integer; pragma Import (Ada, E385, "levels_manager_E");
   E391 : Short_Integer; pragma Import (Ada, E391, "load_obj_file_E");
   E303 : Short_Integer; pragma Import (Ada, E303, "program_loader_E");
   E263 : Short_Integer; pragma Import (Ada, E263, "maths_E");
   E408 : Short_Integer; pragma Import (Ada, E408, "shader_manager_E");
   E301 : Short_Integer; pragma Import (Ada, E301, "shader_manager_ui_E");
   E412 : Short_Integer; pragma Import (Ada, E412, "text_management_E");
   E410 : Short_Integer; pragma Import (Ada, E410, "text_manager_E");
   E383 : Short_Integer; pragma Import (Ada, E383, "textures_manager_E");
   E233 : Short_Integer; pragma Import (Ada, E233, "utilities_E");
   E229 : Short_Integer; pragma Import (Ada, E229, "initialize_with_callbacks_E");
   E387 : Short_Integer; pragma Import (Ada, E387, "model_E");
   E389 : Short_Integer; pragma Import (Ada, E389, "load_buffers_E");
   E322 : Short_Integer; pragma Import (Ada, E322, "sprite_manager_E");
   E299 : Short_Integer; pragma Import (Ada, E299, "input_manager_E");
   E295 : Short_Integer; pragma Import (Ada, E295, "main_loop_E");

   Sec_Default_Sized_Stacks : array (1 .. 1) of aliased System.Secondary_Stack.SS_Stack (System.Parameters.Runtime_Default_Sec_Stack_Size);

   Local_Priority_Specific_Dispatching : constant String := "";
   Local_Interrupt_States : constant String := "";

   Is_Elaborated : Boolean := False;

   procedure finalize_library is
   begin
      declare
         procedure F1;
         pragma Import (Ada, F1, "input_manager__finalize_body");
      begin
         E299 := E299 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "sprite_manager__finalize_body");
      begin
         E322 := E322 - 1;
         F2;
      end;
      declare
         procedure F3;
         pragma Import (Ada, F3, "model__finalize_body");
      begin
         E387 := E387 - 1;
         F3;
      end;
      E383 := E383 - 1;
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
         E410 := E410 - 1;
         F5;
      end;
      declare
         procedure F6;
         pragma Import (Ada, F6, "text_management__finalize_body");
      begin
         E412 := E412 - 1;
         F6;
      end;
      declare
         procedure F7;
         pragma Import (Ada, F7, "shader_manager_ui__finalize_body");
      begin
         E301 := E301 - 1;
         F7;
      end;
      E391 := E391 - 1;
      declare
         procedure F8;
         pragma Import (Ada, F8, "load_obj_file__finalize_spec");
      begin
         F8;
      end;
      E293 := E293 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "input_callback__finalize_spec");
      begin
         F9;
      end;
      declare
         procedure F10;
         pragma Import (Ada, F10, "glfw__windows__finalize_body");
      begin
         E119 := E119 - 1;
         F10;
      end;
      E117 := E117 - 1;
      E105 := E105 - 1;
      declare
         procedure F11;
         pragma Import (Ada, F11, "glfw__windows__finalize_spec");
      begin
         F11;
      end;
      declare
         procedure F12;
         pragma Import (Ada, F12, "glfw__monitors__finalize_spec");
      begin
         F12;
      end;
      declare
         procedure F13;
         pragma Import (Ada, F13, "glfw__input__joysticks__finalize_spec");
      begin
         F13;
      end;
      E414 := E414 - 1;
      declare
         procedure F14;
         pragma Import (Ada, F14, "gl__text__finalize_spec");
      begin
         F14;
      end;
      declare
         procedure F15;
         pragma Import (Ada, F15, "gl__objects__vertex_arrays__finalize_body");
      begin
         E381 := E381 - 1;
         F15;
      end;
      declare
         procedure F16;
         pragma Import (Ada, F16, "gl__objects__vertex_arrays__finalize_spec");
      begin
         F16;
      end;
      E330 := E330 - 1;
      declare
         procedure F17;
         pragma Import (Ada, F17, "gid__finalize_spec");
      begin
         F17;
      end;
      E373 := E373 - 1;
      declare
         procedure F18;
         pragma Import (Ada, F18, "gl__objects__textures__targets__finalize_spec");
      begin
         F18;
      end;
      declare
         procedure F19;
         pragma Import (Ada, F19, "gl__objects__textures__finalize_body");
      begin
         E203 := E203 - 1;
         F19;
      end;
      E209 := E209 - 1;
      declare
         procedure F20;
         pragma Import (Ada, F20, "gl__objects__renderbuffers__finalize_body");
      begin
         E201 := E201 - 1;
         F20;
      end;
      E207 := E207 - 1;
      declare
         procedure F21;
         pragma Import (Ada, F21, "gl__objects__framebuffers__finalize_body");
      begin
         E196 := E196 - 1;
         F21;
      end;
      declare
         procedure F22;
         pragma Import (Ada, F22, "gl__objects__buffers__finalize_body");
      begin
         E184 := E184 - 1;
         F22;
      end;
      E172 := E172 - 1;
      declare
         procedure F23;
         pragma Import (Ada, F23, "gl__debug__finalize_body");
      begin
         E154 := E154 - 1;
         F23;
      end;
      declare
         procedure F24;
         pragma Import (Ada, F24, "gl__objects__programs__finalize_spec");
      begin
         F24;
      end;
      declare
         procedure F25;
         pragma Import (Ada, F25, "gl__objects__framebuffers__finalize_spec");
      begin
         F25;
      end;
      declare
         procedure F26;
         pragma Import (Ada, F26, "gl__objects__textures__finalize_spec");
      begin
         F26;
      end;
      declare
         procedure F27;
         pragma Import (Ada, F27, "gl__fixed__lighting__finalize_spec");
      begin
         F27;
      end;
      declare
         procedure F28;
         pragma Import (Ada, F28, "gl__objects__renderbuffers__finalize_spec");
      begin
         F28;
      end;
      declare
         procedure F29;
         pragma Import (Ada, F29, "gl__objects__buffers__finalize_spec");
      begin
         F29;
      end;
      declare
         procedure F30;
         pragma Import (Ada, F30, "gl__objects__shaders__finalize_spec");
      begin
         F30;
      end;
      declare
         procedure F31;
         pragma Import (Ada, F31, "gl__debug__finalize_spec");
      begin
         F31;
      end;
      E423 := E423 - 1;
      declare
         procedure F32;
         pragma Import (Ada, F32, "ft__glyphs__finalize_spec");
      begin
         F32;
      end;
      E421 := E421 - 1;
      E416 := E416 - 1;
      declare
         procedure F33;
         pragma Import (Ada, F33, "ft__faces__finalize_spec");
      begin
         F33;
      end;
      declare
         procedure F34;
         pragma Import (Ada, F34, "ft__finalize_spec");
      begin
         F34;
      end;
      E462 := E462 - 1;
      declare
         procedure F35;
         pragma Import (Ada, F35, "system__tasking__protected_objects__entries__finalize_spec");
      begin
         F35;
      end;
      E305 := E305 - 1;
      declare
         procedure F36;
         pragma Import (Ada, F36, "ada__directories__finalize_spec");
      begin
         F36;
      end;
      E316 := E316 - 1;
      declare
         procedure F37;
         pragma Import (Ada, F37, "system__regexp__finalize_spec");
      begin
         F37;
      end;
      E163 := E163 - 1;
      declare
         procedure F38;
         pragma Import (Ada, F38, "system__pool_global__finalize_spec");
      begin
         F38;
      end;
      E320 := E320 - 1;
      declare
         procedure F39;
         pragma Import (Ada, F39, "system__direct_io__finalize_spec");
      begin
         F39;
      end;
      E235 := E235 - 1;
      declare
         procedure F40;
         pragma Import (Ada, F40, "ada__strings__unbounded__finalize_spec");
      begin
         F40;
      end;
      E071 := E071 - 1;
      declare
         procedure F41;
         pragma Import (Ada, F41, "ada__text_io__finalize_spec");
      begin
         F41;
      end;
      E192 := E192 - 1;
      declare
         procedure F42;
         pragma Import (Ada, F42, "system__storage_pools__subpools__finalize_spec");
      begin
         F42;
      end;
      E156 := E156 - 1;
      declare
         procedure F43;
         pragma Import (Ada, F43, "system__finalization_masters__finalize_spec");
      begin
         F43;
      end;
      E326 := E326 - 1;
      declare
         procedure F44;
         pragma Import (Ada, F44, "ada__streams__stream_io__finalize_spec");
      begin
         F44;
      end;
      declare
         procedure F45;
         pragma Import (Ada, F45, "system__file_io__finalize_body");
      begin
         E083 := E083 - 1;
         F45;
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
           False, False, False, False, False, False, False, False, 
           True, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False),
         Value => (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
         Violated =>
          (False, False, False, False, True, True, False, False, 
           True, False, False, True, True, True, True, False, 
           False, False, False, True, False, False, True, True, 
           False, True, True, False, True, True, True, True, 
           False, False, False, False, False, True, False, False, 
           True, False, True, False, False, True, False, False, 
           False, True, False, False, False, True, False, True, 
           False, False, False, False, False, False, False, False, 
           True, True, True, False, False, True, False, True, 
           True, True, False, True, True, False, True, True, 
           True, True, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False),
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
      E024 := E024 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E019 := E019 + 1;
      E011 := E011 + 1;
      E006 := E006 + 1;
      Ada.Containers'Elab_Spec;
      E185 := E185 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E074 := E074 + 1;
      Ada.Numerics'Elab_Spec;
      E264 := E264 + 1;
      Ada.Strings'Elab_Spec;
      E051 := E051 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E053 := E053 + 1;
      Interfaces.C'Elab_Spec;
      E097 := E097 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E101 := E101 + 1;
      System.Os_Lib'Elab_Body;
      E088 := E088 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E059 := E059 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E050 := E050 + 1;
      Ada.Streams'Elab_Spec;
      E073 := E073 + 1;
      System.File_Control_Block'Elab_Spec;
      E091 := E091 + 1;
      System.Finalization_Root'Elab_Spec;
      E086 := E086 + 1;
      Ada.Finalization'Elab_Spec;
      E084 := E084 + 1;
      System.File_Io'Elab_Body;
      E083 := E083 + 1;
      Ada.Streams.Stream_Io'Elab_Spec;
      E326 := E326 + 1;
      System.Storage_Pools'Elab_Spec;
      E160 := E160 + 1;
      System.Finalization_Masters'Elab_Spec;
      System.Finalization_Masters'Elab_Body;
      E156 := E156 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E192 := E192 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E277 := E277 + 1;
      Ada.Real_Time'Elab_Spec;
      Ada.Real_Time'Elab_Body;
      E472 := E472 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E071 := E071 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E239 := E239 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E308 := E308 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E235 := E235 + 1;
      System.Direct_Io'Elab_Spec;
      E320 := E320 + 1;
      System.Pool_Global'Elab_Spec;
      E163 := E163 + 1;
      System.Random_Seed'Elab_Body;
      E275 := E275 + 1;
      System.Regexp'Elab_Spec;
      E316 := E316 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E305 := E305 + 1;
      System.Tasking.Initialization'Elab_Body;
      E450 := E450 + 1;
      System.Tasking.Protected_Objects'Elab_Body;
      E460 := E460 + 1;
      System.Tasking.Protected_Objects.Entries'Elab_Spec;
      E462 := E462 + 1;
      System.Tasking.Queuing'Elab_Body;
      E458 := E458 + 1;
      System.Tasking.Stages'Elab_Body;
      E446 := E446 + 1;
      FT'ELAB_SPEC;
      FT.FACES'ELAB_SPEC;
      FT'ELAB_BODY;
      E416 := E416 + 1;
      FT.FACES'ELAB_BODY;
      E421 := E421 + 1;
      FT.GLYPHS'ELAB_SPEC;
      FT.GLYPHS'ELAB_BODY;
      E423 := E423 + 1;
      GL'ELAB_SPEC;
      GL.TYPES'ELAB_SPEC;
      E133 := E133 + 1;
      GL.DEBUG'ELAB_SPEC;
      GL.ERRORS'ELAB_SPEC;
      GL.OBJECTS'ELAB_SPEC;
      GL.OBJECTS'ELAB_BODY;
      E182 := E182 + 1;
      GL.OBJECTS.SHADERS'ELAB_SPEC;
      GL.OBJECTS.SHADERS.LISTS'ELAB_SPEC;
      E211 := E211 + 1;
      GL.OBJECTS.BUFFERS'ELAB_SPEC;
      GL.OBJECTS.RENDERBUFFERS'ELAB_SPEC;
      GL.TYPES.COLORS'ELAB_SPEC;
      E152 := E152 + 1;
      GL.FIXED.LIGHTING'ELAB_SPEC;
      GL.OBJECTS.TEXTURES'ELAB_SPEC;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_SPEC;
      GL.OBJECTS.PROGRAMS'ELAB_SPEC;
      E121 := E121 + 1;
      GL.DEBUG'ELAB_BODY;
      E154 := E154 + 1;
      E131 := E131 + 1;
      GL.FIXED.LIGHTING'ELAB_BODY;
      E172 := E172 + 1;
      GL.OBJECTS.BUFFERS'ELAB_BODY;
      E184 := E184 + 1;
      GL.OBJECTS.FRAMEBUFFERS'ELAB_BODY;
      E196 := E196 + 1;
      GL.OBJECTS.PROGRAMS'ELAB_BODY;
      E207 := E207 + 1;
      GL.OBJECTS.RENDERBUFFERS'ELAB_BODY;
      E201 := E201 + 1;
      GL.OBJECTS.SHADERS'ELAB_BODY;
      E209 := E209 + 1;
      GL.OBJECTS.TEXTURES'ELAB_BODY;
      E203 := E203 + 1;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_SPEC;
      GL.OBJECTS.TEXTURES.TARGETS'ELAB_BODY;
      E373 := E373 + 1;
      GID'ELAB_SPEC;
      E334 := E334 + 1;
      E338 := E338 + 1;
      E332 := E332 + 1;
      E336 := E336 + 1;
      E340 := E340 + 1;
      GID.DECODING_PNG.HUFFMAN'ELAB_SPEC;
      E360 := E360 + 1;
      E358 := E358 + 1;
      E363 := E363 + 1;
      E365 := E365 + 1;
      E367 := E367 + 1;
      E330 := E330 + 1;
      E318 := E318 + 1;
      E324 := E324 + 1;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_SPEC;
      GL.OBJECTS.VERTEX_ARRAYS'ELAB_BODY;
      E381 := E381 + 1;
      E297 := E297 + 1;
      GL.TEXT'ELAB_SPEC;
      E426 := E426 + 1;
      GL.TEXT'ELAB_BODY;
      E414 := E414 + 1;
      Glfw'Elab_Spec;
      Glfw.Input.Joysticks'Elab_Spec;
      Glfw.Monitors'Elab_Spec;
      Glfw.Windows'Elab_Spec;
      Glfw.Api'Elab_Spec;
      E094 := E094 + 1;
      E093 := E093 + 1;
      E099 := E099 + 1;
      E103 := E103 + 1;
      Glfw.Input.Joysticks'Elab_Body;
      E105 := E105 + 1;
      E115 := E115 + 1;
      Glfw.Monitors'Elab_Body;
      E117 := E117 + 1;
      Glfw.Windows'Elab_Body;
      E119 := E119 + 1;
      E227 := E227 + 1;
      E231 := E231 + 1;
      Input_Callback'Elab_Spec;
      Input_Callback'Elab_Body;
      E293 := E293 + 1;
      E385 := E385 + 1;
      Load_Obj_File'Elab_Spec;
      E391 := E391 + 1;
      Program_Loader'Elab_Spec;
      E303 := E303 + 1;
      Maths'Elab_Spec;
      Maths'Elab_Body;
      E263 := E263 + 1;
      E408 := E408 + 1;
      Shader_Manager_Ui'Elab_Body;
      E301 := E301 + 1;
      Text_Management'Elab_Body;
      E412 := E412 + 1;
      Text_Manager'Elab_Body;
      E410 := E410 + 1;
      Textures_Manager'Elab_Spec;
      Textures_Manager'Elab_Body;
      E383 := E383 + 1;
      E233 := E233 + 1;
      E229 := E229 + 1;
      E389 := E389 + 1;
      Model'Elab_Body;
      E387 := E387 + 1;
      Sprite_Manager'Elab_Body;
      E322 := E322 + 1;
      Input_Manager'Elab_Body;
      E299 := E299 + 1;
      E295 := E295 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_space_racer_3d");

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
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/levels_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/shader_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/shader_manager_ui.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/text_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/textures_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/load_buffers.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/model.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/sprite_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/input_manager.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/main_loop.o
   --   /System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/space_racer_3D.o
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/games/space_racer_3d_chap_11/obj/
   --   -L/System/Volumes/Data/Ada_Source/More_OglAda_Examples/common/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-glfw/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-text/lib/
   --   -L/System/Volumes/Data/Ada_Source/deps/FreeTypeAda/lib/
   --   -L/System/Volumes/Data/Ada_Source/deps/gid/lib/
   --   -L/System/Volumes/Data/Ada_Source/OpenGLAda/opengl-images/lib/
   --   -L/opt/gnat-ce-2021/lib/gcc/x86_64-apple-darwin15/10.3.1/adalib/
   --   -static
   --   -lgnarl
   --   -lgnat
   --   -lm
--  END Object file/option list   

end ada_main;
