/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135ce5
 * address:    0x135ce5
 * size:       1051 bytes, 236 instructions, 36 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135ce5 @ 00135ce5
// undefined sub_135ce5()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_135ce5(ulong *param_1,long param_2,int param_3)

{
  ulong *puVar1;
  int iVar2;
  uint uVar3;
  undefined4 uVar4;
  ulong uVar5;
  ulong uVar6;
  ulong uVar7;
  long lVar8;
  char cVar9;
  ulong *puVar10;
  undefined8 uVar11;
  uint uVar12;
  undefined2 local_4bc;
  undefined2 local_4ba;
  ulong local_4b8;
  undefined1 local_4ac [28];
  undefined1 local_490 [8];
  ulong local_488;
  undefined2 local_47a;
  undefined4 local_478;
  ulong local_470;
  ulong local_468;
  undefined4 local_45c;
  ulong local_458;
  ulong local_40;
  
  local_4bc = 0;
  local_4ba = 0;
  if (param_1 == (ulong *)0x0) {
    return 0xffffffff;
  }
  local_4b8 = *param_1;
  if ((param_2 != 0) &&
     (uVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2), uVar5 != 0)) {
    if (param_1[0x10] != 0) {
      (*ram0x0018a690)();
      param_1[0x10] = 0;
    }
    if (*(int *)((long)param_1 + 0x14) == 1) {
      uVar5 = sub_12bf13(param_2,uVar5);
      param_1[0x10] = uVar5;
      if (uVar5 != 0) {
        iVar2 = sub_1315c9(param_1,uVar5,0,param_3 << 8);
        param_1[0xf] = (long)iVar2;
        if ((-1 < (long)iVar2) && (iVar2 = sub_134588(param_1,iVar2,local_490), iVar2 != 0)) {
          param_1[0x12] = local_470;
          param_1[0x11] = local_468;
          *(undefined4 *)(param_1 + 0x13) = local_478;
          param_1[0x14] = local_488;
          param_1[0x19] = local_458;
          *(undefined2 *)(param_1 + 0x1a) = local_47a;
          *(undefined4 *)(param_1 + 0x9c0d) = local_45c;
          param_1[0x9c0e] = local_40;
          return 0;
        }
        uVar11 = 0xfffffffd;
LAB_0013605a:
        if (param_1[0x10] != 0) {
          (*ram0x0018a690)();
          param_1[0x10] = 0;
          return uVar11;
        }
        return uVar11;
      }
    }
    else {
      uVar6 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(uVar5 + 1,1);
      uVar7 = 0;
      if (uVar6 != 0) {
        do {
          cVar9 = *(char *)(param_2 + uVar7);
          if (cVar9 == '\0') break;
          if (cVar9 == '\\') {
            cVar9 = '/';
          }
          *(char *)(uVar6 + uVar7) = cVar9;
          uVar7 = uVar7 + 1;
        } while (uVar5 != uVar7);
        param_1[0x10] = uVar6;
        param_1[0x12] = 0;
        param_1[0x11] = 0;
        *(undefined4 *)(param_1 + 0x13) = 0;
        puVar1 = param_1 + 0x15;
        param_1[0xf] = (ulong)(uint)param_1[2];
        uVar12 = (uint)param_1[0xe] & 0xf;
        param_1[0x14] = *param_1;
        param_1[0x19] = *param_1;
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar1,0,0x1e);
        *(undefined4 *)(param_1 + 0x9c0d) = 0;
        *(ushort *)(param_1 + 0x1a) = (ushort)(uVar12 != 0) << 3;
        uVar3 = sub_12be06(param_1);
        uVar6 = (ulong)uVar3;
        if ((param_1[0xd] == 0) || (*(int *)((long)param_1 + 0x14) != 2)) {
          uVar11 = 0xfffffffc;
        }
        else {
          uVar11 = 0xfffffffb;
          if ((*(byte *)((long)param_1 + 0x71) & 4) == 0) {
            iVar2 = sub_12be1d(param_1,param_1[0x14],uVar6);
            if (iVar2 != 0) {
              local_4b8 = local_4b8 + uVar6;
              uVar7 = (*ram0x0018a508)(0);
              param_1[0x9c0e] = uVar7;
              sub_12ce37(uVar7,&local_4bc,&local_4ba);
              puVar10 = &local_4b8;
              if (local_4b8 < 0xffffffff) {
                puVar10 = (ulong *)0x0;
              }
              uVar3 = sub_12bdb6(local_4ac,0,0,puVar10);
              uVar7 = (ulong)uVar3;
              iVar2 = sub_12c0a8(puVar1,uVar5 & 0xffff,uVar7 & 0xffff,0,0,0,(short)param_1[0x1a],
                                   0x808,local_4bc,local_4ba);
              if (iVar2 != 0) {
                param_1[0x19] = param_1[0x14] + uVar6;
                lVar8 = (*(code *)param_1[10])(param_1[0xc],param_1[0x14] + uVar6,puVar1,0x1e);
                if (lVar8 == 0x1e) {
                  uVar6 = uVar6 + 0x1e + param_1[0x14];
                  param_1[0x14] = uVar6;
                  uVar6 = (*(code *)param_1[10])(param_1[0xc],uVar6,param_1[0x10],uVar5);
                  if (uVar6 == uVar5) {
                    uVar6 = param_1[0x14];
                    param_1[0x14] = uVar6 + uVar5;
                    uVar5 = (*(code *)param_1[10])(param_1[0xc],uVar6 + uVar5,local_4ac,uVar7);
                    if (uVar7 == uVar5) {
                      uVar5 = param_1[0x14];
                      param_1[0x14] = uVar7 + uVar5;
                      if (uVar12 != 0) {
                        param_1[0x1c] = uVar7 + uVar5;
                        param_1[0x1b] = (ulong)param_1;
                        param_1[0x1d] = 0;
                        uVar11 = 0xfffffff7;
                        uVar4 = sub_12e7eb(uVar12,0xfffffff1,0);
                        iVar2 = sub_12e478(param_1 + 0x1e,&LAB_0012bd75,param_1 + 0x1b,uVar4);
                        if (iVar2 != 0) goto LAB_0013605a;
                      }
                      return 0;
                    }
                  }
                  uVar11 = 0xfffffff8;
                  goto LAB_0013605a;
                }
              }
            }
            uVar11 = 0xfffffff9;
          }
        }
        goto LAB_0013605a;
      }
      param_1[0x10] = 0;
    }
  }
  return 0xfffffffe;
}

