// FUN_0012a19c @ 0012a19c
// undefined FUN_0012a19c()


undefined8 * FUN_0012a19c(char *param_1,ulong param_2)

{
  long lVar1;
  undefined8 *puVar2;
  char *local_30;
  ulong local_28;
  ulong local_20;
  
  local_28 = 0;
  if ((((2 < param_2) && (*param_1 == -0x11)) && (param_1[1] == -0x45)) && (param_1[2] == -0x41)) {
    local_28 = 3;
  }
  if ((local_28 < param_2) && (param_1[local_28] == '?')) {
    local_28 = local_28 + 1;
  }
  local_30 = param_1;
  local_20 = param_2;
  FUN_0012981c(&local_30);
  if ((local_28 < local_20) && (lVar1 = FUN_00129c76(&local_30), lVar1 != 0)) {
    puVar2 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x18);
    *puVar2 = param_1;
    puVar2[1] = param_2;
    puVar2[2] = lVar1;
    return puVar2;
  }
  return (undefined8 *)0x0;
}

