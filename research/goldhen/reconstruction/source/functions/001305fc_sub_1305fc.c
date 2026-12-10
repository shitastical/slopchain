/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1305fc
 * address:    0x1305fc
 * size:       207 bytes, 64 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1305fc @ 001305fc
// undefined sub_1305fc()


int sub_1305fc(undefined8 param_1,ulong *param_2,undefined8 param_3,ulong *param_4)

{
  int iVar1;
  undefined8 local_a8;
  uint local_a0;
  undefined8 local_90;
  undefined4 local_88;
  ulong local_80;
  
  iVar1 = -10000;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_a8,0,0x70);
  if ((*param_4 | *param_2) < 0x100000000) {
    local_a0 = (uint)*param_4;
    local_88 = (undefined4)*param_2;
    local_a8 = param_3;
    local_90 = param_1;
    iVar1 = sub_12d892(&local_a8);
    if (iVar1 == 0) {
      iVar1 = sub_1302e3(&local_a8,4);
      *param_4 = *param_4 - (ulong)local_a0;
      if (iVar1 == 1) {
        *param_2 = local_80;
        iVar1 = sub_12d740(&local_a8);
      }
      else {
        sub_12d740(&local_a8);
        if ((iVar1 == -5) && (local_a0 == 0)) {
          iVar1 = -3;
        }
      }
    }
  }
  return iVar1;
}

