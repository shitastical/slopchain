// FUN_0018c374 @ 0018c374
// undefined FUN_0018c374()


long FUN_0018c374(int *param_1,int param_2,int *param_3)

{
  int *piVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  int iVar5;
  long lVar6;
  int *piVar7;
  int iVar8;
  int iVar9;
  
  lVar6 = (*(code *)0xc621eb04ce83f301)((long)param_2 * 0x28);
  if (lVar6 != 0) {
    if (param_2 < 1) {
      *param_3 = 0;
    }
    else {
      iVar8 = 0;
      iVar9 = 0;
      piVar7 = param_1;
LAB_0018c3cf:
      do {
        if (*(long *)(piVar7 + 8) != 0) {
          iVar5 = FUN_0018c304(piVar7,iVar8,param_1,param_2);
          iVar2 = *piVar7;
          if ((iVar5 == 0) || (iVar2 == 0x6fffff01)) {
            lVar3 = *(long *)(piVar7 + 0xc);
            lVar4 = *(long *)(piVar7 + 8);
            piVar1 = (int *)(lVar6 + (long)iVar9 * 0x28);
            iVar9 = iVar9 + 1;
            *piVar1 = iVar8;
            *(long *)(piVar1 + 6) = lVar4;
            *(long *)(piVar1 + 4) = -lVar3 & lVar4 + -1 + lVar3;
            *(undefined8 *)(piVar1 + 2) = *(undefined8 *)(piVar7 + 2);
            iVar8 = iVar8 + 1;
            piVar7 = piVar7 + 0xe;
            piVar1[8] = (uint)(iVar2 != 0x6fffff01);
            if (param_2 == iVar8) break;
            goto LAB_0018c3cf;
          }
        }
        iVar8 = iVar8 + 1;
        piVar7 = piVar7 + 0xe;
      } while (param_2 != iVar8);
      *param_3 = iVar9;
    }
  }
  return lVar6;
}

