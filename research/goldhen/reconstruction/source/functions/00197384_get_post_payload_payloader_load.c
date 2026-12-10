/*
 * GoldHEN 2.4b18.14 reconstruction -- get_post_payload_payloader_load
 * address:    0x197384
 * size:       1849 bytes, 441 instructions, 65 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GET /status ' is referenced only from this function)
 * evidence:   GET /status  | POST /status  | /user/temp/payload.%u
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// get_post_payload_payloader_load @ 00197384
// undefined get_post_payload_payloader_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int get_post_payload_payloader_load(undefined4 param_1,undefined8 param_2,undefined8 param_3)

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
  lVar4 = sub_198684(0x1000);
  (*DAT_001993dc)(lVar4,0,0x1000);
  iVar1 = (*DAT_001993e4)(param_1,lVar4,0x1000,0);
  if (iVar1 < 1) {
    (*DAT_0019945c)(lVar4);
    return 0;
  }
  iVar2 = (*DAT_001993a4)(lVar4,s_GET__status_00198b82,0xc);
  if ((iVar2 == 0) || (iVar2 = (*DAT_001993a4)(lVar4,s_POST__status_00198ba5,0xd), iVar2 == 0)) {
    bad_request_http_access(param_1,200,s____status____ready____00198b8f);
    (*DAT_0019945c)(lVar4);
    return iVar1;
  }
  iVar2 = (*DAT_001993a4)(lVar4,&DAT_00198bb3,4);
  if (iVar2 == 0) {
    bad_request_http_access(param_1,0x195,0);
    (*DAT_0019945c)(lVar4);
    return iVar1;
  }
  (*(code *)0xfe8948c031f28948)(local_158);
  uVar5 = sub_198684(0x40);
  (*(code *)0xcf8e8000000c8bf)(uVar5,0x40,s__user_temp_payload__u_00198bb8,local_150);
  iVar2 = sub_198704(uVar5,0x601,0x1ff);
  if (iVar2 < 0) {
    (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_failed_to_create_tem_00198c64,uVar5);
    binloader_sub_198034(2,local_138);
    (*DAT_0019945c)(lVar4);
    (*DAT_0019945c)(uVar5);
    return 0;
  }
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_accepted_a_new_paylo_00198c94);
  binloader_sub_198034(2,local_138);
  iVar3 = (*DAT_001993a4)(lVar4,s_POST_00198bce,5);
  if (iVar3 == 0) {
    (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_HTTP_Mode_00198bd4);
    binloader_sub_198034(2,local_138);
    lVar9 = 0;
    local_148[0] = 0xa0d0a0d;
    local_1b8 = -1;
    uVar8 = 0xffffffffffffffff;
    local_1bc = iVar1;
    do {
      if (uVar8 == 0xffffffffffffffff) {
        lVar6 = sub_1970c4(lVar4,s_Content_Length_00198bea);
        if (lVar6 == 0) {
          bVar10 = false;
          uVar7 = 0xffffffffffffffff;
        }
        else {
          iVar3 = (*DAT_001993bc)(lVar6,s__user_temp_payload__u_00198bb8 + 0x13,local_138);
          if ((iVar3 != 1) || (uVar7 = (ulong)local_138[0], uVar7 == 0)) {
            (*(code *)0xcf8e8000000c8bf)
                      (local_138,0x100,s_<payloader>_Error_payload_not_fo_00198cbc);
            binloader_sub_198034(2,local_138);
            bad_request_http_access(param_1,400,0);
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
        lVar6 = sub_198764(lVar4,(long)local_1bc,local_148,4);
        if (lVar6 != 0) {
          local_1b8 = (lVar6 - lVar4) + 4;
          iVar1 = local_1bc - (int)local_1b8;
          if (0 < iVar1) {
            sub_1986e4(iVar2,lVar4 + local_1b8);
            lVar9 = lVar9 + iVar1;
          }
        }
      }
      else {
        sub_1986e4(iVar2,lVar4,(long)iVar1);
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
        lVar6 = sub_198764(lVar4,(long)local_1bc,local_148,4);
        if (lVar6 != 0) {
          local_1b8 = (lVar6 - lVar4) + 4;
          iVar1 = local_1bc - (int)local_1b8;
          if (0 < iVar1) {
            sub_1986e4(iVar2,lVar4 + local_1b8);
            lVar9 = lVar9 + iVar1;
          }
        }
      }
      else {
        sub_1986e4(iVar2,lVar4);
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
    binloader_sub_198034(2,local_138);
    sub_1986e4(iVar2,lVar4,(long)iVar1);
    while (iVar3 = (*DAT_001993e4)(param_1,lVar4,0x1000,0), local_1bc = iVar1, 0 < iVar3) {
      iVar1 = iVar1 + iVar3;
      sub_1986e4(iVar2,lVar4,(long)iVar3);
    }
  }
LAB_0019774b:
  local_1a0 = local_148;
  sub_198724(iVar2);
  (*DAT_0019945c)(lVar4);
  (*(code *)0xcde358d48e1894c)(2,(long)&local_188 + 4,local_1a0,0x10);
  (*(code *)0xcf8e8000000c8bf)
            (local_138,0x100,s_<payloader>_payload_received_and_00198d34,uVar5,local_1bc,local_1a0);
  binloader_sub_198034(2,local_138);
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_Payload_received_from__s_00198c46,local_1a0);
  binloader_sub_198034(4,local_138);
  iVar1 = sub_198704(uVar5,0,0x1ff);
  if (-1 < iVar1) {
    sub_1986c4(iVar1,&local_16c,8);
    sub_198724(iVar1);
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
        (*p_thread_sce_pthread_mutex_init)(&DAT_0019948c,0,&LAB_00196d04,&local_164,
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
  binloader_sub_198034(2,local_138);
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_Warning__Invalid_payload_format_00198d14);
LAB_00197877:
  binloader_sub_198034(4,local_138);
  sub_198744(uVar5);
  (*DAT_0019945c)(uVar5);
  return local_1bc;
LAB_00197a3c:
  bad_request_http_access(param_1,200,0);
  goto LAB_0019774b;
}

