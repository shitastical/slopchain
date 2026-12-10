// FUN_00119206 @ 00119206
// undefined FUN_00119206()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00119206(undefined8 param_1)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  code *UNRECOVERED_JUMPTABLE_00;
  
  puVar4 = (undefined8 *)FUN_0011c085(0x40);
  FUN_0011d518(0,0,_DAT_001854d4,_DAT_001854d4,puVar4,param_1,&DAT_00188e82,0x14,0,3);
  uVar3 = s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_;
  uVar5 = 1;
  if (*(long *)s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_ != 0) {
    uVar5 = FUN_001288de(s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_,param_1,0);
    if ((char)uVar5 == '\0') {
      FUN_0011bd1f(*(undefined8 *)(uVar3 + 8),param_1,puVar4);
      uVar1 = *puVar4;
      lVar2 = *(long *)uVar3;
      UNRECOVERED_JUMPTABLE_00 =
           (code *)FUN_0011e7be(DAT_0018a9c0,*(undefined8 *)(uVar3 + 0x10),s_AppendChild_00185492,1)
      ;
      uVar5 = 0;
      if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
        if (lVar2 != 0) {
                    /* WARNING: Could not recover jumptable at 0x001192c2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          uVar5 = (*UNRECOVERED_JUMPTABLE_00)(lVar2,uVar1);
          return uVar5;
        }
                    /* WARNING: Could not recover jumptable at 0x001192cb. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        uVar5 = (*UNRECOVERED_JUMPTABLE_00)(uVar1);
        return uVar5;
      }
    }
  }
  return uVar5;
}

