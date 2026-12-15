pragma Warnings (Off);
pragma Ada_95;
with System;
with System.Parameters;
with System.Secondary_Stack;
package ada_main is

   gnat_argc : Integer;
   gnat_argv : System.Address;
   gnat_envp : System.Address;

   pragma Import (C, gnat_argc);
   pragma Import (C, gnat_argv);
   pragma Import (C, gnat_envp);

   gnat_exit_status : Integer;
   pragma Import (C, gnat_exit_status);

   GNAT_Version : constant String :=
                    "GNAT Version: Community 2020 (20200429-84)" & ASCII.NUL;
   pragma Export (C, GNAT_Version, "__gnat_version");

   Ada_Main_Program_Name : constant String := "_ada_robo_racer_7" & ASCII.NUL;
   pragma Export (C, Ada_Main_Program_Name, "__gnat_ada_main_program_name");

   procedure adainit;
   pragma Export (C, adainit, "adainit");

   procedure adafinal;
   pragma Export (C, adafinal, "adafinal");

   function main
     (argc : Integer;
      argv : System.Address;
      envp : System.Address)
      return Integer;
   pragma Export (C, main, "main");

   type Version_32 is mod 2 ** 32;
   u00001 : constant Version_32 := 16#70fd4e7a#;
   pragma Export (C, u00001, "robo_racer_7B");
   u00002 : constant Version_32 := 16#67c8d842#;
   pragma Export (C, u00002, "system__standard_libraryB");
   u00003 : constant Version_32 := 16#6dba5b66#;
   pragma Export (C, u00003, "system__standard_libraryS");
   u00004 : constant Version_32 := 16#76789da1#;
   pragma Export (C, u00004, "adaS");
   u00005 : constant Version_32 := 16#ba5b22d1#;
   pragma Export (C, u00005, "ada__exceptionsB");
   u00006 : constant Version_32 := 16#f540b206#;
   pragma Export (C, u00006, "ada__exceptionsS");
   u00007 : constant Version_32 := 16#35e1815f#;
   pragma Export (C, u00007, "ada__exceptions__last_chance_handlerB");
   u00008 : constant Version_32 := 16#cfec26ee#;
   pragma Export (C, u00008, "ada__exceptions__last_chance_handlerS");
   u00009 : constant Version_32 := 16#085b6ffb#;
   pragma Export (C, u00009, "systemS");
   u00010 : constant Version_32 := 16#ae860117#;
   pragma Export (C, u00010, "system__soft_linksB");
   u00011 : constant Version_32 := 16#776ed810#;
   pragma Export (C, u00011, "system__soft_linksS");
   u00012 : constant Version_32 := 16#632dfee6#;
   pragma Export (C, u00012, "system__secondary_stackB");
   u00013 : constant Version_32 := 16#f9f0587f#;
   pragma Export (C, u00013, "system__secondary_stackS");
   u00014 : constant Version_32 := 16#896564a3#;
   pragma Export (C, u00014, "system__parametersB");
   u00015 : constant Version_32 := 16#4f09ab30#;
   pragma Export (C, u00015, "system__parametersS");
   u00016 : constant Version_32 := 16#ced09590#;
   pragma Export (C, u00016, "system__storage_elementsB");
   u00017 : constant Version_32 := 16#259825ff#;
   pragma Export (C, u00017, "system__storage_elementsS");
   u00018 : constant Version_32 := 16#ce3e0e21#;
   pragma Export (C, u00018, "system__soft_links__initializeB");
   u00019 : constant Version_32 := 16#5697fc2b#;
   pragma Export (C, u00019, "system__soft_links__initializeS");
   u00020 : constant Version_32 := 16#41837d1e#;
   pragma Export (C, u00020, "system__stack_checkingB");
   u00021 : constant Version_32 := 16#86e40413#;
   pragma Export (C, u00021, "system__stack_checkingS");
   u00022 : constant Version_32 := 16#34742901#;
   pragma Export (C, u00022, "system__exception_tableB");
   u00023 : constant Version_32 := 16#37322c0b#;
   pragma Export (C, u00023, "system__exception_tableS");
   u00024 : constant Version_32 := 16#ce4af020#;
   pragma Export (C, u00024, "system__exceptionsB");
   u00025 : constant Version_32 := 16#6038020d#;
   pragma Export (C, u00025, "system__exceptionsS");
   u00026 : constant Version_32 := 16#69416224#;
   pragma Export (C, u00026, "system__exceptions__machineB");
   u00027 : constant Version_32 := 16#5c74e542#;
   pragma Export (C, u00027, "system__exceptions__machineS");
   u00028 : constant Version_32 := 16#aa0563fc#;
   pragma Export (C, u00028, "system__exceptions_debugB");
   u00029 : constant Version_32 := 16#1416bc8d#;
   pragma Export (C, u00029, "system__exceptions_debugS");
   u00030 : constant Version_32 := 16#6c2f8802#;
   pragma Export (C, u00030, "system__img_intB");
   u00031 : constant Version_32 := 16#0a808f39#;
   pragma Export (C, u00031, "system__img_intS");
   u00032 : constant Version_32 := 16#39df8c17#;
   pragma Export (C, u00032, "system__tracebackB");
   u00033 : constant Version_32 := 16#5679b13f#;
   pragma Export (C, u00033, "system__tracebackS");
   u00034 : constant Version_32 := 16#9ed49525#;
   pragma Export (C, u00034, "system__traceback_entriesB");
   u00035 : constant Version_32 := 16#0800998b#;
   pragma Export (C, u00035, "system__traceback_entriesS");
   u00036 : constant Version_32 := 16#bb296fbb#;
   pragma Export (C, u00036, "system__traceback__symbolicB");
   u00037 : constant Version_32 := 16#46491211#;
   pragma Export (C, u00037, "system__traceback__symbolicS");
   u00038 : constant Version_32 := 16#701f9d88#;
   pragma Export (C, u00038, "ada__exceptions__tracebackB");
   u00039 : constant Version_32 := 16#ae2d2db5#;
   pragma Export (C, u00039, "ada__exceptions__tracebackS");
   u00040 : constant Version_32 := 16#a0d3d22b#;
   pragma Export (C, u00040, "system__address_imageB");
   u00041 : constant Version_32 := 16#a9b7f2c1#;
   pragma Export (C, u00041, "system__address_imageS");
   u00042 : constant Version_32 := 16#8c33a517#;
   pragma Export (C, u00042, "system__wch_conB");
   u00043 : constant Version_32 := 16#13264d29#;
   pragma Export (C, u00043, "system__wch_conS");
   u00044 : constant Version_32 := 16#9721e840#;
   pragma Export (C, u00044, "system__wch_stwB");
   u00045 : constant Version_32 := 16#3e376128#;
   pragma Export (C, u00045, "system__wch_stwS");
   u00046 : constant Version_32 := 16#a831679c#;
   pragma Export (C, u00046, "system__wch_cnvB");
   u00047 : constant Version_32 := 16#1c91f7da#;
   pragma Export (C, u00047, "system__wch_cnvS");
   u00048 : constant Version_32 := 16#5ab55268#;
   pragma Export (C, u00048, "interfacesS");
   u00049 : constant Version_32 := 16#ece6fdb6#;
   pragma Export (C, u00049, "system__wch_jisB");
   u00050 : constant Version_32 := 16#9ce1eefb#;
   pragma Export (C, u00050, "system__wch_jisS");
   u00051 : constant Version_32 := 16#f9576a72#;
   pragma Export (C, u00051, "ada__tagsB");
   u00052 : constant Version_32 := 16#b6661f55#;
   pragma Export (C, u00052, "ada__tagsS");
   u00053 : constant Version_32 := 16#796f31f1#;
   pragma Export (C, u00053, "system__htableB");
   u00054 : constant Version_32 := 16#8c99dc11#;
   pragma Export (C, u00054, "system__htableS");
   u00055 : constant Version_32 := 16#089f5cd0#;
   pragma Export (C, u00055, "system__string_hashB");
   u00056 : constant Version_32 := 16#2ec7b76f#;
   pragma Export (C, u00056, "system__string_hashS");
   u00057 : constant Version_32 := 16#56941de9#;
   pragma Export (C, u00057, "system__unsigned_typesS");
   u00058 : constant Version_32 := 16#d2ae2792#;
   pragma Export (C, u00058, "system__val_lluB");
   u00059 : constant Version_32 := 16#3b5a900b#;
   pragma Export (C, u00059, "system__val_lluS");
   u00060 : constant Version_32 := 16#269742a9#;
   pragma Export (C, u00060, "system__val_utilB");
   u00061 : constant Version_32 := 16#a4fbd905#;
   pragma Export (C, u00061, "system__val_utilS");
   u00062 : constant Version_32 := 16#ec4d5631#;
   pragma Export (C, u00062, "system__case_utilB");
   u00063 : constant Version_32 := 16#378ed9af#;
   pragma Export (C, u00063, "system__case_utilS");
   u00064 : constant Version_32 := 16#f4e097a7#;
   pragma Export (C, u00064, "ada__text_ioB");
   u00065 : constant Version_32 := 16#3913d0d6#;
   pragma Export (C, u00065, "ada__text_ioS");
   u00066 : constant Version_32 := 16#10558b11#;
   pragma Export (C, u00066, "ada__streamsB");
   u00067 : constant Version_32 := 16#67e31212#;
   pragma Export (C, u00067, "ada__streamsS");
   u00068 : constant Version_32 := 16#92d882c5#;
   pragma Export (C, u00068, "ada__io_exceptionsS");
   u00069 : constant Version_32 := 16#73d2d764#;
   pragma Export (C, u00069, "interfaces__c_streamsB");
   u00070 : constant Version_32 := 16#b1330297#;
   pragma Export (C, u00070, "interfaces__c_streamsS");
   u00071 : constant Version_32 := 16#41b27041#;
   pragma Export (C, u00071, "system__crtlS");
   u00072 : constant Version_32 := 16#ec9c64c3#;
   pragma Export (C, u00072, "system__file_ioB");
   u00073 : constant Version_32 := 16#af2a8e9e#;
   pragma Export (C, u00073, "system__file_ioS");
   u00074 : constant Version_32 := 16#86c56e5a#;
   pragma Export (C, u00074, "ada__finalizationS");
   u00075 : constant Version_32 := 16#95817ed8#;
   pragma Export (C, u00075, "system__finalization_rootB");
   u00076 : constant Version_32 := 16#47a91c6b#;
   pragma Export (C, u00076, "system__finalization_rootS");
   u00077 : constant Version_32 := 16#5f851299#;
   pragma Export (C, u00077, "system__os_libB");
   u00078 : constant Version_32 := 16#d872da39#;
   pragma Export (C, u00078, "system__os_libS");
   u00079 : constant Version_32 := 16#2a8e89ad#;
   pragma Export (C, u00079, "system__stringsB");
   u00080 : constant Version_32 := 16#684d436e#;
   pragma Export (C, u00080, "system__stringsS");
   u00081 : constant Version_32 := 16#f5c4f553#;
   pragma Export (C, u00081, "system__file_control_blockS");
   u00082 : constant Version_32 := 16#f8890a6a#;
   pragma Export (C, u00082, "glfwB");
   u00083 : constant Version_32 := 16#6b8277cd#;
   pragma Export (C, u00083, "glfwS");
   u00084 : constant Version_32 := 16#625a77c7#;
   pragma Export (C, u00084, "glfw__apiS");
   u00085 : constant Version_32 := 16#030fd635#;
   pragma Export (C, u00085, "glfw__enumsS");
   u00086 : constant Version_32 := 16#e49bce3e#;
   pragma Export (C, u00086, "interfaces__cB");
   u00087 : constant Version_32 := 16#dbc36ce0#;
   pragma Export (C, u00087, "interfaces__cS");
   u00088 : constant Version_32 := 16#f6c96571#;
   pragma Export (C, u00088, "glfw__errorsB");
   u00089 : constant Version_32 := 16#d9543542#;
   pragma Export (C, u00089, "glfw__errorsS");
   u00090 : constant Version_32 := 16#27986d94#;
   pragma Export (C, u00090, "interfaces__c__stringsB");
   u00091 : constant Version_32 := 16#f239f79c#;
   pragma Export (C, u00091, "interfaces__c__stringsS");
   u00092 : constant Version_32 := 16#e4e25004#;
   pragma Export (C, u00092, "glfw__inputB");
   u00093 : constant Version_32 := 16#61865ea4#;
   pragma Export (C, u00093, "glfw__inputS");
   u00094 : constant Version_32 := 16#1f0aa216#;
   pragma Export (C, u00094, "glfw__input__joysticksB");
   u00095 : constant Version_32 := 16#245f95b8#;
   pragma Export (C, u00095, "glfw__input__joysticksS");
   u00096 : constant Version_32 := 16#5252521d#;
   pragma Export (C, u00096, "system__stream_attributesB");
   u00097 : constant Version_32 := 16#d573b948#;
   pragma Export (C, u00097, "system__stream_attributesS");
   u00098 : constant Version_32 := 16#3e25f63c#;
   pragma Export (C, u00098, "system__stream_attributes__xdrB");
   u00099 : constant Version_32 := 16#2f60cd1f#;
   pragma Export (C, u00099, "system__stream_attributes__xdrS");
   u00100 : constant Version_32 := 16#502e73ef#;
   pragma Export (C, u00100, "system__fat_fltS");
   u00101 : constant Version_32 := 16#761c7ae2#;
   pragma Export (C, u00101, "system__fat_lfltS");
   u00102 : constant Version_32 := 16#0cccd408#;
   pragma Export (C, u00102, "system__fat_llfS");
   u00103 : constant Version_32 := 16#a368b3ae#;
   pragma Export (C, u00103, "system__fat_sfltS");
   u00104 : constant Version_32 := 16#7cf5f259#;
   pragma Export (C, u00104, "glfw__input__keysS");
   u00105 : constant Version_32 := 16#be7d7fd9#;
   pragma Export (C, u00105, "glfw__input__mouseS");
   u00106 : constant Version_32 := 16#67bb4e09#;
   pragma Export (C, u00106, "glfw__monitorsB");
   u00107 : constant Version_32 := 16#2fa646ce#;
   pragma Export (C, u00107, "glfw__monitorsS");
   u00108 : constant Version_32 := 16#aa77b9a2#;
   pragma Export (C, u00108, "glfw__windowsB");
   u00109 : constant Version_32 := 16#4017245f#;
   pragma Export (C, u00109, "glfw__windowsS");
   u00110 : constant Version_32 := 16#ce1b30bd#;
   pragma Export (C, u00110, "glB");
   u00111 : constant Version_32 := 16#73e9af00#;
   pragma Export (C, u00111, "glS");
   u00112 : constant Version_32 := 16#e9f005fc#;
   pragma Export (C, u00112, "gl__apiS");
   u00113 : constant Version_32 := 16#f9c0b31a#;
   pragma Export (C, u00113, "gl__attributesB");
   u00114 : constant Version_32 := 16#f814f02c#;
   pragma Export (C, u00114, "gl__attributesS");
   u00115 : constant Version_32 := 16#ca91b0fc#;
   pragma Export (C, u00115, "gl__api__doublesS");
   u00116 : constant Version_32 := 16#298d7623#;
   pragma Export (C, u00116, "gl__api__intsS");
   u00117 : constant Version_32 := 16#fab9c93b#;
   pragma Export (C, u00117, "gl__api__shortsS");
   u00118 : constant Version_32 := 16#ef05308a#;
   pragma Export (C, u00118, "gl__api__singlesS");
   u00119 : constant Version_32 := 16#7947f27d#;
   pragma Export (C, u00119, "gl__api__uintsS");
   u00120 : constant Version_32 := 16#a3ac490f#;
   pragma Export (C, u00120, "gl__errorsB");
   u00121 : constant Version_32 := 16#039a9fbd#;
   pragma Export (C, u00121, "gl__errorsS");
   u00122 : constant Version_32 := 16#e04998b5#;
   pragma Export (C, u00122, "gl__low_levelS");
   u00123 : constant Version_32 := 16#712a8ce9#;
   pragma Export (C, u00123, "gl__typesS");
   u00124 : constant Version_32 := 16#72d4fd8a#;
   pragma Export (C, u00124, "gl__algebraB");
   u00125 : constant Version_32 := 16#4721c722#;
   pragma Export (C, u00125, "gl__algebraS");
   u00126 : constant Version_32 := 16#3024ea54#;
   pragma Export (C, u00126, "gl__matricesB");
   u00127 : constant Version_32 := 16#cb7cb65e#;
   pragma Export (C, u00127, "gl__matricesS");
   u00128 : constant Version_32 := 16#e17718a9#;
   pragma Export (C, u00128, "gl__vectorsB");
   u00129 : constant Version_32 := 16#96a6a036#;
   pragma Export (C, u00129, "gl__vectorsS");
   u00130 : constant Version_32 := 16#06ac6c90#;
   pragma Export (C, u00130, "gl__blendingB");
   u00131 : constant Version_32 := 16#b4e140ae#;
   pragma Export (C, u00131, "gl__blendingS");
   u00132 : constant Version_32 := 16#3ae2e1f0#;
   pragma Export (C, u00132, "gl__enumsS");
   u00133 : constant Version_32 := 16#955b16f7#;
   pragma Export (C, u00133, "gl__togglesB");
   u00134 : constant Version_32 := 16#2481368d#;
   pragma Export (C, u00134, "gl__togglesS");
   u00135 : constant Version_32 := 16#1d71f917#;
   pragma Export (C, u00135, "gl__enums__getterB");
   u00136 : constant Version_32 := 16#086f74cb#;
   pragma Export (C, u00136, "gl__enums__getterS");
   u00137 : constant Version_32 := 16#8494593e#;
   pragma Export (C, u00137, "gl__buffersB");
   u00138 : constant Version_32 := 16#98dc24b1#;
   pragma Export (C, u00138, "gl__buffersS");
   u00139 : constant Version_32 := 16#3aefb0db#;
   pragma Export (C, u00139, "gl__low_level__enumsS");
   u00140 : constant Version_32 := 16#9e6ba9e8#;
   pragma Export (C, u00140, "gl__cullingB");
   u00141 : constant Version_32 := 16#f3c15fd8#;
   pragma Export (C, u00141, "gl__cullingS");
   u00142 : constant Version_32 := 16#b766aca3#;
   pragma Export (C, u00142, "gl__types__colorsS");
   u00143 : constant Version_32 := 16#d5273407#;
   pragma Export (C, u00143, "gl__enums__texturesS");
   u00144 : constant Version_32 := 16#80f524e9#;
   pragma Export (C, u00144, "gl__fixedB");
   u00145 : constant Version_32 := 16#3759d060#;
   pragma Export (C, u00145, "gl__fixedS");
   u00146 : constant Version_32 := 16#f58b58e0#;
   pragma Export (C, u00146, "gl__fixed__lightingB");
   u00147 : constant Version_32 := 16#63778488#;
   pragma Export (C, u00147, "gl__fixed__lightingS");
   u00148 : constant Version_32 := 16#f724738a#;
   pragma Export (C, u00148, "gl__fixed__texturesB");
   u00149 : constant Version_32 := 16#328a26b9#;
   pragma Export (C, u00149, "gl__fixed__texturesS");
   u00150 : constant Version_32 := 16#6a71ed8c#;
   pragma Export (C, u00150, "gl__helpersB");
   u00151 : constant Version_32 := 16#13e97148#;
   pragma Export (C, u00151, "gl__helpersS");
   u00152 : constant Version_32 := 16#ae310c76#;
   pragma Export (C, u00152, "gl__framebufferB");
   u00153 : constant Version_32 := 16#fd78039b#;
   pragma Export (C, u00153, "gl__framebufferS");
   u00154 : constant Version_32 := 16#f45a02fb#;
   pragma Export (C, u00154, "gl__pixelsB");
   u00155 : constant Version_32 := 16#e660255d#;
   pragma Export (C, u00155, "gl__pixelsS");
   u00156 : constant Version_32 := 16#84b54a85#;
   pragma Export (C, u00156, "gl__objectsB");
   u00157 : constant Version_32 := 16#504f2d47#;
   pragma Export (C, u00157, "gl__objectsS");
   u00158 : constant Version_32 := 16#e970647c#;
   pragma Export (C, u00158, "gl__objects__buffersB");
   u00159 : constant Version_32 := 16#981588c6#;
   pragma Export (C, u00159, "gl__objects__buffersS");
   u00160 : constant Version_32 := 16#179d7d28#;
   pragma Export (C, u00160, "ada__containersS");
   u00161 : constant Version_32 := 16#c89f77d5#;
   pragma Export (C, u00161, "ada__containers__helpersB");
   u00162 : constant Version_32 := 16#4adfc5eb#;
   pragma Export (C, u00162, "ada__containers__helpersS");
   u00163 : constant Version_32 := 16#020a3f4d#;
   pragma Export (C, u00163, "system__atomic_countersB");
   u00164 : constant Version_32 := 16#bc074276#;
   pragma Export (C, u00164, "system__atomic_countersS");
   u00165 : constant Version_32 := 16#8225628b#;
   pragma Export (C, u00165, "ada__containers__red_black_treesS");
   u00166 : constant Version_32 := 16#57674f80#;
   pragma Export (C, u00166, "system__finalization_mastersB");
   u00167 : constant Version_32 := 16#0b3c2f2b#;
   pragma Export (C, u00167, "system__finalization_mastersS");
   u00168 : constant Version_32 := 16#7268f812#;
   pragma Export (C, u00168, "system__img_boolB");
   u00169 : constant Version_32 := 16#fd821e10#;
   pragma Export (C, u00169, "system__img_boolS");
   u00170 : constant Version_32 := 16#20ec7aa3#;
   pragma Export (C, u00170, "system__ioB");
   u00171 : constant Version_32 := 16#961998b4#;
   pragma Export (C, u00171, "system__ioS");
   u00172 : constant Version_32 := 16#35d6ef80#;
   pragma Export (C, u00172, "system__storage_poolsB");
   u00173 : constant Version_32 := 16#732d884c#;
   pragma Export (C, u00173, "system__storage_poolsS");
   u00174 : constant Version_32 := 16#b31a5821#;
   pragma Export (C, u00174, "system__img_enum_newB");
   u00175 : constant Version_32 := 16#6917693b#;
   pragma Export (C, u00175, "system__img_enum_newS");
   u00176 : constant Version_32 := 16#021224f8#;
   pragma Export (C, u00176, "system__pool_globalB");
   u00177 : constant Version_32 := 16#29da5924#;
   pragma Export (C, u00177, "system__pool_globalS");
   u00178 : constant Version_32 := 16#eca5ecae#;
   pragma Export (C, u00178, "system__memoryB");
   u00179 : constant Version_32 := 16#512609cf#;
   pragma Export (C, u00179, "system__memoryS");
   u00180 : constant Version_32 := 16#d5d8c501#;
   pragma Export (C, u00180, "system__storage_pools__subpoolsB");
   u00181 : constant Version_32 := 16#e136d7bf#;
   pragma Export (C, u00181, "system__storage_pools__subpoolsS");
   u00182 : constant Version_32 := 16#84042202#;
   pragma Export (C, u00182, "system__storage_pools__subpools__finalizationB");
   u00183 : constant Version_32 := 16#8bd8fdc9#;
   pragma Export (C, u00183, "system__storage_pools__subpools__finalizationS");
   u00184 : constant Version_32 := 16#5aacb221#;
   pragma Export (C, u00184, "system__strings__stream_opsB");
   u00185 : constant Version_32 := 16#ec029138#;
   pragma Export (C, u00185, "system__strings__stream_opsS");
   u00186 : constant Version_32 := 16#c809f030#;
   pragma Export (C, u00186, "system__taskingB");
   u00187 : constant Version_32 := 16#848e268f#;
   pragma Export (C, u00187, "system__taskingS");
   u00188 : constant Version_32 := 16#fde20231#;
   pragma Export (C, u00188, "system__task_primitivesS");
   u00189 : constant Version_32 := 16#352452d1#;
   pragma Export (C, u00189, "system__os_interfaceB");
   u00190 : constant Version_32 := 16#863b4995#;
   pragma Export (C, u00190, "system__os_interfaceS");
   u00191 : constant Version_32 := 16#f6a874ae#;
   pragma Export (C, u00191, "interfaces__c__extensionsS");
   u00192 : constant Version_32 := 16#8788e4d2#;
   pragma Export (C, u00192, "system__os_constantsS");
   u00193 : constant Version_32 := 16#7e77a953#;
   pragma Export (C, u00193, "system__task_primitives__operationsB");
   u00194 : constant Version_32 := 16#54ffbebe#;
   pragma Export (C, u00194, "system__task_primitives__operationsS");
   u00195 : constant Version_32 := 16#89b55e64#;
   pragma Export (C, u00195, "system__interrupt_managementB");
   u00196 : constant Version_32 := 16#887626f9#;
   pragma Export (C, u00196, "system__interrupt_managementS");
   u00197 : constant Version_32 := 16#64507e17#;
   pragma Export (C, u00197, "system__multiprocessorsB");
   u00198 : constant Version_32 := 16#30f7f088#;
   pragma Export (C, u00198, "system__multiprocessorsS");
   u00199 : constant Version_32 := 16#2b2125d3#;
   pragma Export (C, u00199, "system__os_primitivesB");
   u00200 : constant Version_32 := 16#0fa60a0d#;
   pragma Export (C, u00200, "system__os_primitivesS");
   u00201 : constant Version_32 := 16#e0fce7f8#;
   pragma Export (C, u00201, "system__task_infoB");
   u00202 : constant Version_32 := 16#8841d2fa#;
   pragma Export (C, u00202, "system__task_infoS");
   u00203 : constant Version_32 := 16#83ab03df#;
   pragma Export (C, u00203, "system__tasking__debugB");
   u00204 : constant Version_32 := 16#de1ac8b1#;
   pragma Export (C, u00204, "system__tasking__debugS");
   u00205 : constant Version_32 := 16#fd83e873#;
   pragma Export (C, u00205, "system__concat_2B");
   u00206 : constant Version_32 := 16#0afbb82b#;
   pragma Export (C, u00206, "system__concat_2S");
   u00207 : constant Version_32 := 16#2b70b149#;
   pragma Export (C, u00207, "system__concat_3B");
   u00208 : constant Version_32 := 16#032b335e#;
   pragma Export (C, u00208, "system__concat_3S");
   u00209 : constant Version_32 := 16#9dca6636#;
   pragma Export (C, u00209, "system__img_lliB");
   u00210 : constant Version_32 := 16#19143a2a#;
   pragma Export (C, u00210, "system__img_lliS");
   u00211 : constant Version_32 := 16#617d5887#;
   pragma Export (C, u00211, "system__stack_usageB");
   u00212 : constant Version_32 := 16#3a3ac346#;
   pragma Export (C, u00212, "system__stack_usageS");
   u00213 : constant Version_32 := 16#0403cac5#;
   pragma Export (C, u00213, "gl__objects__framebuffersB");
   u00214 : constant Version_32 := 16#6568b295#;
   pragma Export (C, u00214, "gl__objects__framebuffersS");
   u00215 : constant Version_32 := 16#c164a034#;
   pragma Export (C, u00215, "ada__containers__hash_tablesS");
   u00216 : constant Version_32 := 16#c24eaf4d#;
   pragma Export (C, u00216, "ada__containers__prime_numbersB");
   u00217 : constant Version_32 := 16#6d3af8ed#;
   pragma Export (C, u00217, "ada__containers__prime_numbersS");
   u00218 : constant Version_32 := 16#de97e14a#;
   pragma Export (C, u00218, "gl__objects__renderbuffersB");
   u00219 : constant Version_32 := 16#123838ef#;
   pragma Export (C, u00219, "gl__objects__renderbuffersS");
   u00220 : constant Version_32 := 16#433ce8ca#;
   pragma Export (C, u00220, "gl__objects__texturesB");
   u00221 : constant Version_32 := 16#4ab935e5#;
   pragma Export (C, u00221, "gl__objects__texturesS");
   u00222 : constant Version_32 := 16#ed58c24a#;
   pragma Export (C, u00222, "gl__enums__indexesB");
   u00223 : constant Version_32 := 16#359524ae#;
   pragma Export (C, u00223, "gl__enums__indexesS");
   u00224 : constant Version_32 := 16#d56a231f#;
   pragma Export (C, u00224, "gl__objects__programsB");
   u00225 : constant Version_32 := 16#f1cfa276#;
   pragma Export (C, u00225, "gl__objects__programsS");
   u00226 : constant Version_32 := 16#076c2684#;
   pragma Export (C, u00226, "gl__objects__shadersB");
   u00227 : constant Version_32 := 16#ae71b85a#;
   pragma Export (C, u00227, "gl__objects__shadersS");
   u00228 : constant Version_32 := 16#eb291c74#;
   pragma Export (C, u00228, "gl__objects__shaders__listsB");
   u00229 : constant Version_32 := 16#e2fdf35e#;
   pragma Export (C, u00229, "gl__objects__shaders__listsS");
   u00230 : constant Version_32 := 16#b1650c94#;
   pragma Export (C, u00230, "gl__objects__listsB");
   u00231 : constant Version_32 := 16#99f0c725#;
   pragma Export (C, u00231, "gl__objects__listsS");
   u00232 : constant Version_32 := 16#b5bff27e#;
   pragma Export (C, u00232, "gl__uniformsB");
   u00233 : constant Version_32 := 16#9820d682#;
   pragma Export (C, u00233, "gl__uniformsS");
   u00234 : constant Version_32 := 16#8bb0718d#;
   pragma Export (C, u00234, "gl__rasterizationB");
   u00235 : constant Version_32 := 16#60ee46e6#;
   pragma Export (C, u00235, "gl__rasterizationS");
   u00236 : constant Version_32 := 16#06711897#;
   pragma Export (C, u00236, "gl__load_function_pointersB");
   u00237 : constant Version_32 := 16#80136750#;
   pragma Export (C, u00237, "gl__load_function_pointersS");
   u00238 : constant Version_32 := 16#99fdb80e#;
   pragma Export (C, u00238, "gl__api__subprogram_referenceB");
   u00239 : constant Version_32 := 16#c1bd0aa8#;
   pragma Export (C, u00239, "gl__api__subprogram_referenceS");
   u00240 : constant Version_32 := 16#31192e77#;
   pragma Export (C, u00240, "gl__api__mac_os_xB");
   u00241 : constant Version_32 := 16#d952b7e3#;
   pragma Export (C, u00241, "gl__api__mac_os_xS");
   u00242 : constant Version_32 := 16#ee837e72#;
   pragma Export (C, u00242, "glfw__windows__contextB");
   u00243 : constant Version_32 := 16#26750862#;
   pragma Export (C, u00243, "glfw__windows__contextS");
   u00244 : constant Version_32 := 16#a608a60a#;
   pragma Export (C, u00244, "initialize_with_callbacksB");
   u00245 : constant Version_32 := 16#146bacd6#;
   pragma Export (C, u00245, "initialize_with_callbacksS");
   u00246 : constant Version_32 := 16#6b9992c2#;
   pragma Export (C, u00246, "glfw__windows__hintsB");
   u00247 : constant Version_32 := 16#7de353f4#;
   pragma Export (C, u00247, "glfw__windows__hintsS");
   u00248 : constant Version_32 := 16#e3d5a73b#;
   pragma Export (C, u00248, "utilitiesB");
   u00249 : constant Version_32 := 16#6f03f4bd#;
   pragma Export (C, u00249, "utilitiesS");
   u00250 : constant Version_32 := 16#e6d4fa36#;
   pragma Export (C, u00250, "ada__stringsS");
   u00251 : constant Version_32 := 16#c6ca4532#;
   pragma Export (C, u00251, "ada__strings__unboundedB");
   u00252 : constant Version_32 := 16#6552cb60#;
   pragma Export (C, u00252, "ada__strings__unboundedS");
   u00253 : constant Version_32 := 16#2eb48a6d#;
   pragma Export (C, u00253, "ada__strings__searchB");
   u00254 : constant Version_32 := 16#c1ab8667#;
   pragma Export (C, u00254, "ada__strings__searchS");
   u00255 : constant Version_32 := 16#96df1a3f#;
   pragma Export (C, u00255, "ada__strings__mapsB");
   u00256 : constant Version_32 := 16#1e526bec#;
   pragma Export (C, u00256, "ada__strings__mapsS");
   u00257 : constant Version_32 := 16#7ca1465f#;
   pragma Export (C, u00257, "system__bit_opsB");
   u00258 : constant Version_32 := 16#0765e3a3#;
   pragma Export (C, u00258, "system__bit_opsS");
   u00259 : constant Version_32 := 16#5b4659fa#;
   pragma Export (C, u00259, "ada__charactersS");
   u00260 : constant Version_32 := 16#4b7bb96a#;
   pragma Export (C, u00260, "ada__characters__latin_1S");
   u00261 : constant Version_32 := 16#acee74ad#;
   pragma Export (C, u00261, "system__compare_array_unsigned_8B");
   u00262 : constant Version_32 := 16#a1581e76#;
   pragma Export (C, u00262, "system__compare_array_unsigned_8S");
   u00263 : constant Version_32 := 16#a8025f3c#;
   pragma Export (C, u00263, "system__address_operationsB");
   u00264 : constant Version_32 := 16#1b57d1c8#;
   pragma Export (C, u00264, "system__address_operationsS");
   u00265 : constant Version_32 := 16#03d66431#;
   pragma Export (C, u00265, "gl__contextB");
   u00266 : constant Version_32 := 16#e2a8be33#;
   pragma Export (C, u00266, "gl__contextS");
   u00267 : constant Version_32 := 16#97ae1e3d#;
   pragma Export (C, u00267, "ada__strings__fixedB");
   u00268 : constant Version_32 := 16#fec1aafc#;
   pragma Export (C, u00268, "ada__strings__fixedS");
   u00269 : constant Version_32 := 16#932a4690#;
   pragma Export (C, u00269, "system__concat_4B");
   u00270 : constant Version_32 := 16#763f44db#;
   pragma Export (C, u00270, "system__concat_4S");
   u00271 : constant Version_32 := 16#8f828546#;
   pragma Export (C, u00271, "system__img_realB");
   u00272 : constant Version_32 := 16#97c0f869#;
   pragma Export (C, u00272, "system__img_realS");
   u00273 : constant Version_32 := 16#1b28662b#;
   pragma Export (C, u00273, "system__float_controlB");
   u00274 : constant Version_32 := 16#e8a72cc7#;
   pragma Export (C, u00274, "system__float_controlS");
   u00275 : constant Version_32 := 16#54da27e6#;
   pragma Export (C, u00275, "system__img_lluB");
   u00276 : constant Version_32 := 16#1f5d1d2a#;
   pragma Export (C, u00276, "system__img_lluS");
   u00277 : constant Version_32 := 16#8631cc2e#;
   pragma Export (C, u00277, "system__img_unsB");
   u00278 : constant Version_32 := 16#c960211e#;
   pragma Export (C, u00278, "system__img_unsS");
   u00279 : constant Version_32 := 16#582b098c#;
   pragma Export (C, u00279, "system__powten_tableS");
   u00280 : constant Version_32 := 16#c9a87e77#;
   pragma Export (C, u00280, "mathsB");
   u00281 : constant Version_32 := 16#5f6feba4#;
   pragma Export (C, u00281, "mathsS");
   u00282 : constant Version_32 := 16#cd2959fb#;
   pragma Export (C, u00282, "ada__numericsS");
   u00283 : constant Version_32 := 16#e5114ee9#;
   pragma Export (C, u00283, "ada__numerics__auxB");
   u00284 : constant Version_32 := 16#9f6e24ed#;
   pragma Export (C, u00284, "ada__numerics__auxS");
   u00285 : constant Version_32 := 16#6533c8fa#;
   pragma Export (C, u00285, "system__machine_codeS");
   u00286 : constant Version_32 := 16#d976e2b4#;
   pragma Export (C, u00286, "ada__numerics__float_randomB");
   u00287 : constant Version_32 := 16#62aa8dd2#;
   pragma Export (C, u00287, "ada__numerics__float_randomS");
   u00288 : constant Version_32 := 16#93bf75e3#;
   pragma Export (C, u00288, "system__random_numbersB");
   u00289 : constant Version_32 := 16#cb43df61#;
   pragma Export (C, u00289, "system__random_numbersS");
   u00290 : constant Version_32 := 16#15692802#;
   pragma Export (C, u00290, "system__random_seedB");
   u00291 : constant Version_32 := 16#534b46a0#;
   pragma Export (C, u00291, "system__random_seedS");
   u00292 : constant Version_32 := 16#57c21ad4#;
   pragma Export (C, u00292, "ada__calendarB");
   u00293 : constant Version_32 := 16#31350a81#;
   pragma Export (C, u00293, "ada__calendarS");
   u00294 : constant Version_32 := 16#5276dcb7#;
   pragma Export (C, u00294, "system__val_unsB");
   u00295 : constant Version_32 := 16#63926050#;
   pragma Export (C, u00295, "system__val_unsS");
   u00296 : constant Version_32 := 16#dd6d0ce5#;
   pragma Export (C, u00296, "quaternionsB");
   u00297 : constant Version_32 := 16#c9545f8f#;
   pragma Export (C, u00297, "quaternionsS");
   u00298 : constant Version_32 := 16#46b1f5ea#;
   pragma Export (C, u00298, "system__concat_8B");
   u00299 : constant Version_32 := 16#eb5c222c#;
   pragma Export (C, u00299, "system__concat_8S");
   u00300 : constant Version_32 := 16#46899fd1#;
   pragma Export (C, u00300, "system__concat_7B");
   u00301 : constant Version_32 := 16#f49c34e4#;
   pragma Export (C, u00301, "system__concat_7S");
   u00302 : constant Version_32 := 16#a83b7c85#;
   pragma Export (C, u00302, "system__concat_6B");
   u00303 : constant Version_32 := 16#da9c4249#;
   pragma Export (C, u00303, "system__concat_6S");
   u00304 : constant Version_32 := 16#608e2cd1#;
   pragma Export (C, u00304, "system__concat_5B");
   u00305 : constant Version_32 := 16#8f052cd5#;
   pragma Export (C, u00305, "system__concat_5S");
   u00306 : constant Version_32 := 16#b2a569d2#;
   pragma Export (C, u00306, "system__exn_llfB");
   u00307 : constant Version_32 := 16#b425d427#;
   pragma Export (C, u00307, "system__exn_llfS");
   u00308 : constant Version_32 := 16#6d473be8#;
   pragma Export (C, u00308, "input_callbackB");
   u00309 : constant Version_32 := 16#51674bc0#;
   pragma Export (C, u00309, "input_callbackS");
   u00310 : constant Version_32 := 16#37dbc453#;
   pragma Export (C, u00310, "main_loopB");
   u00311 : constant Version_32 := 16#a8b5fe81#;
   pragma Export (C, u00311, "main_loopS");
   u00312 : constant Version_32 := 16#45efd08d#;
   pragma Export (C, u00312, "audio_managerB");
   u00313 : constant Version_32 := 16#2fb8867c#;
   pragma Export (C, u00313, "audio_managerS");
   u00314 : constant Version_32 := 16#fdffa954#;
   pragma Export (C, u00314, "fmodB");
   u00315 : constant Version_32 := 16#46544bfb#;
   pragma Export (C, u00315, "fmodS");
   u00316 : constant Version_32 := 16#2a133f5c#;
   pragma Export (C, u00316, "fmod__apiS");
   u00317 : constant Version_32 := 16#5fb634c7#;
   pragma Export (C, u00317, "fmod_commonS");
   u00318 : constant Version_32 := 16#c9f3bc01#;
   pragma Export (C, u00318, "gl__windowB");
   u00319 : constant Version_32 := 16#f2bfa170#;
   pragma Export (C, u00319, "gl__windowS");
   u00320 : constant Version_32 := 16#f27fe161#;
   pragma Export (C, u00320, "input_managerB");
   u00321 : constant Version_32 := 16#7aadb3df#;
   pragma Export (C, u00321, "input_managerS");
   u00322 : constant Version_32 := 16#69ed6513#;
   pragma Export (C, u00322, "sprite_managerB");
   u00323 : constant Version_32 := 16#16534747#;
   pragma Export (C, u00323, "sprite_managerS");
   u00324 : constant Version_32 := 16#6164e7d1#;
   pragma Export (C, u00324, "gl__imagesB");
   u00325 : constant Version_32 := 16#13f3f6e1#;
   pragma Export (C, u00325, "gl__imagesS");
   u00326 : constant Version_32 := 16#aa86ceb7#;
   pragma Export (C, u00326, "ada__streams__stream_ioB");
   u00327 : constant Version_32 := 16#246a8ddb#;
   pragma Export (C, u00327, "ada__streams__stream_ioS");
   u00328 : constant Version_32 := 16#5de653db#;
   pragma Export (C, u00328, "system__communicationB");
   u00329 : constant Version_32 := 16#113b3a29#;
   pragma Export (C, u00329, "system__communicationS");
   u00330 : constant Version_32 := 16#9cb8dac1#;
   pragma Export (C, u00330, "gidB");
   u00331 : constant Version_32 := 16#144ded39#;
   pragma Export (C, u00331, "gidS");
   u00332 : constant Version_32 := 16#0c07b229#;
   pragma Export (C, u00332, "gid__decoding_bmpB");
   u00333 : constant Version_32 := 16#cf674d1f#;
   pragma Export (C, u00333, "gid__decoding_bmpS");
   u00334 : constant Version_32 := 16#322cb2a8#;
   pragma Export (C, u00334, "gid__bufferingB");
   u00335 : constant Version_32 := 16#f8fa23a1#;
   pragma Export (C, u00335, "gid__bufferingS");
   u00336 : constant Version_32 := 16#13316071#;
   pragma Export (C, u00336, "gid__decoding_gifB");
   u00337 : constant Version_32 := 16#a295ca9a#;
   pragma Export (C, u00337, "gid__decoding_gifS");
   u00338 : constant Version_32 := 16#6c95948f#;
   pragma Export (C, u00338, "gid__color_tablesB");
   u00339 : constant Version_32 := 16#63e58530#;
   pragma Export (C, u00339, "gid__color_tablesS");
   u00340 : constant Version_32 := 16#74f58003#;
   pragma Export (C, u00340, "gid__decoding_jpgB");
   u00341 : constant Version_32 := 16#c9e3db0e#;
   pragma Export (C, u00341, "gid__decoding_jpgS");
   u00342 : constant Version_32 := 16#f64b89a4#;
   pragma Export (C, u00342, "ada__integer_text_ioB");
   u00343 : constant Version_32 := 16#2ec7c168#;
   pragma Export (C, u00343, "ada__integer_text_ioS");
   u00344 : constant Version_32 := 16#fdedfd10#;
   pragma Export (C, u00344, "ada__text_io__integer_auxB");
   u00345 : constant Version_32 := 16#2fe01d89#;
   pragma Export (C, u00345, "ada__text_io__integer_auxS");
   u00346 : constant Version_32 := 16#181dc502#;
   pragma Export (C, u00346, "ada__text_io__generic_auxB");
   u00347 : constant Version_32 := 16#305a076a#;
   pragma Export (C, u00347, "ada__text_io__generic_auxS");
   u00348 : constant Version_32 := 16#db42ae56#;
   pragma Export (C, u00348, "system__img_biuB");
   u00349 : constant Version_32 := 16#90b695a4#;
   pragma Export (C, u00349, "system__img_biuS");
   u00350 : constant Version_32 := 16#244fa59d#;
   pragma Export (C, u00350, "system__img_llbB");
   u00351 : constant Version_32 := 16#d171855a#;
   pragma Export (C, u00351, "system__img_llbS");
   u00352 : constant Version_32 := 16#cd1fde06#;
   pragma Export (C, u00352, "system__img_llwB");
   u00353 : constant Version_32 := 16#781da6cc#;
   pragma Export (C, u00353, "system__img_llwS");
   u00354 : constant Version_32 := 16#811cd12a#;
   pragma Export (C, u00354, "system__img_wiuB");
   u00355 : constant Version_32 := 16#fef71236#;
   pragma Export (C, u00355, "system__img_wiuS");
   u00356 : constant Version_32 := 16#65de8d35#;
   pragma Export (C, u00356, "system__val_intB");
   u00357 : constant Version_32 := 16#bda40698#;
   pragma Export (C, u00357, "system__val_intS");
   u00358 : constant Version_32 := 16#914b0305#;
   pragma Export (C, u00358, "system__val_lliB");
   u00359 : constant Version_32 := 16#6435fd0b#;
   pragma Export (C, u00359, "system__val_lliS");
   u00360 : constant Version_32 := 16#8b514259#;
   pragma Export (C, u00360, "gid__decoding_pngB");
   u00361 : constant Version_32 := 16#35bdda1e#;
   pragma Export (C, u00361, "gid__decoding_pngS");
   u00362 : constant Version_32 := 16#38635d25#;
   pragma Export (C, u00362, "gid__decoding_png__huffmanB");
   u00363 : constant Version_32 := 16#39874414#;
   pragma Export (C, u00363, "gid__decoding_png__huffmanS");
   u00364 : constant Version_32 := 16#655cb48e#;
   pragma Export (C, u00364, "system__val_enumB");
   u00365 : constant Version_32 := 16#6a5a8400#;
   pragma Export (C, u00365, "system__val_enumS");
   u00366 : constant Version_32 := 16#48bd9e13#;
   pragma Export (C, u00366, "gid__decoding_pnmB");
   u00367 : constant Version_32 := 16#21e5d6ea#;
   pragma Export (C, u00367, "gid__decoding_pnmS");
   u00368 : constant Version_32 := 16#d54d8e82#;
   pragma Export (C, u00368, "gid__decoding_tgaB");
   u00369 : constant Version_32 := 16#03a3bb7a#;
   pragma Export (C, u00369, "gid__decoding_tgaS");
   u00370 : constant Version_32 := 16#f09ab7b5#;
   pragma Export (C, u00370, "gid__headersB");
   u00371 : constant Version_32 := 16#63ab9cdf#;
   pragma Export (C, u00371, "gid__headersS");
   u00372 : constant Version_32 := 16#2977d08d#;
   pragma Export (C, u00372, "ada__strings__boundedB");
   u00373 : constant Version_32 := 16#5ea9a713#;
   pragma Export (C, u00373, "ada__strings__boundedS");
   u00374 : constant Version_32 := 16#7ec26662#;
   pragma Export (C, u00374, "ada__strings__superboundedB");
   u00375 : constant Version_32 := 16#da6addee#;
   pragma Export (C, u00375, "ada__strings__superboundedS");
   u00376 : constant Version_32 := 16#0c962e51#;
   pragma Export (C, u00376, "gl__objects__textures__targetsB");
   u00377 : constant Version_32 := 16#7db95bfc#;
   pragma Export (C, u00377, "gl__objects__textures__targetsS");
   u00378 : constant Version_32 := 16#af2a904c#;
   pragma Export (C, u00378, "gl__objects__textures__with_1d_loaderB");
   u00379 : constant Version_32 := 16#586b1520#;
   pragma Export (C, u00379, "gl__objects__textures__with_1d_loaderS");
   u00380 : constant Version_32 := 16#2054737a#;
   pragma Export (C, u00380, "gl__objects__textures__with_2d_loaderB");
   u00381 : constant Version_32 := 16#2f2c57e7#;
   pragma Export (C, u00381, "gl__objects__textures__with_2d_loaderS");
   u00382 : constant Version_32 := 16#3569430c#;
   pragma Export (C, u00382, "gl__objects__textures__with_3d_loaderB");
   u00383 : constant Version_32 := 16#92de9c47#;
   pragma Export (C, u00383, "gl__objects__textures__with_3d_loaderS");
   u00384 : constant Version_32 := 16#abf0e454#;
   pragma Export (C, u00384, "gl__objects__vertex_arraysB");
   u00385 : constant Version_32 := 16#a18cb6ac#;
   pragma Export (C, u00385, "gl__objects__vertex_arraysS");
   u00386 : constant Version_32 := 16#f2424870#;
   pragma Export (C, u00386, "textures_managerB");
   u00387 : constant Version_32 := 16#2e98f182#;
   pragma Export (C, u00387, "textures_managerS");
   u00388 : constant Version_32 := 16#004c7565#;
   pragma Export (C, u00388, "levels_managerB");
   u00389 : constant Version_32 := 16#7c642367#;
   pragma Export (C, u00389, "levels_managerS");
   u00390 : constant Version_32 := 16#600fc62e#;
   pragma Export (C, u00390, "player_managerB");
   u00391 : constant Version_32 := 16#c727fdc8#;
   pragma Export (C, u00391, "player_managerS");
   u00392 : constant Version_32 := 16#7d0be600#;
   pragma Export (C, u00392, "text_managerB");
   u00393 : constant Version_32 := 16#68f0ddbd#;
   pragma Export (C, u00393, "text_managerS");
   u00394 : constant Version_32 := 16#a58dceb8#;
   pragma Export (C, u00394, "program_loaderB");
   u00395 : constant Version_32 := 16#6451e270#;
   pragma Export (C, u00395, "program_loaderS");
   u00396 : constant Version_32 := 16#3ca2e7b7#;
   pragma Export (C, u00396, "ada__directoriesB");
   u00397 : constant Version_32 := 16#7b0ecd0f#;
   pragma Export (C, u00397, "ada__directoriesS");
   u00398 : constant Version_32 := 16#89410887#;
   pragma Export (C, u00398, "ada__calendar__formattingB");
   u00399 : constant Version_32 := 16#a2aff7a7#;
   pragma Export (C, u00399, "ada__calendar__formattingS");
   u00400 : constant Version_32 := 16#974d849e#;
   pragma Export (C, u00400, "ada__calendar__time_zonesB");
   u00401 : constant Version_32 := 16#ade8f076#;
   pragma Export (C, u00401, "ada__calendar__time_zonesS");
   u00402 : constant Version_32 := 16#406460f1#;
   pragma Export (C, u00402, "system__val_realB");
   u00403 : constant Version_32 := 16#0624832e#;
   pragma Export (C, u00403, "system__val_realS");
   u00404 : constant Version_32 := 16#8f637df8#;
   pragma Export (C, u00404, "ada__characters__handlingB");
   u00405 : constant Version_32 := 16#3b3f6154#;
   pragma Export (C, u00405, "ada__characters__handlingS");
   u00406 : constant Version_32 := 16#92f05f13#;
   pragma Export (C, u00406, "ada__strings__maps__constantsS");
   u00407 : constant Version_32 := 16#d78e1442#;
   pragma Export (C, u00407, "ada__directories__hierarchical_file_namesB");
   u00408 : constant Version_32 := 16#752941c9#;
   pragma Export (C, u00408, "ada__directories__hierarchical_file_namesS");
   u00409 : constant Version_32 := 16#ab4ad33a#;
   pragma Export (C, u00409, "ada__directories__validityB");
   u00410 : constant Version_32 := 16#498b13d5#;
   pragma Export (C, u00410, "ada__directories__validityS");
   u00411 : constant Version_32 := 16#6e03b601#;
   pragma Export (C, u00411, "system__file_attributesS");
   u00412 : constant Version_32 := 16#95f86c43#;
   pragma Export (C, u00412, "system__regexpB");
   u00413 : constant Version_32 := 16#2b69c837#;
   pragma Export (C, u00413, "system__regexpS");
   u00414 : constant Version_32 := 16#f34d588f#;
   pragma Export (C, u00414, "gl__filesB");
   u00415 : constant Version_32 := 16#07708aff#;
   pragma Export (C, u00415, "gl__filesS");
   u00416 : constant Version_32 := 16#0460865d#;
   pragma Export (C, u00416, "system__direct_ioB");
   u00417 : constant Version_32 := 16#aa3a89c5#;
   pragma Export (C, u00417, "system__direct_ioS");
   u00418 : constant Version_32 := 16#2b899020#;
   pragma Export (C, u00418, "text_managementB");
   u00419 : constant Version_32 := 16#20cc7cda#;
   pragma Export (C, u00419, "text_managementS");
   u00420 : constant Version_32 := 16#0a7bb570#;
   pragma Export (C, u00420, "gl__textB");
   u00421 : constant Version_32 := 16#33291c51#;
   pragma Export (C, u00421, "gl__textS");
   u00422 : constant Version_32 := 16#2abd56d9#;
   pragma Export (C, u00422, "ftB");
   u00423 : constant Version_32 := 16#7c7d0f92#;
   pragma Export (C, u00423, "ftS");
   u00424 : constant Version_32 := 16#b31bdd14#;
   pragma Export (C, u00424, "ft__apiS");
   u00425 : constant Version_32 := 16#61c8792f#;
   pragma Export (C, u00425, "ft__errorsB");
   u00426 : constant Version_32 := 16#71c83461#;
   pragma Export (C, u00426, "ft__errorsS");
   u00427 : constant Version_32 := 16#24ffc744#;
   pragma Export (C, u00427, "ft__facesB");
   u00428 : constant Version_32 := 16#750a9581#;
   pragma Export (C, u00428, "ft__facesS");
   u00429 : constant Version_32 := 16#f5de6f99#;
   pragma Export (C, u00429, "ft__glyphsB");
   u00430 : constant Version_32 := 16#8ce50a45#;
   pragma Export (C, u00430, "ft__glyphsS");
   u00431 : constant Version_32 := 16#398504ff#;
   pragma Export (C, u00431, "ft__api__glyphsS");
   u00432 : constant Version_32 := 16#d0d6f564#;
   pragma Export (C, u00432, "gl__text__utf8B");
   u00433 : constant Version_32 := 16#ee181e66#;
   pragma Export (C, u00433, "gl__text__utf8S");
   u00434 : constant Version_32 := 16#20236a91#;
   pragma Export (C, u00434, "system__tasking__stagesB");
   u00435 : constant Version_32 := 16#81567080#;
   pragma Export (C, u00435, "system__tasking__stagesS");
   u00436 : constant Version_32 := 16#100eaf58#;
   pragma Export (C, u00436, "system__restrictionsB");
   u00437 : constant Version_32 := 16#e13231fb#;
   pragma Export (C, u00437, "system__restrictionsS");
   u00438 : constant Version_32 := 16#ec943981#;
   pragma Export (C, u00438, "system__tasking__initializationB");
   u00439 : constant Version_32 := 16#cd0eb8a9#;
   pragma Export (C, u00439, "system__tasking__initializationS");
   u00440 : constant Version_32 := 16#e4414fdd#;
   pragma Export (C, u00440, "system__soft_links__taskingB");
   u00441 : constant Version_32 := 16#e939497e#;
   pragma Export (C, u00441, "system__soft_links__taskingS");
   u00442 : constant Version_32 := 16#3880736e#;
   pragma Export (C, u00442, "ada__exceptions__is_null_occurrenceB");
   u00443 : constant Version_32 := 16#6fde25af#;
   pragma Export (C, u00443, "ada__exceptions__is_null_occurrenceS");
   u00444 : constant Version_32 := 16#1285a074#;
   pragma Export (C, u00444, "system__tasking__task_attributesB");
   u00445 : constant Version_32 := 16#7dbadc03#;
   pragma Export (C, u00445, "system__tasking__task_attributesS");
   u00446 : constant Version_32 := 16#1e2f902a#;
   pragma Export (C, u00446, "system__tasking__queuingB");
   u00447 : constant Version_32 := 16#73e13001#;
   pragma Export (C, u00447, "system__tasking__queuingS");
   u00448 : constant Version_32 := 16#ffeb88b5#;
   pragma Export (C, u00448, "system__tasking__protected_objectsB");
   u00449 : constant Version_32 := 16#242da0e0#;
   pragma Export (C, u00449, "system__tasking__protected_objectsS");
   u00450 : constant Version_32 := 16#d486da22#;
   pragma Export (C, u00450, "system__tasking__protected_objects__entriesB");
   u00451 : constant Version_32 := 16#7daf93e7#;
   pragma Export (C, u00451, "system__tasking__protected_objects__entriesS");
   u00452 : constant Version_32 := 16#b7f86010#;
   pragma Export (C, u00452, "system__tasking__rendezvousB");
   u00453 : constant Version_32 := 16#e93c6c5f#;
   pragma Export (C, u00453, "system__tasking__rendezvousS");
   u00454 : constant Version_32 := 16#89ce3912#;
   pragma Export (C, u00454, "system__tasking__entry_callsB");
   u00455 : constant Version_32 := 16#526fb901#;
   pragma Export (C, u00455, "system__tasking__entry_callsS");
   u00456 : constant Version_32 := 16#6848313e#;
   pragma Export (C, u00456, "system__tasking__protected_objects__operationsB");
   u00457 : constant Version_32 := 16#343fde45#;
   pragma Export (C, u00457, "system__tasking__protected_objects__operationsS");
   u00458 : constant Version_32 := 16#d88190b7#;
   pragma Export (C, u00458, "system__tasking__utilitiesB");
   u00459 : constant Version_32 := 16#3e4ab368#;
   pragma Export (C, u00459, "system__tasking__utilitiesS");
   u00460 : constant Version_32 := 16#90272385#;
   pragma Export (C, u00460, "ada__real_timeB");
   u00461 : constant Version_32 := 16#1ad7dfc0#;
   pragma Export (C, u00461, "ada__real_timeS");

   --  BEGIN ELABORATION ORDER
   --  ada%s
   --  ada.characters%s
   --  ada.characters.latin_1%s
   --  interfaces%s
   --  system%s
   --  system.address_operations%s
   --  system.address_operations%b
   --  system.atomic_counters%s
   --  system.atomic_counters%b
   --  system.exn_llf%s
   --  system.exn_llf%b
   --  system.float_control%s
   --  system.float_control%b
   --  system.img_bool%s
   --  system.img_bool%b
   --  system.img_enum_new%s
   --  system.img_enum_new%b
   --  system.img_int%s
   --  system.img_int%b
   --  system.img_lli%s
   --  system.img_lli%b
   --  system.io%s
   --  system.io%b
   --  system.machine_code%s
   --  system.os_primitives%s
   --  system.os_primitives%b
   --  system.parameters%s
   --  system.parameters%b
   --  system.crtl%s
   --  interfaces.c_streams%s
   --  interfaces.c_streams%b
   --  system.powten_table%s
   --  system.restrictions%s
   --  system.restrictions%b
   --  system.storage_elements%s
   --  system.storage_elements%b
   --  system.stack_checking%s
   --  system.stack_checking%b
   --  system.stack_usage%s
   --  system.stack_usage%b
   --  system.string_hash%s
   --  system.string_hash%b
   --  system.htable%s
   --  system.htable%b
   --  system.strings%s
   --  system.strings%b
   --  system.task_info%s
   --  system.task_info%b
   --  system.traceback_entries%s
   --  system.traceback_entries%b
   --  system.unsigned_types%s
   --  system.img_biu%s
   --  system.img_biu%b
   --  system.img_llb%s
   --  system.img_llb%b
   --  system.img_llu%s
   --  system.img_llu%b
   --  system.img_llw%s
   --  system.img_llw%b
   --  system.img_uns%s
   --  system.img_uns%b
   --  system.img_wiu%s
   --  system.img_wiu%b
   --  system.wch_con%s
   --  system.wch_con%b
   --  system.wch_jis%s
   --  system.wch_jis%b
   --  system.wch_cnv%s
   --  system.wch_cnv%b
   --  system.compare_array_unsigned_8%s
   --  system.compare_array_unsigned_8%b
   --  system.concat_2%s
   --  system.concat_2%b
   --  system.concat_3%s
   --  system.concat_3%b
   --  system.concat_4%s
   --  system.concat_4%b
   --  system.concat_5%s
   --  system.concat_5%b
   --  system.concat_6%s
   --  system.concat_6%b
   --  system.concat_7%s
   --  system.concat_7%b
   --  system.concat_8%s
   --  system.concat_8%b
   --  system.traceback%s
   --  system.traceback%b
   --  system.secondary_stack%s
   --  system.standard_library%s
   --  ada.exceptions%s
   --  system.exceptions_debug%s
   --  system.exceptions_debug%b
   --  system.soft_links%s
   --  system.wch_stw%s
   --  system.wch_stw%b
   --  ada.exceptions.last_chance_handler%s
   --  ada.exceptions.last_chance_handler%b
   --  ada.exceptions.traceback%s
   --  ada.exceptions.traceback%b
   --  system.address_image%s
   --  system.address_image%b
   --  system.exception_table%s
   --  system.exception_table%b
   --  system.exceptions%s
   --  system.exceptions%b
   --  system.exceptions.machine%s
   --  system.exceptions.machine%b
   --  system.memory%s
   --  system.memory%b
   --  system.secondary_stack%b
   --  system.soft_links.initialize%s
   --  system.soft_links.initialize%b
   --  system.soft_links%b
   --  system.standard_library%b
   --  system.traceback.symbolic%s
   --  system.traceback.symbolic%b
   --  ada.exceptions%b
   --  ada.containers%s
   --  ada.containers.prime_numbers%s
   --  ada.containers.prime_numbers%b
   --  ada.exceptions.is_null_occurrence%s
   --  ada.exceptions.is_null_occurrence%b
   --  ada.io_exceptions%s
   --  ada.numerics%s
   --  ada.strings%s
   --  interfaces.c%s
   --  interfaces.c%b
   --  interfaces.c.extensions%s
   --  interfaces.c.strings%s
   --  interfaces.c.strings%b
   --  system.case_util%s
   --  system.case_util%b
   --  system.fat_flt%s
   --  system.fat_lflt%s
   --  system.fat_llf%s
   --  ada.numerics.aux%s
   --  ada.numerics.aux%b
   --  system.fat_sflt%s
   --  system.img_real%s
   --  system.img_real%b
   --  system.multiprocessors%s
   --  system.multiprocessors%b
   --  system.os_constants%s
   --  system.os_interface%s
   --  system.os_interface%b
   --  system.interrupt_management%s
   --  system.interrupt_management%b
   --  system.os_lib%s
   --  system.os_lib%b
   --  system.task_primitives%s
   --  system.tasking%s
   --  system.task_primitives.operations%s
   --  system.tasking.debug%s
   --  system.tasking.debug%b
   --  system.task_primitives.operations%b
   --  system.tasking%b
   --  system.val_util%s
   --  system.val_util%b
   --  system.val_enum%s
   --  system.val_enum%b
   --  system.val_llu%s
   --  system.val_llu%b
   --  ada.tags%s
   --  ada.tags%b
   --  ada.streams%s
   --  ada.streams%b
   --  system.communication%s
   --  system.communication%b
   --  system.file_control_block%s
   --  system.finalization_root%s
   --  system.finalization_root%b
   --  ada.finalization%s
   --  ada.containers.helpers%s
   --  ada.containers.helpers%b
   --  ada.containers.hash_tables%s
   --  ada.containers.red_black_trees%s
   --  system.file_io%s
   --  system.file_io%b
   --  ada.streams.stream_io%s
   --  ada.streams.stream_io%b
   --  system.storage_pools%s
   --  system.storage_pools%b
   --  system.finalization_masters%s
   --  system.finalization_masters%b
   --  system.storage_pools.subpools%s
   --  system.storage_pools.subpools.finalization%s
   --  system.storage_pools.subpools.finalization%b
   --  system.storage_pools.subpools%b
   --  system.stream_attributes%s
   --  system.stream_attributes.xdr%s
   --  system.stream_attributes.xdr%b
   --  system.stream_attributes%b
   --  system.val_lli%s
   --  system.val_lli%b
   --  system.val_real%s
   --  system.val_real%b
   --  system.val_uns%s
   --  system.val_uns%b
   --  system.val_int%s
   --  system.val_int%b
   --  ada.calendar%s
   --  ada.calendar%b
   --  ada.calendar.time_zones%s
   --  ada.calendar.time_zones%b
   --  ada.calendar.formatting%s
   --  ada.calendar.formatting%b
   --  ada.real_time%s
   --  ada.real_time%b
   --  ada.text_io%s
   --  ada.text_io%b
   --  ada.text_io.generic_aux%s
   --  ada.text_io.generic_aux%b
   --  ada.text_io.integer_aux%s
   --  ada.text_io.integer_aux%b
   --  ada.integer_text_io%s
   --  ada.integer_text_io%b
   --  system.bit_ops%s
   --  system.bit_ops%b
   --  ada.strings.maps%s
   --  ada.strings.maps%b
   --  ada.strings.maps.constants%s
   --  ada.characters.handling%s
   --  ada.characters.handling%b
   --  ada.strings.search%s
   --  ada.strings.search%b
   --  ada.strings.fixed%s
   --  ada.strings.fixed%b
   --  ada.strings.superbounded%s
   --  ada.strings.superbounded%b
   --  ada.strings.bounded%s
   --  ada.strings.bounded%b
   --  ada.strings.unbounded%s
   --  ada.strings.unbounded%b
   --  system.direct_io%s
   --  system.direct_io%b
   --  system.file_attributes%s
   --  system.pool_global%s
   --  system.pool_global%b
   --  system.random_seed%s
   --  system.random_seed%b
   --  system.random_numbers%s
   --  system.random_numbers%b
   --  ada.numerics.float_random%s
   --  ada.numerics.float_random%b
   --  system.regexp%s
   --  system.regexp%b
   --  ada.directories%s
   --  ada.directories.hierarchical_file_names%s
   --  ada.directories.validity%s
   --  ada.directories.validity%b
   --  ada.directories%b
   --  ada.directories.hierarchical_file_names%b
   --  system.soft_links.tasking%s
   --  system.soft_links.tasking%b
   --  system.strings.stream_ops%s
   --  system.strings.stream_ops%b
   --  system.tasking.initialization%s
   --  system.tasking.task_attributes%s
   --  system.tasking.task_attributes%b
   --  system.tasking.initialization%b
   --  system.tasking.protected_objects%s
   --  system.tasking.protected_objects%b
   --  system.tasking.protected_objects.entries%s
   --  system.tasking.protected_objects.entries%b
   --  system.tasking.queuing%s
   --  system.tasking.queuing%b
   --  system.tasking.utilities%s
   --  system.tasking.utilities%b
   --  system.tasking.entry_calls%s
   --  system.tasking.rendezvous%s
   --  system.tasking.protected_objects.operations%s
   --  system.tasking.protected_objects.operations%b
   --  system.tasking.entry_calls%b
   --  system.tasking.rendezvous%b
   --  system.tasking.stages%s
   --  system.tasking.stages%b
   --  ft%s
   --  ft.errors%s
   --  ft.errors%b
   --  ft.faces%s
   --  ft.api%s
   --  ft%b
   --  ft.faces%b
   --  ft.api.glyphs%s
   --  ft.glyphs%s
   --  ft.glyphs%b
   --  gl%s
   --  gl.load_function_pointers%s
   --  gl.matrices%s
   --  gl.matrices%b
   --  gl.vectors%s
   --  gl.vectors%b
   --  gl.algebra%s
   --  gl.algebra%b
   --  gl.types%s
   --  gl.attributes%s
   --  gl.low_level%s
   --  gl.culling%s
   --  gl.errors%s
   --  gl.fixed%s
   --  gl.low_level.enums%s
   --  gl.objects%s
   --  gl.objects%b
   --  gl.objects.lists%s
   --  gl.objects.lists%b
   --  gl.objects.shaders%s
   --  gl.objects.shaders.lists%s
   --  gl.objects.shaders.lists%b
   --  gl.pixels%s
   --  gl.objects.buffers%s
   --  gl.objects.renderbuffers%s
   --  gl.rasterization%s
   --  gl.toggles%s
   --  gl.enums%s
   --  gl.enums.getter%s
   --  gl.enums.indexes%s
   --  gl.enums.indexes%b
   --  gl.enums.textures%s
   --  gl.types.colors%s
   --  gl.buffers%s
   --  gl.blending%s
   --  gl.fixed.lighting%s
   --  gl.fixed.textures%s
   --  gl.framebuffer%s
   --  gl.helpers%s
   --  gl.helpers%b
   --  gl.objects.textures%s
   --  gl.objects.framebuffers%s
   --  gl.uniforms%s
   --  gl.objects.programs%s
   --  gl.api%s
   --  gl.api.doubles%s
   --  gl.api.ints%s
   --  gl.api.mac_os_x%s
   --  gl.api.mac_os_x%b
   --  gl.api.shorts%s
   --  gl.api.singles%s
   --  gl.api.subprogram_reference%s
   --  gl.api.subprogram_reference%b
   --  gl.api.uints%s
   --  gl%b
   --  gl.attributes%b
   --  gl.blending%b
   --  gl.buffers%b
   --  gl.culling%b
   --  gl.enums.getter%b
   --  gl.errors%b
   --  gl.fixed%b
   --  gl.fixed.lighting%b
   --  gl.fixed.textures%b
   --  gl.framebuffer%b
   --  gl.load_function_pointers%b
   --  gl.objects.buffers%b
   --  gl.objects.framebuffers%b
   --  gl.objects.programs%b
   --  gl.objects.renderbuffers%b
   --  gl.objects.shaders%b
   --  gl.objects.textures%b
   --  gl.pixels%b
   --  gl.rasterization%b
   --  gl.toggles%b
   --  gl.uniforms%b
   --  gl.context%s
   --  gl.context%b
   --  gl.objects.textures.with_1d_loader%s
   --  gl.objects.textures.with_1d_loader%b
   --  gl.objects.textures.with_2d_loader%s
   --  gl.objects.textures.with_2d_loader%b
   --  gl.objects.textures.with_3d_loader%s
   --  gl.objects.textures.with_3d_loader%b
   --  gl.objects.textures.targets%s
   --  gl.objects.textures.targets%b
   --  fmod_common%s
   --  fmod%s
   --  fmod.api%s
   --  fmod%b
   --  audio_manager%s
   --  audio_manager%b
   --  gid%s
   --  gid.buffering%s
   --  gid.buffering%b
   --  gid.color_tables%s
   --  gid.color_tables%b
   --  gid.decoding_bmp%s
   --  gid.decoding_bmp%b
   --  gid.decoding_gif%s
   --  gid.decoding_gif%b
   --  gid.decoding_jpg%s
   --  gid.decoding_jpg%b
   --  gid.decoding_png%s
   --  gid.decoding_png.huffman%s
   --  gid.decoding_png.huffman%b
   --  gid.decoding_png%b
   --  gid.decoding_pnm%s
   --  gid.decoding_pnm%b
   --  gid.decoding_tga%s
   --  gid.decoding_tga%b
   --  gid.headers%s
   --  gid.headers%b
   --  gid%b
   --  gl.files%s
   --  gl.files%b
   --  gl.images%s
   --  gl.images%b
   --  gl.objects.vertex_arrays%s
   --  gl.objects.vertex_arrays%b
   --  gl.window%s
   --  gl.window%b
   --  gl.text%s
   --  gl.text.utf8%s
   --  gl.text.utf8%b
   --  gl.text%b
   --  glfw%s
   --  glfw.enums%s
   --  glfw.errors%s
   --  glfw.input%s
   --  glfw.input.joysticks%s
   --  glfw.input.keys%s
   --  glfw.input.mouse%s
   --  glfw.monitors%s
   --  glfw.windows%s
   --  glfw.windows.context%s
   --  glfw.api%s
   --  glfw%b
   --  glfw.errors%b
   --  glfw.input%b
   --  glfw.input.joysticks%b
   --  glfw.monitors%b
   --  glfw.windows%b
   --  glfw.windows.context%b
   --  glfw.windows.hints%s
   --  glfw.windows.hints%b
   --  input_callback%s
   --  input_callback%b
   --  program_loader%s
   --  program_loader%b
   --  quaternions%s
   --  quaternions%b
   --  maths%s
   --  maths%b
   --  text_management%s
   --  text_management%b
   --  text_manager%s
   --  text_manager%b
   --  textures_manager%s
   --  textures_manager%b
   --  utilities%s
   --  utilities%b
   --  initialize_with_callbacks%s
   --  initialize_with_callbacks%b
   --  sprite_manager%s
   --  sprite_manager%b
   --  input_manager%s
   --  input_manager%b
   --  player_manager%s
   --  player_manager%b
   --  levels_manager%s
   --  levels_manager%b
   --  main_loop%s
   --  main_loop%b
   --  robo_racer_7%b
   --  END ELABORATION ORDER

end ada_main;
