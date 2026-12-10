/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_13794c
 * address:    0x13794c
 * size:       503 bytes, 151 instructions, 44 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_13794c @ 0013794c
// undefined sub_13794c()


undefined8 sub_13794c(long param_1,long param_2,long param_3)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  int iVar4;
  uint uVar5;
  long lVar6;
  char cVar7;
  ushort uVar8;
  char *pcVar9;
  char *pcVar10;
  undefined8 uVar11;
  undefined1 local_120 [112];
  undefined1 local_b0 [8];
  uint local_a8;
  
  if ((param_1 == 0) ||
     (lVar6 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(), lVar6 == 0)) {
    uVar11 = 0xffffffea;
  }
  else {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_120,0,0x70);
    uVar11 = 0xffffffff;
    iVar4 = sub_134093(local_120,param_1,0);
    if (iVar4 != 0) {
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_b0,0,0x78);
      for (lVar6 = 0; lVar6 != param_3; lVar6 = lVar6 + 1) {
        pcVar2 = *(char **)(param_2 + lVar6 * 8);
        if (pcVar2 == (char *)0x0) {
          uVar11 = 0xfffffffe;
          goto LAB_00137b1e;
        }
        iVar4 = sub_11c054(pcVar2,local_b0);
        if (iVar4 != 0) {
LAB_00137a04:
          uVar11 = 0xffffffed;
          goto LAB_00137b1e;
        }
        uVar8 = (ushort)local_a8 & 0xf000;
        uVar5 = local_a8 & 0xffff0fff;
        if (uVar8 == 0x4000) {
          uVar5 = uVar5 | 0x4000;
        }
        else if (uVar8 == 0x8000) {
          uVar5 = uVar5 | 0x8000;
        }
        else if (uVar8 == 0xa000) {
          uVar5 = uVar5 | 0xa000;
        }
        else if (uVar8 == 0x6000) {
          uVar5 = uVar5 | 0x6000;
        }
        else if (uVar8 == 0x2000) {
          uVar5 = uVar5 | 0x2000;
        }
        else if (uVar8 == 0x1000) {
          uVar5 = uVar5 | 0x1000;
        }
        else if (uVar8 == 0xc000) {
          uVar5 = uVar5 | 0xc000;
        }
        uVar5 = uVar5 << 0x10 | ((ushort)((ushort)local_a8 >> 7) ^ 1) & 1;
        if (uVar8 == 0x4000) {
          uVar5 = uVar5 | 0x10;
        }
        cVar7 = '\x01';
        pcVar3 = pcVar2;
        pcVar10 = pcVar2;
        while (pcVar9 = pcVar3, cVar1 = *pcVar10, cVar1 != '\0') {
          pcVar10 = pcVar10 + 1;
          pcVar3 = pcVar10;
          if ((cVar1 != '\\') && (cVar1 != '/')) {
            cVar7 = '\0';
            pcVar3 = pcVar9;
          }
        }
        if ((*pcVar9 == '\0') && (*pcVar2 == '/' || *pcVar2 == '\\')) {
          pcVar9 = pcVar9 + ((ulong)(cVar7 == '\0') - 1);
        }
        iVar4 = sub_13303f(local_120,pcVar9,pcVar2,&DAT_00188e82,0,6,uVar5,cVar7);
        if (iVar4 == 0) goto LAB_00137a04;
      }
      uVar11 = 0;
LAB_00137b1e:
      sub_133c98(local_120);
      sub_133f6c(local_120);
    }
  }
  return uVar11;
}

