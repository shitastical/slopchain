/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1370ae
 * address:    0x1370ae
 * size:       400 bytes, 113 instructions, 30 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1370ae @ 001370ae
// undefined sub_1370ae()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 sub_1370ae(long param_1,undefined8 param_2)

{
  undefined1 *puVar1;
  undefined8 uVar2;
  int iVar3;
  uint uVar4;
  long lVar5;
  long lVar6;
  ushort uVar7;
  uint uVar8;
  undefined1 *puVar9;
  undefined4 uVar10;
  undefined1 auStack_10020 [65536];
  
  puVar1 = &stack0xffffffffffffffe0;
  do {
    puVar9 = puVar1;
    *(undefined4 *)(puVar9 + -0x1000) = *(undefined4 *)(puVar9 + -0x1000);
    puVar1 = puVar9 + -0x1000;
  } while (puVar9 + -0x1000 != auStack_10020);
  uVar10 = 0xffffffff;
  if (param_1 != 0) {
    puVar1 = puVar9 + -0x1008;
    *(undefined8 *)(puVar9 + -0x1090) = 0x137107;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar1,0,0x10000);
    *(undefined8 *)(puVar9 + -0x1090) = 0x137117;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar9 + -0x1080,0,0x78);
    *(undefined8 *)(puVar9 + -0x1090) = 0x137122;
    iVar3 = sub_11c054(param_2,puVar9 + -0x1080);
    if (iVar3 == 0) {
      uVar8 = *(uint *)(puVar9 + -0x1078);
      uVar7 = (ushort)uVar8 & 0xf000;
      uVar4 = uVar8 & 0xffff0fff;
      if (uVar7 == 0x4000) {
        uVar4 = uVar4 | 0x4000;
      }
      else if (uVar7 == 0x8000) {
        uVar4 = uVar4 | 0x8000;
      }
      else if (uVar7 == 0xa000) {
        uVar4 = uVar4 | 0xa000;
      }
      else if (uVar7 == 0x6000) {
        uVar4 = uVar4 | 0x6000;
      }
      else if (uVar7 == 0x2000) {
        uVar4 = uVar4 | 0x2000;
      }
      else if (uVar7 == 0x1000) {
        uVar4 = uVar4 | 0x1000;
      }
      else if (uVar7 == 0xc000) {
        uVar4 = uVar4 | 0xc000;
      }
      uVar8 = (uVar8 >> 7 & 0x1ff ^ 1) & 1 | uVar4 << 0x10;
      if (uVar7 == 0x4000) {
        uVar8 = uVar8 | 0x10;
      }
      uVar2 = *(undefined8 *)(puVar9 + -0x1058);
      *(uint *)(param_1 + 0x4e068) = uVar8;
      *(undefined8 *)(param_1 + 0x4e070) = uVar2;
      *(undefined8 *)(puVar9 + -0x1090) = 0x1371d9;
      lVar5 = (*ram0x0018a580)(param_2,&DAT_00188e87);
      if (lVar5 == 0) {
        uVar10 = 0xfffffff0;
      }
      else {
        do {
          *(undefined8 *)(puVar9 + -0x1090) = 0x1371f7;
          lVar6 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._48_8_)
                            (puVar1,1,0x10000,lVar5);
          uVar10 = 0;
          if (lVar6 == 0) goto LAB_00137214;
          *(undefined8 *)(puVar9 + -0x1090) = 0x13720a;
          iVar3 = sub_13700c(param_1,puVar1,lVar6);
        } while (-1 < iVar3);
        uVar10 = 0xfffffff8;
LAB_00137214:
        *(undefined8 *)(puVar9 + -0x1090) = 0x13721d;
        (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar5);
      }
    }
    else {
      uVar10 = 0xfffffffd;
    }
  }
  return uVar10;
}

