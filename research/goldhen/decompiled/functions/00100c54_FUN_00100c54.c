// FUN_00100c54 @ 00100c54
// undefined FUN_00100c54()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00100c54(undefined8 param_1,undefined8 param_2,long param_3)

{
  int iVar1;
  undefined8 uVar2;
  long unaff_RBP;
  
  if (*(long *)(unaff_RBP + -8) != 0) {
    iVar1 = FUN_00100b26();
    if (iVar1 != 0) {
      *(undefined4 *)(param_3 + 4) = 0;
      return 0;
    }
  }
                    /* WARNING: Could not recover jumptable at 0x00100c95. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar2 = (*_DAT_0019c800)(param_1,param_2);
  return uVar2;
}

