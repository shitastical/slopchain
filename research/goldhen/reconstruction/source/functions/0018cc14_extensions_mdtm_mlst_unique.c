/*
 * GoldHEN 2.4b18.14 reconstruction -- extensions_mdtm_mlst_unique
 * address:    0x18cc14
 * size:       485 bytes, 130 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('211-Extensions:\r\n' is referenced only from this function)
 * evidence:   211-Extensions:
 |  MDTM
 |  MLST type%s;size%s;unique%s;modify%s;unix.owner%s;unix.group%s;unix.mode%s;

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// extensions_mdtm_mlst_unique @ 0018cc14
// undefined extensions_mdtm_mlst_unique()


void extensions_mdtm_mlst_unique(long param_1)

{
  undefined8 uVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  char *pcVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  undefined1 auStack_528 [1280];
  
  uVar1 = (*(code *)0xf98944217b8b4400)(s_211_Extensions__00192ed0);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_211_Extensions__00192ed0,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_MDTM_00192ee2);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_MDTM_00192ee2,uVar1,0x20000);
  pcVar2 = &DAT_00192ece;
  pcVar8 = s_257___s__created__001931fa + 0x13;
  if (*(int *)(param_1 + 0xd64) != 0) {
    pcVar8 = &DAT_00192ece;
  }
  pcVar5 = s_257___s__created__001931fa + 0x13;
  pcVar4 = s_257___s__created__001931fa + 0x13;
  if (*(int *)(param_1 + 0xd60) != 0) {
    pcVar5 = &DAT_00192ece;
  }
  if (*(int *)(param_1 + 0xd68) != 0) {
    pcVar4 = &DAT_00192ece;
  }
  pcVar3 = s_257___s__created__001931fa + 0x13;
  pcVar7 = s_257___s__created__001931fa + 0x13;
  if (*(int *)(param_1 + 0xd50) != 0) {
    pcVar3 = &DAT_00192ece;
  }
  if (*(int *)(param_1 + 0xd5c) != 0) {
    pcVar7 = &DAT_00192ece;
  }
  pcVar6 = s_257___s__created__001931fa + 0x13;
  if (*(int *)(param_1 + 0xd54) != 0) {
    pcVar6 = &DAT_00192ece;
  }
  if (*(int *)(param_1 + 0xd58) == 0) {
    pcVar2 = s_257___s__created__001931fa + 0x13;
  }
  (*(code *)0x75d3854de3d349cb)
            (auStack_528,0x4ff,s_MLST_type_s_size_s_unique_s_modi_001932a4,pcVar2,pcVar6,pcVar7,
             pcVar3,pcVar4,pcVar5,pcVar8);
  uVar1 = (*(code *)0xf98944217b8b4400)(auStack_528);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),auStack_528,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_REST_STREAM_00192eea);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_REST_STREAM_00192eea,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_SITE_CHMOD_00192ef9);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_SITE_CHMOD_00192ef9,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_SITE_UMASK_00192f07);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_SITE_UMASK_00192f07,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_SIZE_00192f15);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_SIZE_00192f15,uVar1,0x20000);
  uVar1 = (*(code *)0xf98944217b8b4400)(s_211_END_00192f1d);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),s_211_END_00192f1d,uVar1,0x20000);
  return;
}

