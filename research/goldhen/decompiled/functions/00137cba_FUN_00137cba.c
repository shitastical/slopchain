// FUN_00137cba @ 00137cba
// undefined FUN_00137cba()


undefined4
FUN_00137cba(long param_1,long param_2,undefined8 param_3,undefined8 param_4,undefined8 param_5,
            undefined4 param_6)

{
  int iVar1;
  undefined4 uVar2;
  long lVar3;
  undefined4 *puVar4;
  byte bVar5;
  char *local_f0;
  char *local_e8;
  char **local_e0;
  undefined4 local_d8 [4];
  undefined1 local_c8;
  undefined8 local_c0;
  undefined4 local_b8;
  undefined1 local_a8 [120];
  
  bVar5 = 0;
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar2 = 0xffffffea;
  }
  else {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_a8,0,0x70);
    uVar2 = 0xffffffff;
    iVar1 = FUN_00130c52(local_a8,param_1,0);
    if (iVar1 != 0) {
      local_f0 = s__user_data_GoldHEN_plugins_00187b59 + 0x13;
      local_e8 = s__user_data_GoldHEN_plugins_aio_f_00188731 + 0x27;
      puVar4 = local_d8;
      for (lVar3 = 0xc; lVar3 != 0; lVar3 = lVar3 + -1) {
        *puVar4 = 0;
        puVar4 = puVar4 + (ulong)bVar5 * -2 + 1;
      }
      local_e0 = &local_f0;
      local_d8[0] = 2;
      local_c8 = 1;
      local_c0 = param_5;
      local_b8 = param_6;
      uVar2 = FUN_00136100(local_a8,param_2,param_3,param_4,&local_e0);
      iVar1 = FUN_001309f9(local_a8);
      if (iVar1 == 0) {
        uVar2 = 0xffffffe7;
      }
    }
  }
  return uVar2;
}

