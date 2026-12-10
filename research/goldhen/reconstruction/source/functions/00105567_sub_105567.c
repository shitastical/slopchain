/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105567
 * address:    0x105567
 * size:       494 bytes, 138 instructions, 28 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105567 @ 00105567
// undefined sub_105567()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_105567(undefined8 param_1,long param_2,long *param_3,long *param_4)

{
  undefined1 *puVar1;
  undefined8 uVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  int iVar8;
  int iVar9;
  int local_480;
  undefined8 local_440;
  undefined1 local_438 [4];
  ushort local_434 [2];
  undefined1 local_430 [1024];
  
  local_440 = 0;
  if (param_2 != 0) {
    uVar2 = *(undefined8 *)(param_2 + 0x10);
    sub_113dbd(uVar2,0);
    iVar3 = sub_105922(param_1,0,0,uVar2);
    if (-1 < iVar3) {
      iVar4 = sub_105c68(iVar3,local_438,0x400,&local_440,uVar2);
      if (iVar4 < 0) {
LAB_001055eb:
        lVar5 = 0;
        iVar9 = 0;
      }
      else {
        iVar9 = 0;
        for (iVar8 = 0; iVar8 < iVar4;
            iVar8 = iVar8 + (uint)*(ushort *)((long)local_434 + (long)iVar8)) {
          lVar5 = (*_DAT_0019c950)(local_430 + iVar8);
          if (lVar5 == 9) {
            iVar9 = iVar9 + 1;
          }
        }
        if (iVar9 == 0) goto LAB_001055eb;
        lVar5 = sub_113e99(iVar9 << 4);
        if (lVar5 != 0) {
          local_480 = 0;
          for (iVar8 = 0; iVar8 < iVar4;
              iVar8 = iVar8 + (uint)*(ushort *)((long)local_434 + (long)iVar8)) {
            puVar1 = local_430 + iVar8;
            lVar6 = (*_DAT_0019c950)(puVar1);
            if ((local_480 < iVar9) && (lVar6 == 9)) {
              lVar7 = (long)local_480 * 0x10 + lVar5;
              (*_DAT_0019c970)(lVar7,puVar1,10);
              lVar6 = param_sfo_ver(param_1,puVar1,param_2);
              if (lVar6 == 0) {
                (*_DAT_0019c968)(lVar7 + 10,0,6);
              }
              else {
                (*_DAT_0019c970)();
              }
              local_480 = local_480 + 1;
            }
          }
        }
      }
      if (iVar3 != 0) {
        sub_10597e(iVar3,uVar2);
      }
      goto LAB_0010571e;
    }
  }
  lVar5 = 0;
  iVar9 = 0;
LAB_0010571e:
  if (param_3 != (long *)0x0) {
    *param_3 = lVar5;
  }
  if (param_4 != (long *)0x0) {
    *param_4 = (long)iVar9;
  }
  return 0;
}

