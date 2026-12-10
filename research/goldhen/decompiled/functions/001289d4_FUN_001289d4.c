// FUN_001289d4 @ 001289d4
// undefined FUN_001289d4()


void FUN_001289d4(long *param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  long lVar3;
  code *pcVar4;
  
  if (*param_1 == 0) {
    return;
  }
  cVar1 = FUN_001288de();
  if (cVar1 != '\0') {
    uVar2 = FUN_0011e5a2(param_2);
    lVar3 = FUN_00138cbb(DAT_0018a9c0,param_1[2],*param_1,s_FindWidgetByName_00185371,uVar2);
    pcVar4 = (code *)FUN_0011e7be(DAT_0018a9c0,param_1[2],s_RemoveFromParent_00185382,0);
    if (pcVar4 != (code *)0x0) {
      if (lVar3 == 0) {
        (*pcVar4)();
      }
      else {
        (*pcVar4)(lVar3);
      }
    }
    FUN_0011bf08(param_1[1],param_2);
    return;
  }
  return;
}

