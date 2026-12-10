/*
 * GoldHEN 2.4b18.14 reconstruction -- software_info_sce_vsh
 * address:    0x126b72
 * size:       94 bytes, 25 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('SystemSoftwareVersionInfo' is referenced only from this function)
 * evidence:   SystemSoftwareVersionInfo | Sce.Vsh.ShellUI.AppSystem | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// software_info_sce_vsh @ 00126b72
// undefined software_info_sce_vsh()


void software_info_sce_vsh(undefined8 param_1)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
                       s_SystemSoftwareVersionInfo_00188b07);
  uVar2 = overlay_sub_11e5a2(param_1);
  uVar3 = overlay_sub_11e84e(uVar1,s_Instance_0018703d);
  shellui_sub_1381ec(uVar1,uVar3,s_DisplayVersion_00188b21,uVar2,in_RAX);
  return;
}

