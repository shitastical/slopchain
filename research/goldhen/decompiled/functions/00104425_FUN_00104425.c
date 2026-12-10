// FUN_00104425 @ 00104425
// undefined FUN_00104425()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong FUN_00104425(long param_1,undefined8 param_2,char param_3)

{
  long lVar1;
  undefined2 uVar2;
  int iVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  undefined8 *puVar7;
  char local_23c [19];
  char local_229;
  long local_228;
  long local_220;
  undefined8 local_218;
  long local_210;
  ulong local_208;
  undefined1 local_200 [392];
  uint local_78;
  uint local_74;
  uint local_70;
  
  local_228 = 0;
  local_220 = 0;
  local_218 = 0;
  lVar6 = (long)(int)(DAT_0018bc04 + 0x83fffU & 0xffffc000);
  local_210 = 0;
  local_229 = '\0';
  local_208 = 0;
  local_23c[0] = param_3;
  iVar3 = FUN_00103d45(param_1,&local_228,lVar6,0);
  if ((iVar3 == 0) &&
     (iVar3 = FUN_00103d45(param_1,&local_220,0x80000,0), lVar1 = local_228, iVar3 == 0)) {
    iVar3 = FUN_00103d36(param_1,local_228,(long)DAT_0018bc04,&DAT_0018b984,&local_218);
    if (iVar3 == 0) {
      puVar7 = (undefined8 *)**(undefined8 **)(param_1 + 0x340);
      uVar2 = FUN_00113620();
      FUN_00105ffe(local_200,uVar2);
      for (; puVar7 != (undefined8 *)0x0; puVar7 = (undefined8 *)*puVar7) {
        uVar4 = FUN_00105f0c(puVar7[1]);
        iVar3 = (*_DAT_0019c960)(uVar4,s_libkernel_sys_sprx_0019aefb,0x12);
        if (iVar3 == 0) {
          uVar5 = (ulong)local_70;
LAB_0010456d:
          local_210 = uVar5 + puVar7[6];
          break;
        }
        iVar3 = (*_DAT_0019c960)(uVar4,s_libkernel_web_sprx_0019af0e,0x12);
        if (iVar3 == 0) {
          uVar5 = (ulong)local_74;
          goto LAB_0010456d;
        }
        iVar3 = (*_DAT_0019c960)(uVar4,s_libkernel_sprx_0019af21,0xe);
        if (iVar3 == 0) {
          uVar5 = (ulong)local_78;
          goto LAB_0010456d;
        }
      }
      if (local_210 != 0) {
        uVar4 = (*_DAT_0019c950)(param_2);
        iVar3 = FUN_00103d36(param_1,lVar1 + 0x15,uVar4,param_2,&local_218);
        if (((iVar3 == 0) &&
            (uVar4 = FUN_00103d36(param_1,lVar1 + 0xc,8,&local_210,&local_218), (int)uVar4 == 0)) &&
           ((local_23c[0] != '\x01' ||
            (uVar4 = FUN_00103d36(param_1,lVar1 + 0x81,1,local_23c,&local_218), (int)uVar4 == 0))))
        {
          iVar3 = (*_DAT_0019c940)(*(undefined8 *)(param_1 + 0x10),0,DAT_0018b988 + lVar1,0,
                                   local_220,0x80000,0,0,0,0,0,uVar4);
          while (iVar3 == 0) {
            if (local_229 != '\0') {
              FUN_00103d2a(param_1,lVar1 + 0x79,8,&local_208,&local_218);
              break;
            }
            iVar3 = FUN_00103d2a(param_1,lVar1 + 0x14,1,&local_229,&local_218);
          }
        }
      }
    }
  }
  if (local_228 != 0) {
    FUN_00103e16(param_1,local_228,lVar6);
  }
  if (local_220 != 0) {
    FUN_00103e16(param_1,local_220,0x80000);
  }
  return local_208 & 0xffffffff;
}

