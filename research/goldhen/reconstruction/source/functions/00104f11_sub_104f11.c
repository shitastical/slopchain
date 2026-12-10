/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_104f11
 * address:    0x104f11
 * size:       178 bytes, 55 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_104f11 @ 00104f11
// undefined sub_104f11()


void sub_104f11(undefined8 param_1,long param_2,long *param_3,long *param_4,long param_5)

{
  long lVar1;
  int iVar2;
  long local_40 [2];
  ulong local_30;
  
  local_30 = 0;
  local_40[0] = param_5;
  iVar2 = sub_10021f(param_2,&local_30);
  if (iVar2 == 0) {
    local_30 = (local_30 & 0xffffffffffffc000) + 0x4000;
    iVar2 = sub_103d45(param_1,local_40,local_30,0);
    lVar1 = local_40[0];
    if (iVar2 == 0) {
      iVar2 = sub_104d4b(param_1,param_2,local_40[0]);
      if (iVar2 == 0) {
        iVar2 = sub_104e46(param_1,param_2,lVar1);
        if (iVar2 == 0) {
          if (param_3 != (long *)0x0) {
            *param_3 = lVar1;
          }
          if (param_4 != (long *)0x0) {
            *param_4 = lVar1 + *(long *)(param_2 + 0x18);
          }
        }
      }
    }
  }
  return;
}

