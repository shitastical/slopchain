// FUN_00195298 @ 00195298
// undefined FUN_00195298()


void FUN_00195298(long *param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  long lVar3;
  long lVar4;
  
  for (lVar3 = 0; (int)lVar3 < (int)param_1[1]; lVar3 = lVar3 + 1) {
    puVar1 = (undefined8 *)(*param_1 + lVar3 * 0x18);
    for (lVar4 = 0; (int)lVar4 < *(int *)(puVar1 + 2); lVar4 = lVar4 + 1) {
      puVar2 = (undefined8 *)(puVar1[1] + lVar4 * 0x10);
      (*(code *)0x45f3894c0000015c)(*puVar2);
      (*(code *)0x45f3894c0000015c)(puVar2[1]);
    }
    (*(code *)0x45f3894c0000015c)();
    (*(code *)0x45f3894c0000015c)(*puVar1);
  }
  (*(code *)0x45f3894c0000015c)();
  (*(code *)0x45f3894c0000015c)(param_1);
  return;
}

