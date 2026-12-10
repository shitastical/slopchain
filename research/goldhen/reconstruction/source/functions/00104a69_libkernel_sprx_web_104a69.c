/*
 * GoldHEN 2.4b18.14 reconstruction -- libkernel_sprx_web_104a69
 * address:    0x104a69
 * size:       738 bytes, 187 instructions, 29 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   libkernel_sys.sprx | libkernel_web.sprx | libkernel.sprx
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// libkernel_sprx_web_104a69 @ 00104a69
// undefined libkernel_sprx_web_104a69()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong libkernel_sprx_web_104a69(long param_1,undefined8 param_2,long param_3,undefined8 param_4,long param_5)

{
  long lVar1;
  long lVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  long lVar6;
  undefined8 uVar7;
  ulong uVar8;
  ulong uVar9;
  undefined8 *puVar10;
  undefined8 local_230;
  char local_221;
  long local_220;
  long local_218;
  undefined8 local_210;
  long local_208;
  undefined1 local_200 [392];
  uint local_78;
  uint local_74;
  uint local_70;
  
  uVar8 = param_3 + 0x83fffU & 0xffffffffffffc000;
  lVar6 = (long)(int)(DAT_0018c180 + 0x3fffU & 0xffffc000);
  local_220 = 0;
  local_218 = 0;
  local_210 = 0;
  local_208 = 0;
  local_221 = '\0';
  local_230 = param_4;
  uVar4 = sub_103d45(param_1,&local_230,uVar8,0);
  uVar9 = (ulong)uVar4;
  if (uVar4 == 0) {
    if (param_5 != 0) {
      sub_103b13(param_1,local_230,uVar8,7);
    }
    uVar4 = sub_103d36(param_1,local_230,param_3,param_2,0);
    uVar9 = (ulong)uVar4;
    if (uVar4 == 0) {
      uVar4 = sub_103d45(param_1,&local_220,lVar6,0);
      uVar9 = (ulong)uVar4;
      if (uVar4 == 0) {
        uVar4 = sub_103d45(param_1,&local_218,0x80000,0);
        lVar1 = local_220;
        uVar9 = (ulong)uVar4;
        if (uVar4 == 0) {
          uVar4 = sub_103d36(param_1,local_220,(long)DAT_0018c180,&DAT_0018c0f8,&local_210);
          uVar9 = (ulong)uVar4;
          if (uVar4 == 0) {
            puVar10 = (undefined8 *)**(undefined8 **)(param_1 + 0x340);
            uVar3 = install_sub_113620();
            goldhen_offsets_dispatch(local_200,uVar3);
            for (; puVar10 != (undefined8 *)0x0; puVar10 = (undefined8 *)*puVar10) {
              uVar7 = sub_105f0c(puVar10[1]);
              iVar5 = (*_DAT_0019c960)(uVar7,s_libkernel_sys_sprx_0019aefb,0x12);
              if (iVar5 == 0) {
                uVar8 = (ulong)local_70;
LAB_00104c30:
                local_208 = uVar8 + puVar10[6];
                break;
              }
              iVar5 = (*_DAT_0019c960)(uVar7,s_libkernel_web_sprx_0019af0e,0x12);
              if (iVar5 == 0) {
                uVar8 = (ulong)local_74;
                goto LAB_00104c30;
              }
              iVar5 = (*_DAT_0019c960)(uVar7,s_libkernel_sprx_0019af21,0xe);
              if (iVar5 == 0) {
                uVar8 = (ulong)local_78;
                goto LAB_00104c30;
              }
            }
            lVar2 = local_218;
            if (local_208 != 0) {
              uVar8 = sub_103d36(param_1,lVar1 + 0xd,8,&local_230,&local_210);
              if (((int)uVar8 == 0) &&
                 (uVar8 = sub_103d36(param_1,lVar1 + 0x15,8,&local_208,&local_210),
                 (int)uVar8 == 0)) {
                uVar8 = (*_DAT_0019c940)(*(undefined8 *)(param_1 + 0x10),0,DAT_0018c0fc + lVar1,0,
                                         lVar2,0x80000,0,0,0,0,0,uVar8);
                iVar5 = (int)uVar8;
                while (iVar5 == 0) {
                  if (local_221 != '\0') goto LAB_00104d09;
                  uVar8 = sub_103d2a(param_1,lVar1 + 0xc,1,&local_221,&local_210);
                  iVar5 = (int)uVar8;
                }
              }
              uVar9 = uVar8 & 0xffffffff;
            }
          }
        }
      }
    }
  }
LAB_00104d09:
  if (local_220 != 0) {
    sub_103e16(param_1,local_220,lVar6);
  }
  if (local_218 != 0) {
    sub_103e16(param_1,local_218,0x80000);
  }
  return uVar9;
}

