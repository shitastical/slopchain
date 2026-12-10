/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101c36
 * address:    0x101c36
 * size:       264 bytes, 72 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101c36 @ 00101c36
// undefined sub_101c36()


undefined8 sub_101c36(undefined8 param_1,long param_2)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  undefined1 local_32;
  char local_31;
  undefined8 local_30;
  
  lVar1 = *(long *)(param_2 + 4);
  iVar2 = sub_103d36(param_1,lVar1 + 0xc,0x38,param_2 + 0x14,0);
  if (iVar2 == 0) {
    local_32 = 1;
    uVar3 = sub_103d36(param_1,lVar1 + 0x4c,1,&local_32,0);
    if ((int)uVar3 == 0) {
      if (*(char *)(param_2 + 0x4c) != '\0') {
        *(undefined8 *)(param_2 + 0xc) = 0;
        return uVar3;
      }
      local_31 = '\0';
      do {
        iVar2 = sub_103d2a(param_1,lVar1 + 0x4d,1,&local_31,0);
        if (iVar2 != 0) {
          return 1;
        }
      } while (local_31 == '\0');
      local_31 = '\0';
      iVar2 = sub_103d36(param_1,lVar1 + 0x4d,1,&local_31,0);
      if (iVar2 == 0) {
        local_30 = 0;
        uVar3 = sub_103d2a(param_1,lVar1 + 0x44,8,&local_30,0);
        if ((int)uVar3 == 0) {
          *(undefined8 *)(param_2 + 0xc) = local_30;
          return uVar3;
        }
      }
    }
  }
  return 1;
}

