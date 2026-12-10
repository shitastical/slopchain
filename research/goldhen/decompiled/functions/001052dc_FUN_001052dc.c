// FUN_001052dc @ 001052dc
// undefined FUN_001052dc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_001052dc(long param_1,long param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  float fVar3;
  float fVar4;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_00113e99(6);
    (*_DAT_0019c968)(uVar2,0,6);
    pcVar1 = _DAT_0019c970;
    fVar3 = (float)FUN_00105f2a(param_1);
    fVar4 = (float)FUN_00105f2a(param_2);
    if (fVar3 <= fVar4) {
      param_1 = param_2;
    }
    (*pcVar1)(uVar2,param_1,5);
  }
  return uVar2;
}

