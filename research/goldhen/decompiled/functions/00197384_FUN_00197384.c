// FUN_00197384 @ 00197384
// undefined FUN_00197384()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00197384(undefined4 param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  ulong uVar7;
  ulong uVar8;
  long lVar9;
  bool bVar10;
  int local_1bc;
  long local_1b8;
  undefined4 *local_1a0;
  undefined8 local_188;
  undefined8 local_180;
  int local_16c;
  undefined1 uStack_168;
  undefined8 local_164;
  undefined4 local_15c;
  undefined1 local_158 [8];
  undefined4 local_150;
  undefined4 local_148 [4];
  uint local_138 [66];
  
  local_164 = 0;
  local_15c = 0;
  local_188 = param_2;
  local_180 = param_3;
  lVar4 = FUN_00198684(0x1000);
  (*DAT_001993dc)(lVar4,0,0x1000);
  iVar1 = (*DAT_001993e4)(param_1,lVar4,0x1000,0);
  if (iVar1 < 1) {
    (*DAT_0019945c)(lVar4);
    return 0;
  }
  iVar2 = (*DAT_001993a4)(lVar4,s_GET__status_00198b82,0xc);
  if ((iVar2 == 0) || (iVar2 = (*DAT_001993a4)(lVar4,s_POST__status_00198ba5,0xd), iVar2 == 0)) {
    FUN_00197184(param_1,200,s____status____ready____00198b8f);
    (*DAT_0019945c)(lVar4);
    return iVar1;
  }
  iVar2 = (*DAT_001993a4)(lVar4,&DAT_00198bb3,4);
  if (iVar2 == 0) {
    FUN_00197184(param_1,0x195,0);
    (*DAT_0019945c)(lVar4);
    return iVar1;
  }
  (*(code *)0xfe8948c031f28948)(local_158);
  uVar5 = FUN_00198684(0x40);
  (*(code *)0xcf8e8000000c8bf)(uVar5,0x40,s__user_temp_payload__u_00198bb8,local_150);
  iVar2 = FUN_00198704(uVar5,0x601,0x1ff);
  if (iVar2 < 0) {
    (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_failed_to_create_tem_00198c64,uVar5);
    FUN_00198034(2,local_138);
    (*DAT_0019945c)(lVar4);
    (*DAT_0019945c)(uVar5);
    return 0;
  }
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_accepted_a_new_paylo_00198c94);
  FUN_00198034(2,local_138);
  iVar3 = (*DAT_001993a4)(lVar4,s_POST_00198bce,5);
  if (iVar3 == 0) {
    (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_HTTP_Mode_00198bd4);
    FUN_00198034(2,local_138);
    lVar9 = 0;
    local_148[0] = 0xa0d0a0d;
    local_1b8 = -1;
    uVar8 = 0xffffffffffffffff;
    local_1bc = iVar1;
    do {
      if (uVar8 == 0xffffffffffffffff) {
        lVar6 = FUN_001970c4(lVar4,s_Content_Length_00198bea);
        if (lVar6 == 0) {
          bVar10 = false;
          uVar7 = 0xffffffffffffffff;
        }
        else {
          iVar3 = (*DAT_001993bc)(lVar6,s__user_temp_payload__u_00198bb8 + 0x13,local_138);
          if ((iVar3 != 1) || (uVar7 = (ulong)local_138[0], uVar7 == 0)) {
            (*(code *)0xcf8e8000000c8bf)
                      (local_138,0x100,s_<payloader>_Error_payload_not_fo_00198cbc);
            FUN_00198034(2,local_138);
            FUN_00197184(param_1,400,0);
            goto LAB_0019774b;
          }
          bVar10 = true;
        }
      }
      else {
        bVar10 = 0 < (long)uVar8;
        uVar7 = uVar8;
      }
      if (local_1b8 == -1) {
        lVar6 = FUN_00198764(lVar4,(long)local_1bc,local_148,4);
        if (lVar6 != 0) {
          local_1b8 = (lVar6 - lVar4) + 4;
          iVar1 = local_1bc - (int)local_1b8;
          if (0 < iVar1) {
            FUN_001986e4(iVar2,lVar4 + local_1b8);
            lVar9 = lVar9 + iVar1;
          }
        }
      }
      else {
        FUN_001986e4(iVar2,lVar4,(long)iVar1);
        lVar9 = lVar9 + iVar1;
      }
      if (((long)uVar7 <= lVar9) && (bVar10)) goto LAB_00197a3c;
      iVar1 = (*DAT_001993e4)(param_1,lVar4,0x1000,0);
      if (iVar1 < 1) goto LAB_0019774b;
      local_1bc = local_1bc + iVar1;
      bVar10 = uVar8 == 0xffffffffffffffff;
      uVar8 = uVar7;
    } while (bVar10);
    while( true ) {
      if (local_1b8 == -1) {
        lVar6 = FUN_00198764(lVar4,(long)local_1bc,local_148,4);
        if (lVar6 != 0) {
          local_1b8 = (lVar6 - lVar4) + 4;
          iVar1 = local_1bc - (int)local_1b8;
          if (0 < iVar1) {
            FUN_001986e4(iVar2,lVar4 + local_1b8);
            lVar9 = lVar9 + iVar1;
          }
        }
      }
      else {
        FUN_001986e4(iVar2,lVar4);
        lVar9 = lVar9 + iVar1;
      }
      if (((long)uVar7 <= lVar9) && (0 < (long)uVar7)) goto LAB_00197a3c;
      iVar1 = (*DAT_001993e4)(param_1,lVar4,0x1000,0);
      if (iVar1 < 1) break;
      local_1bc = local_1bc + iVar1;
    }
  }
  else {
    (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_TCP_Mode_00198bf9);
    FUN_00198034(2,local_138);
    FUN_001986e4(iVar2,lVar4,(long)iVar1);
    while (iVar3 = (*DAT_001993e4)(param_1,lVar4,0x1000,0), local_1bc = iVar1, 0 < iVar3) {
      iVar1 = iVar1 + iVar3;
      FUN_001986e4(iVar2,lVar4,(long)iVar3);
    }
  }
LAB_0019774b:
  local_1a0 = local_148;
  FUN_00198724(iVar2);
  (*DAT_0019945c)(lVar4);
  (*(code *)0xcde358d48e1894c)(2,(long)&local_188 + 4,local_1a0,0x10);
  (*(code *)0xcf8e8000000c8bf)
            (local_138,0x100,s_<payloader>_payload_received_and_00198d34,uVar5,local_1bc,local_1a0);
  FUN_00198034(2,local_138);
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_Payload_received_from__s_00198c46,local_1a0);
  FUN_00198034(4,local_138);
  iVar1 = FUN_00198704(uVar5,0,0x1ff);
  if (-1 < iVar1) {
    FUN_001986c4(iVar1,&local_16c,8);
    FUN_00198724(iVar1);
    if (4 < local_1bc) {
      if (local_16c == 0x464c457f) {
        local_15c = 1;
      }
      else {
        if (local_16c != -0x1a76b7ab) {
          if ((char)local_16c == -0x17) {
            iVar1 = CONCAT13(uStack_168,local_16c._1_3_) + 5;
            if ((-1 < iVar1) && (iVar1 <= local_1bc)) goto LAB_00197a8f;
          }
          local_15c = 0xffffffff;
          goto LAB_00197837;
        }
LAB_00197a8f:
        local_15c = 0;
      }
      if (DAT_00199464 == 0) {
        DAT_00199464 = 1;
        local_164 = uVar5;
        (*_FUN_0019941c)(&DAT_0019948c,0,&LAB_00196d04,&local_164,
                         s_bin_loader_payload_thread_00198c0e);
        return local_1bc;
      }
      (*(code *)0xcf8e8000000c8bf)
                (local_138,0x100,s_Payload_skipped__Server_busy__00198c28,local_1a0);
      goto LAB_00197877;
    }
  }
LAB_00197837:
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_invalid_payload_form_00198ce4);
  FUN_00198034(2,local_138);
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_Warning__Invalid_payload_format_00198d14);
LAB_00197877:
  FUN_00198034(4,local_138);
  FUN_00198744(uVar5);
  (*DAT_0019945c)(uVar5);
  return local_1bc;
LAB_00197a3c:
  FUN_00197184(param_1,200,0);
  goto LAB_0019774b;
}

