// FUN_00138a84 @ 00138a84
// undefined FUN_00138a84()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00138a84(void)

{
  undefined8 uVar1;
  char *pcVar2;
  undefined4 uVar3;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3] = DAT_0018aa6b;
    }
    uVar3 = FUN_00119118();
    pcVar2 = s_CPU_Usage_Average___2_0f_____Neo_00185615;
    if (_DAT_001e4cec == 0) {
      pcVar2 = s_CPU_Usage_Average___2_0f___0018563e;
    }
    uVar1 = FUN_0011e5a2((double)_DAT_001e4d20,pcVar2);
    FUN_00119392(uVar3,0,s_CPU_USAGE_AVG_00185531,uVar1,
                 s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3]);
    return;
  }
  return;
}

