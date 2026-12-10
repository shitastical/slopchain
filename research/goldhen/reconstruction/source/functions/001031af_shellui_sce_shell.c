/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_shell
 * address:    0x1031af
 * size:       42 bytes, 10 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   SceShellUI
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_shell @ 001031af
// undefined shellui_sce_shell()


void shellui_sce_shell(void)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  
  uVar1 = shellui_sub_103965(s_SceShellUI_0019ad94);
  lib_sce_service_sprx(uVar1,&DAT_00113ee8,0x9a0000000,in_RAX);
  return;
}

