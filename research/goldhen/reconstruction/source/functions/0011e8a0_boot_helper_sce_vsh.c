/*
 * GoldHEN 2.4b18.14 reconstruction -- boot_helper_sce_vsh
 * address:    0x11e8a0
 * size:       110 bytes, 33 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('BootAndAdd' is referenced only from this function)
 * evidence:   BootHelper | Sce.Vsh.ShellUI.AppSystem | BootAndAdd
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// boot_helper_sce_vsh @ 0011e8a0
// undefined boot_helper_sce_vsh()


void boot_helper_sce_vsh(undefined8 param_1,undefined4 param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  code *UNRECOVERED_JUMPTABLE;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_BootHelper_00187027);
  uVar2 = overlay_sub_11e5a2(param_1);
  UNRECOVERED_JUMPTABLE = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar1,s_BootAndAdd_00187032,3);
  if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x0011e906. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE)(uVar2,param_2,0);
    return;
  }
  return;
}

