/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bbc5
 * address:    0x12bbc5
 * size:       310 bytes, 81 instructions, 21 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bbc5 @ 0012bbc5
// undefined sub_12bbc5()


undefined4 sub_12bbc5(long param_1,int param_2)

{
  undefined8 *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  if (param_1 != 0) {
    puVar1 = *(undefined8 **)(param_1 + 0x68);
    if ((((puVar1 != (undefined8 *)0x0) && (*(long *)(param_1 + 0x28) != 0)) &&
        (*(code **)(param_1 + 0x30) != (code *)0x0)) && (*(int *)(param_1 + 0x14) - 2U < 2)) {
      *(undefined8 *)(param_1 + 0x68) = 0;
      (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40),*puVar1);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar1,0,0x20);
      (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40),puVar1[4]);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar1 + 4,0,0x20);
      (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40),puVar1[8]);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar1 + 8,0,0x20);
      if (puVar1[0xe] == 0) {
        uVar3 = 1;
      }
      else {
        if ((*(int *)(param_1 + 0x18) == 4) &&
           (iVar2 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(), iVar2 == -1)) {
          uVar3 = 0;
          if (param_2 != 0) {
            *(undefined4 *)(param_1 + 0x1c) = 0x15;
            uVar3 = 0;
          }
        }
        else {
          uVar3 = 1;
        }
        puVar1[0xe] = 0;
      }
      if ((*(undefined1 **)(param_1 + 0x50) == &LAB_0012baf6) && (puVar1[0x10] != 0)) {
        (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40));
        puVar1[0x10] = 0;
      }
      (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40),puVar1);
      *(undefined4 *)(param_1 + 0x14) = 0;
      return uVar3;
    }
    if (param_2 == 0) {
      return 0;
    }
    *(undefined4 *)(param_1 + 0x1c) = 0x18;
  }
  return 0;
}

