/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1148b4
 * address:    0x1148b4
 * size:       746 bytes, 165 instructions, 62 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1148b4 @ 001148b4
// undefined sub_1148b4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1148b4(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  char *pcVar1;
  undefined8 *puVar2;
  ulong uVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  byte bVar6;
  
  for (bVar6 = 0; bVar6 < (byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32]; bVar6 = bVar6 + 1
      ) {
    uVar3 = (ulong)bVar6;
    if (*(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x22) !=
        (undefined8 *)0x0) {
      for (puVar2 = (undefined8 *)
                    **(undefined8 **)
                      (s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x22);
          puVar2 != (undefined8 *)0x0; puVar2 = (undefined8 *)*puVar2) {
        if ((undefined8 *)puVar2[6] != (undefined8 *)0x0) {
          for (puVar5 = *(undefined8 **)puVar2[6]; puVar5 != (undefined8 *)0x0;
              puVar5 = (undefined8 *)*puVar5) {
            if (puVar5[5] != 0) {
              (*ram0x0018a690)();
              puVar5[5] = 0;
            }
            if (puVar5[7] != 0) {
              (*ram0x0018a690)();
              puVar5[7] = 0;
            }
          }
          puVar5 = (undefined8 *)puVar2[6];
          if (puVar5 != (undefined8 *)0x0) {
            puVar4 = (undefined8 *)*puVar5;
            while (puVar4 != (undefined8 *)0x0) {
              puVar4 = (undefined8 *)*puVar4;
              sub_11c095();
            }
            sub_11c095(puVar5);
          }
          puVar2[6] = 0;
        }
        if (puVar2[2] != 0) {
          (*ram0x0018a690)();
          puVar2[2] = 0;
        }
        if (puVar2[3] != 0) {
          (*ram0x0018a690)();
          puVar2[3] = 0;
        }
        if (puVar2[4] != 0) {
          (*ram0x0018a690)();
          puVar2[4] = 0;
        }
      }
      puVar2 = *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x22);
      if (puVar2 != (undefined8 *)0x0) {
        puVar5 = (undefined8 *)*puVar2;
        while (puVar5 != (undefined8 *)0x0) {
          puVar5 = (undefined8 *)*puVar5;
          sub_11c095();
        }
        sub_11c095(puVar2);
      }
      pcVar1 = s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x22;
      pcVar1[0] = '\0';
      pcVar1[1] = '\0';
      pcVar1[2] = '\0';
      pcVar1[3] = '\0';
      pcVar1[4] = '\0';
      pcVar1[5] = '\0';
      pcVar1[6] = '\0';
      pcVar1[7] = '\0';
    }
    if (*(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x2a) !=
        (undefined8 *)0x0) {
      for (puVar2 = (undefined8 *)
                    **(undefined8 **)
                      (s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x2a);
          puVar2 != (undefined8 *)0x0; puVar2 = (undefined8 *)*puVar2) {
        if (puVar2[2] != 0) {
          (*ram0x0018a690)();
          puVar2[2] = 0;
        }
      }
      puVar2 = *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x2a);
      if (puVar2 != (undefined8 *)0x0) {
        puVar5 = (undefined8 *)*puVar2;
        while (puVar5 != (undefined8 *)0x0) {
          puVar5 = (undefined8 *)*puVar5;
          sub_11c095();
        }
        sub_11c095(puVar2);
      }
      pcVar1 = s__text__ZN4Mono16Get_Static_Field_00189e06 + uVar3 * 0xa0 + 0x2a;
      pcVar1[0] = '\0';
      pcVar1[1] = '\0';
      pcVar1[2] = '\0';
      pcVar1[3] = '\0';
      pcVar1[4] = '\0';
      pcVar1[5] = '\0';
      pcVar1[6] = '\0';
      pcVar1[7] = '\0';
    }
  }
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = '\0';
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] = '\0';
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] = '\0';
  if (ram0x00189d70 != 0) {
    (*ram0x0018a690)();
    ram0x00189d70 = 0;
  }
  if (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI9CheatItem_00189d73[5] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[6] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[7] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[8] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[9] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[10] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0xb] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0xc] = '\0';
  }
  if (s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ != 0) {
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x25] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x26] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x27] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x28] = '\0';
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x1d] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x1e] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x1f] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x20] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x21] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x22] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x23] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0x24] = '\0';
  }
  if (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI9CheatItem_00189d73[5] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[6] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[7] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[8] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[9] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[10] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0xb] = '\0';
    s__text__ZN10LinkedListI9CheatItem_00189d73[0xc] = '\0';
  }
  if (s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI11CheatOff_00189d46[2] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[3] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[4] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[5] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[6] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[7] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[8] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[9] = '\0';
  }
  if (s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI11CheatOff_00189d46[10] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0xb] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0xc] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0xd] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0xe] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0xf] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x10] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x11] = '\0';
  }
  if (s__text__ZN10LinkedListI11CheatOff_00189d46._18_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x12] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x13] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x14] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x15] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x16] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x17] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x18] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x19] = '\0';
  }
  if (s__text__ZN10LinkedListI11CheatOff_00189d46._26_8_ != 0) {
    (*ram0x0018a690)();
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1a] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1b] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1c] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1d] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1e] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x1f] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x20] = '\0';
    s__text__ZN10LinkedListI11CheatOff_00189d46[0x21] = '\0';
  }
  return param_3;
}

