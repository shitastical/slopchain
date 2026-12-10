/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_party_daemon_png
 * address:    0x103604
 * size:       667 bytes, 179 instructions, 32 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('%s/%s.png' is referenced only from this function)
 * evidence:   ScePartyDaemon | %s/%s.png | [+] icon0_png_path: %s - offset: 0x%lx - size: 0x%lx - ret: %d

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_party_daemon_png @ 00103604
// undefined sce_party_daemon_png()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sce_party_daemon_png(undefined8 param_1,long param_2,long param_3,long param_4)

{
  undefined8 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  long lVar5;
  undefined4 uVar6;
  int *piVar7;
  undefined4 *puVar8;
  int iVar9;
  int iVar10;
  ulong uVar11;
  int iVar12;
  int iVar13;
  byte bVar14;
  undefined8 local_c0;
  int local_b4 [4];
  undefined4 local_a4;
  undefined4 local_9c;
  undefined4 local_98 [4];
  undefined4 local_88;
  undefined4 local_84;
  undefined1 local_78 [72];
  
  bVar14 = 0;
  if (param_4 == 0) {
    param_4 = shellui_sub_103965(s_ScePartyDaemon_0019aea2);
  }
  uVar1 = *(undefined8 *)(param_4 + 0x10);
  piVar7 = local_b4;
  for (lVar5 = 7; lVar5 != 0; lVar5 = lVar5 + -1) {
    *piVar7 = 0;
    piVar7 = piVar7 + (ulong)bVar14 * -2 + 1;
  }
  puVar8 = local_98;
  for (lVar5 = 8; lVar5 != 0; lVar5 = lVar5 + -1) {
    *puVar8 = 0;
    puVar8 = puVar8 + (ulong)bVar14 * -2 + 1;
  }
  local_c0 = 0;
  sub_113dbd(uVar1,0);
  iVar2 = sub_105922(param_1,0,0,uVar1);
  if (iVar2 < 0) {
    if (iVar2 == -1) {
      return -1;
    }
  }
  else {
    sub_10586a(iVar2,local_b4,0x1c,uVar1);
    if (local_b4[0] == 0x544e437f) {
      uVar3 = swap_bytes(local_a4);
      uVar6 = swap_bytes(local_9c);
      iVar13 = 0;
      iVar12 = 0;
      sub_105c09(iVar2,uVar6,0,uVar1);
      iVar9 = 0;
      iVar10 = 0;
      for (uVar11 = 0; uVar11 < uVar3; uVar11 = uVar11 + 1) {
        sub_10586a(iVar2,local_98,0x20,uVar1);
        iVar4 = swap_bytes(local_98[0]);
        if (iVar4 == 0x1000) {
          iVar10 = swap_bytes(local_88);
          iVar9 = swap_bytes(local_84);
        }
        else if (iVar4 == 0x1200) {
          iVar12 = swap_bytes(local_88);
          iVar13 = swap_bytes(local_84);
        }
      }
      if ((iVar10 != 0) && (iVar9 != 0)) {
        iVar10 = sub_1033f2(uVar1,iVar2,&local_c0,iVar10);
        if (iVar10 == 0) {
          iVar10 = title_content_category_ver(local_c0,iVar9,param_3);
        }
        sub_113eb1(local_c0);
        if (iVar10 != 0) goto LAB_0010387c;
      }
      if ((((param_2 == 0) || (lVar5 = (*_DAT_0019c950)(param_2), param_3 == 0)) || (lVar5 == 0)) ||
         (((lVar5 = (*_DAT_0019c950)(param_3), lVar5 == 0 || (iVar12 == 0)) || (iVar13 == 0)))) {
        iVar10 = 0;
      }
      else {
        (*_DAT_0019c888)(local_78,0x40,s__s__s_png_0019aeb1,param_2,param_3);
        iVar10 = sub_10333b(uVar1,iVar2,local_78,iVar12,iVar13);
        (*_DAT_0019c990)(s_____icon0_png_path___s___offset__0019aebb,local_78,iVar12,iVar13,iVar10);
        if (iVar10 == 0) {
          (*_DAT_0019c890)(param_3 + 0xd4,local_78,0x40);
        }
      }
      goto LAB_0010387c;
    }
  }
  iVar10 = -1;
LAB_0010387c:
  sub_10597e(iVar2,uVar1);
  return iVar10;
}

