/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100b63
 * address:    0x100b63
 * size:       241 bytes, 68 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100b63 @ 00100b63
// undefined sub_100b63()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 sub_100b63(int *param_1)

{
  int iVar1;
  long lVar2;
  undefined4 uVar3;
  int iVar4;
  long lVar5;
  int iVar6;
  undefined1 local_40 [16];
  
  (*_DAT_0019c808)(local_40);
  if ((*param_1 != 1) && (iVar4 = sub_100b26(param_1), iVar4 == 0)) {
    uVar3 = (*_DAT_0019c818)(param_1);
    return uVar3;
  }
  lVar2 = _DAT_0019c770;
  iVar4 = *param_1;
  uVar3 = 0xc;
  iVar1 = param_1[2];
  iVar6 = (uint)*(ushort *)(_DAT_0019c770 + 0xc) + (uint)*(ushort *)(_DAT_0019c770 + 0xe);
  lVar5 = sub_113e99(iVar6);
  if (lVar5 != 0) {
    (*_DAT_0019c970)(lVar5,*(undefined8 *)(param_1 + 0xe),iVar6);
    (*_DAT_0019c970)(*(undefined8 *)(param_1 + 0xe),lVar2,iVar6);
    *param_1 = 2;
    param_1[2] = iVar6;
    uVar3 = (*_DAT_0019c818)(param_1);
    (*_DAT_0019c970)(*(undefined8 *)(param_1 + 0xe),lVar5,iVar6);
    *param_1 = iVar4;
    param_1[2] = iVar1;
    sub_113eb1(lVar5);
  }
  return uVar3;
}

