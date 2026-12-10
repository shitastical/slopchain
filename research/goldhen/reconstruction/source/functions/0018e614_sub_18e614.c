/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18e614
 * address:    0x18e614
 * size:       157 bytes, 42 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18e614 @ 0018e614
// undefined sub_18e614()


int sub_18e614(undefined8 param_1,long param_2,char *param_3,undefined8 param_4,undefined8 param_5
                )

{
  int iVar1;
  char *pcVar2;
  
  if (param_3 == (char *)0x0) {
    iVar1 = (*(code *)0x75d3854de3d349cb)(param_1,0x400,&DAT_00193273,param_2 + 0x540);
  }
  else if (*param_3 == '/') {
    iVar1 = (*(code *)0x75d3854de3d349cb)(param_1,0x400,&DAT_00193273,param_3,param_5,param_3);
  }
  else {
    pcVar2 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_2 + 0x541) != '\0') {
      pcVar2 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)(param_1,0x400,s__s_s_s_001931f3,param_2 + 0x540,pcVar2);
  }
  if (iVar1 < 0) {
    return 0;
  }
  return -(uint)(0x400 < iVar1 + 1U);
}

