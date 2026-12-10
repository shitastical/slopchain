/*
 * GoldHEN 2.4b18.14 reconstruction -- title_content_category_ver
 * address:    0x103460
 * size:       420 bytes, 111 instructions, 23 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('TITLE_ID' is referenced only from this function)
 * evidence:   TITLE_ID | CONTENT_ID | TITLE
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// title_content_category_ver @ 00103460
// undefined title_content_category_ver()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 title_content_category_ver(int *param_1,ulong param_2,long param_3)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  ushort *puVar7;
  uint uVar8;
  
  uVar5 = 0xffffffff;
  if (param_2 < 0x14) {
    return 0xffffffff;
  }
  if (*param_1 == 0x46535000) {
    puVar7 = (ushort *)(param_1 + 5);
    uVar8 = 0;
    while( true ) {
      lVar4 = param_3 + 0xbe;
      if ((uint)param_1[4] <= uVar8) break;
      uVar1 = param_1[3];
      uVar2 = *(uint *)(puVar7 + 6);
      lVar6 = (ulong)(uint)param_1[2] + (ulong)*puVar7 + (long)param_1;
      iVar3 = (*_DAT_0019c898)(s_TITLE_ID_0019ae6f,lVar6,10);
      if (iVar3 == 0) {
        uVar5 = 10;
        lVar4 = param_3;
LAB_001035b8:
        (*_DAT_0019c890)(lVar4,(ulong)uVar1 + (ulong)uVar2 + (long)param_1,uVar5);
      }
      else {
        iVar3 = (*_DAT_0019c898)(s_CONTENT_ID_0019ae78,lVar6,0x30);
        if (iVar3 == 0) {
          lVar4 = param_3 + 10;
          uVar5 = 0x30;
          goto LAB_001035b8;
        }
        iVar3 = (*_DAT_0019c898)(s_TITLE_0019ae83,lVar6,0x80);
        if (iVar3 == 0) {
          lVar4 = param_3 + 0x3a;
          uVar5 = 0x80;
          goto LAB_001035b8;
        }
        iVar3 = (*_DAT_0019c898)(s_CATEGORY_0019ae89,lVar6,4);
        if (iVar3 == 0) {
          lVar4 = param_3 + 0xba;
          uVar5 = 4;
          goto LAB_001035b8;
        }
        iVar3 = (*_DAT_0019c898)(s_APP_VER_0019ae92,lVar6,8);
        uVar5 = 8;
        if (iVar3 == 0) goto LAB_001035b8;
        iVar3 = (*_DAT_0019c898)(s_VERSION_0019ae9a,lVar6,8);
        if (iVar3 == 0) {
          uVar5 = 8;
          lVar4 = param_3 + 0xc6;
          goto LAB_001035b8;
        }
      }
      uVar8 = uVar8 + 1;
      puVar7 = puVar7 + 8;
    }
    lVar4 = sub_1052dc(lVar4,param_3 + 0xc6);
    uVar5 = 0;
    if (lVar4 != 0) {
      (*_DAT_0019c890)(param_3 + 0xce,lVar4,6);
      uVar5 = 0;
    }
  }
  return uVar5;
}

