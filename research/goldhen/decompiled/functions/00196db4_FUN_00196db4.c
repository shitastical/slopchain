// FUN_00196db4 @ 00196db4
// undefined FUN_00196db4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00196db4(int param_1)

{
  int iVar1;
  int iVar2;
  undefined8 uVar3;
  undefined1 auStack_138 [16];
  undefined1 local_128 [264];
  
  DAT_001992ec = 1;
  FUN_001987e4(local_128,0x100,0,0x100);
  iVar1 = (*(code *)0x90c308c483480000)();
  if ((iVar1 < 0) || (iVar1 = (*(code *)0x3110ec8348c03145)(0xe,local_128), iVar1 < 0)) {
    iVar1 = 5;
    do {
      (*(code *)0xc700000252bf0000)(1);
      FUN_001987e4(local_128,0x100,0,0x100);
      iVar2 = (*(code *)0x90c308c483480000)();
      if ((-1 < iVar2) && (iVar2 = (*(code *)0x3110ec8348c03145)(0xe,local_128), -1 < iVar2))
      goto LAB_00196e14;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    if (param_1 == 0) {
      (*(code *)0xcf8e8000000c8bf)(local_128,0x100,s_PayLoader_failed_to_get_IP__Abor_00198a14);
      FUN_00198034(4,local_128);
    }
    DAT_001992ec = 0;
    uVar3 = 0xffffffff;
  }
  else {
LAB_00196e14:
    (*(code *)0x53555441fa1e0ff3)(auStack_138,local_128,0x10);
    (*DAT_00199404)();
    if ((DAT_001994a0 == 0) &&
       (iVar1 = (*_FUN_0019941c)(&DAT_00199494,0,&LAB_00197b14,1,s_GoldHEN_BinLoader_00198a61),
       iVar1 == 0)) {
      DAT_001994a0 = 1;
    }
    if (param_1 == 0) {
      (*(code *)0xcf8e8000000c8bf)
                (local_128,0x100,s_PayLoader_listening_on_IP__s_por_00198a3c,auStack_138,0x2382);
      FUN_00198034(4,local_128);
    }
    (*DAT_0019936c)(DAT_00199474,0x1000000);
    uVar3 = 0;
  }
  return uVar3;
}

