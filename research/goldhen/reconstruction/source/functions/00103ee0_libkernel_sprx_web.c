/*
 * GoldHEN 2.4b18.14 reconstruction -- libkernel_sprx_web
 * address:    0x103ee0
 * size:       1130 bytes, 264 instructions, 41 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   libkernel_sys.sprx | libkernel_web.sprx | libkernel.sprx
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// libkernel_sprx_web @ 00103ee0
// undefined libkernel_sprx_web()


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong libkernel_sprx_web(long param_1,undefined8 param_2,char param_3)

{
  undefined8 uVar1;
  ulong *puVar2;
  long lVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  ulong uVar7;
  ulong uVar8;
  long lVar9;
  long lVar10;
  ulong local_278;
  char local_264 [4];
  undefined8 local_260;
  char local_251;
  long local_250;
  long local_248;
  long local_240;
  ulong local_238 [7];
  undefined1 local_200 [392];
  uint local_78;
  uint local_74;
  uint local_70;
  uint local_6c;
  uint local_68;
  uint local_64;
  uint local_60;
  uint local_5c;
  uint local_58;
  uint local_54;
  uint local_50;
  uint local_4c;
  uint local_48;
  uint local_44;
  uint local_40;
  
  local_250 = 0;
  local_248 = 0;
  local_240 = 0;
  lVar9 = (long)(int)(DAT_0018bf54 + 0x3fffU & 0xffffc000);
  local_238[0] = 0;
  local_238[1] = 0;
  local_264[0] = param_3;
  local_260 = param_2;
  uVar5 = sub_103d45(param_1,&local_250,lVar9,param_2);
  uVar8 = (ulong)uVar5;
  if (uVar5 == 0) {
    uVar5 = sub_103d45(param_1,&local_248,0x80000,local_260);
    lVar3 = local_250;
    uVar8 = (ulong)uVar5;
    if (uVar5 == 0) {
      puVar2 = local_238 + 1;
      uVar5 = sub_103d36(param_1,local_250,(long)DAT_0018bf54,&DAT_0018be24,puVar2);
      uVar8 = (ulong)uVar5;
      if (uVar5 == 0) {
        uVar1 = *(undefined8 *)(param_1 + 0x10);
        uVar5 = sub_1039ef(param_1,&local_240,local_238);
        lVar10 = local_240;
        uVar8 = (ulong)uVar5;
        if (uVar5 == 0) {
          if (local_240 == 0) {
            uVar8 = 1;
          }
          else {
            local_238[2] = 0;
            local_238[3] = 0;
            local_238[4] = 0;
            local_238[5] = 0;
            local_238[6] = 0;
            uVar4 = install_sub_113620();
            goldhen_offsets_dispatch(local_200,uVar4);
            for (local_278 = 0; local_278 < local_238[0]; local_278 = local_278 + 1) {
              if (*(short *)(lVar10 + 0x38) == 5) {
                iVar6 = (*_DAT_0019c960)(lVar10,s_libkernel_sys_sprx_0019aefb,0x12);
                if (iVar6 == 0) {
                  lVar10 = *(long *)(lVar10 + 0x20);
                  local_238[2] = (ulong)local_64 + lVar10;
                  local_238[3] = (ulong)local_58 + lVar10;
                  local_238[4] = (ulong)local_4c + lVar10;
                  local_238[5] = (ulong)local_40 + lVar10;
                  local_238[6] = (ulong)local_70;
                }
                else {
                  iVar6 = (*_DAT_0019c960)(lVar10,s_libkernel_web_sprx_0019af0e,0x12);
                  if (iVar6 == 0) {
                    lVar10 = *(long *)(lVar10 + 0x20);
                    local_238[2] = (ulong)local_68 + lVar10;
                    local_238[3] = (ulong)local_5c + lVar10;
                    local_238[4] = (ulong)local_50 + lVar10;
                    local_238[5] = (ulong)local_44 + lVar10;
                    local_238[6] = (ulong)local_74;
                  }
                  else {
                    iVar6 = (*_DAT_0019c960)(lVar10,s_libkernel_sprx_0019af21,0xe);
                    if (iVar6 != 0) goto LAB_00104179;
                    lVar10 = *(long *)(lVar10 + 0x20);
                    local_238[2] = (ulong)local_6c + lVar10;
                    local_238[3] = (ulong)local_60 + lVar10;
                    local_238[4] = (ulong)local_54 + lVar10;
                    local_238[5] = (ulong)local_48 + lVar10;
                    local_238[6] = (ulong)local_78;
                  }
                }
                local_238[6] = lVar10 + local_238[6];
                break;
              }
LAB_00104179:
              lVar10 = lVar10 + 0x3a;
            }
            if (local_238[2] != 0) {
              uVar7 = sub_103d36(param_1,lVar3 + 0xe,8,&local_260,puVar2);
              if (((((int)uVar7 == 0) &&
                   ((((local_264[0] != '\x01' ||
                      (uVar7 = sub_103d36(param_1,lVar3 + 0xd,1,local_264,puVar2), (int)uVar7 == 0
                      )) && (uVar7 = sub_103d36(param_1,lVar3 + 0x16,8,local_238 + 2,puVar2),
                            lVar10 = local_248, (int)uVar7 == 0)) &&
                    ((uVar7 = sub_103d36(param_1,lVar3 + 0x1e,8,local_238 + 3,puVar2),
                     (int)uVar7 == 0 &&
                     (uVar7 = sub_103d36(param_1,lVar3 + 0x26,8,local_238 + 4,puVar2),
                     (int)uVar7 == 0)))))) &&
                  (uVar7 = sub_103d36(param_1,lVar3 + 0x2e,8,local_238 + 5,puVar2),
                  (int)uVar7 == 0)) &&
                 ((uVar7 = sub_103d36(param_1,lVar3 + 0x36,8,local_238 + 6,puVar2),
                  (int)uVar7 == 0 &&
                  (uVar7 = (*_DAT_0019c940)(uVar1,0,DAT_0018be28 + lVar3,0,lVar10,0x80000,0,0,0,0,0,
                                            uVar7), (int)uVar7 == 0)))) {
                local_251 = '\0';
                do {
                  uVar7 = sub_103d2a(param_1,lVar3 + 0xc,1,&local_251,puVar2);
                  if ((int)uVar7 != 0) goto LAB_001042ef;
                } while (local_251 == '\0');
              }
              else {
LAB_001042ef:
                uVar8 = uVar7 & 0xffffffff;
              }
            }
          }
        }
      }
    }
  }
  if (local_240 != 0) {
    (*_DAT_0019c978)(local_240,_DAT_0019c7a8);
  }
  if (local_250 != 0) {
    sub_103e16(param_1,local_250,lVar9);
  }
  if (local_248 != 0) {
    sub_103e16(param_1,local_248,0x80000);
  }
  return uVar8;
}

