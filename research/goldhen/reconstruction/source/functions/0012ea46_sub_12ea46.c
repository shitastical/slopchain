/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12ea46
 * address:    0x12ea46
 * size:       675 bytes, 169 instructions, 20 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12ea46 @ 0012ea46
// undefined sub_12ea46()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_12ea46(long param_1,int param_2,int param_3,int param_4,long *param_5,uint param_6,
                 int param_7)

{
  long lVar1;
  long lVar2;
  long lVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  int iVar7;
  ulong uVar8;
  int iVar9;
  byte bVar10;
  int local_8c;
  long local_88;
  long local_80;
  long local_78;
  undefined4 local_70;
  undefined1 local_61 [12];
  undefined1 local_55 [6];
  undefined2 local_4f;
  undefined2 local_4b;
  undefined1 local_48;
  undefined1 local_44 [4];
  undefined4 local_40;
  
  bVar10 = 0;
  uVar8 = (ulong)param_6;
  lVar1 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x4df78);
  *param_5 = 0;
  iVar9 = param_2 * param_4;
  if (lVar1 != 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_88,0,0x20);
    iVar5 = (iVar9 + 1) * param_3;
    local_70 = 1;
    if (iVar5 < 0x40) {
      iVar5 = 0x40;
    }
    local_80 = (long)(iVar5 + 0x39);
    local_78 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)();
    if (local_78 != 0) {
      local_8c = 0x29;
      do {
        sub_12b847(&local_8c,1,&local_88);
        local_8c = local_8c + -1;
      } while (local_8c != 0);
      if (10 < param_6) {
        uVar8 = 10;
      }
      sub_12e478(lVar1,sub_12b847,&local_88,(&DAT_00184008)[uVar8] | 0x1000);
      for (iVar5 = 1; iVar7 = iVar5 + -1, iVar7 < param_3; iVar5 = iVar5 + 1) {
        sub_12e454(lVar1,&local_8c,1,0);
        if (param_7 != 0) {
          iVar7 = param_3 - iVar5;
        }
        sub_12e454(lVar1,iVar7 * iVar9 + param_1,(long)iVar9,0);
      }
      iVar9 = sub_12e454(lVar1,0,0,4);
      if (iVar9 == 1) {
        puVar4 = &DAT_00183ad9;
        puVar6 = local_61;
        for (lVar2 = 0x29; lVar2 != 0; lVar2 = lVar2 + -1) {
          *puVar6 = *puVar4;
          puVar4 = puVar4 + (ulong)bVar10 * -2 + 1;
          puVar6 = puVar6 + (ulong)bVar10 * -2 + 1;
        }
        local_4f = swap_bytes((short)param_2);
        *param_5 = local_88 + -0x29;
        local_48 = (&DAT_00183fe6)[param_4];
        local_4b = swap_bytes((short)param_3);
        local_40 = swap_bytes((int)(local_88 + -0x29));
        uVar8 = sub_12d66b(0,local_55,0x11);
        lVar2 = 0;
        do {
          local_44[lVar2] = (char)(uVar8 >> 0x18);
          lVar2 = lVar2 + 1;
          uVar8 = (ulong)(uint)((int)uVar8 << 8);
        } while (lVar2 != 4);
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(local_78,local_61,0x29);
        iVar9 = sub_12b847(&DAT_00183ac8,0x10,&local_88);
        if (iVar9 != 0) {
          uVar8 = sub_12d66b(0,local_78 + 0x25,*param_5 + 4);
          lVar2 = 0;
          do {
            lVar3 = local_78 + lVar2;
            lVar2 = lVar2 + 1;
            *(char *)(lVar3 + local_88 + -0x10) = (char)(uVar8 >> 0x18);
            uVar8 = (ulong)(uint)((int)uVar8 << 8);
          } while (lVar2 != 4);
          *param_5 = *param_5 + 0x39;
          (*ram0x0018a690)(lVar1);
          return local_78;
        }
        *param_5 = 0;
      }
      (*ram0x0018a690)(lVar1);
      lVar1 = local_78;
    }
    (*ram0x0018a690)(lVar1);
  }
  return 0;
}

