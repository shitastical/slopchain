/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_136a77
 * address:    0x136a77
 * size:       573 bytes, 126 instructions, 22 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_136a77 @ 00136a77
// undefined sub_136a77()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_136a77(undefined8 *param_1)

{
  char cVar1;
  ushort uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  long lVar6;
  undefined8 *puVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  undefined1 *puVar10;
  undefined8 uVar11;
  undefined2 local_50;
  undefined2 local_4e;
  undefined4 local_4c;
  undefined4 local_48;
  undefined8 local_44;
  undefined8 local_3c;
  undefined1 local_34 [28];
  
  local_50 = 0;
  local_4e = 0;
  if (param_1 == (undefined8 *)0x0) {
    return 0xffffffff;
  }
  uVar11 = 0;
  if (*(int *)((long)param_1 + 0x14) != 1) {
    if ((*(byte *)(param_1 + 0xe) & 0xf) != 0) {
      uVar4 = sub_12e454(param_1 + 0x1e,&DAT_00188e82,0,4);
      uVar11 = 0xfffffff4;
      if (1 < uVar4) goto LAB_00136c78;
      *(undefined2 *)(param_1 + 0x1a) = 8;
      param_1[0x12] = param_1[0x1d];
      param_1[0x14] = param_1[0x1c];
    }
    uVar11 = 0xfffffff2;
    uVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_1[0x10]);
    sub_12ce37(param_1[0x9c0e],&local_50,&local_4e);
    local_48 = *(undefined4 *)(param_1 + 0x13);
    local_4c = 0x8074b50;
    local_44 = param_1[0x12];
    local_3c = param_1[0x11];
    lVar6 = (*(code *)param_1[10])(param_1[0xc],param_1[0x14],&local_4c,0x18);
    if (lVar6 == 0x18) {
      param_1[0x14] = param_1[0x14] + 0x18;
      puVar7 = (undefined8 *)0x0;
      if (0xfffffffe < (ulong)param_1[0x19]) {
        puVar7 = param_1 + 0x19;
      }
      puVar8 = (undefined8 *)0x0;
      if (0xfffffffe < (ulong)param_1[0x12]) {
        puVar8 = param_1 + 0x12;
      }
      puVar9 = (undefined8 *)0x0;
      if (0xfffffffe < (ulong)param_1[0x11]) {
        puVar9 = param_1 + 0x11;
      }
      puVar10 = local_34;
      uVar3 = sub_12bdb6(puVar10,puVar9,puVar8,puVar7);
      if ((uVar2 != 0) &&
         (((cVar1 = *(char *)(param_1[0x10] + -1 + (ulong)uVar2), cVar1 == '/' || (cVar1 == '\\'))
          && (param_1[0x11] == 0)))) {
        *(uint *)(param_1 + 0x9c0d) = *(uint *)(param_1 + 0x9c0d) | 0x10;
      }
      uVar11 = 0xfffffff1;
      iVar5 = sub_12c172(param_1,param_1[0x10],uVar2,puVar10,uVar3,&DAT_00188e82,0,param_1[0x11],
                           param_1[0x12],*(undefined4 *)(param_1 + 0x13),
                           *(undefined2 *)(param_1 + 0x1a),0x808,local_50,local_4e,param_1[0x19],
                           *(undefined4 *)(param_1 + 0x9c0d),0,0);
      if (iVar5 != 0) {
        uVar11 = 0;
        *(int *)(param_1 + 2) = *(int *)(param_1 + 2) + 1;
        *param_1 = param_1[0x14];
      }
    }
  }
LAB_00136c78:
  param_1[0x9c0e] = 0;
  param_1[0xf] = 0xffffffffffffffff;
  if (param_1[0x10] != 0) {
    (*ram0x0018a690)();
    param_1[0x10] = 0;
  }
  return uVar11;
}

