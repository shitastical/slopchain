// FUN_00118924 @ 00118924
// undefined FUN_00118924()


void FUN_00118924(long param_1)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  
  if (param_1 != 0) {
    lVar3 = FUN_001380ed(param_1,s_ActiveItems_001852c9);
    iVar4 = 0;
    if (lVar3 != 0) {
      while( true ) {
        iVar2 = FUN_001383dc(lVar3,s_MaxLineCount_00185469 + 7);
        if (iVar2 <= iVar4) break;
        uVar1 = FUN_0011e562(DAT_0018a9a0,s_System_Collections_ObjectModel_001852ea,
                             s_ReadOnlyCollection_1_001852d5);
        uVar1 = FUN_00138434(DAT_0018a9a0,uVar1,lVar3,s_get_Item_00185309,iVar4);
        uVar1 = FUN_001380ed(uVar1,s_ListVisualizer_00185312);
        uVar1 = FUN_0013850a(uVar1,s_m_decorator_00185321);
        FUN_00118452(uVar1);
        iVar4 = iVar4 + 1;
      }
    }
    return;
  }
  return;
}

