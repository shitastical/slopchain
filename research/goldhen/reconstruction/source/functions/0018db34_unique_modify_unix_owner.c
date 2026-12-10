/*
 * GoldHEN 2.4b18.14 reconstruction -- unique_modify_unix_owner
 * address:    0x18db34
 * size:       583 bytes, 136 instructions, 24 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('type;' is referenced only from this function)
 * evidence:   type; | size; | unique;
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// unique_modify_unix_owner @ 0018db34
// undefined unique_modify_unix_owner()


void unique_modify_unix_owner(long param_1,long param_2)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined1 local_a28 [1280];
  undefined1 local_528 [1280];
  
  *(undefined8 *)(param_1 + 0xd50) = 0;
  *(undefined8 *)(param_1 + 0xd58) = 0;
  *(undefined8 *)(param_1 + 0xd60) = 0;
  *(undefined4 *)(param_1 + 0xd68) = 0;
  local_a28[0] = 0;
  if ((param_2 != 0) && (lVar2 = param_2 + 1, *(char *)(param_2 + 1) != '\0')) {
    lVar1 = sub_18da74(lVar2,s_type__001930fe);
    if (lVar1 != 0) {
      *(undefined4 *)(param_1 + 0xd58) = 1;
      (*(code *)0xca894140000000c8)(local_a28,s_type__001930fe);
    }
    if (*(char *)(param_2 + 1) != '\0') {
      lVar1 = sub_18da74(lVar2,s_size__00193104);
      if (lVar1 != 0) {
        *(undefined4 *)(param_1 + 0xd54) = 1;
        (*(code *)0xca894140000000c8)(local_a28,s_size__00193104);
      }
      if (*(char *)(param_2 + 1) != '\0') {
        lVar1 = sub_18da74(lVar2,s_unique__0019310a);
        if (lVar1 != 0) {
          *(undefined4 *)(param_1 + 0xd5c) = 1;
          (*(code *)0xca894140000000c8)(local_a28,s_unique__0019310a);
        }
        if (*(char *)(param_2 + 1) != '\0') {
          lVar1 = sub_18da74(lVar2,s_modify__00193112);
          if (lVar1 != 0) {
            *(undefined4 *)(param_1 + 0xd50) = 1;
            (*(code *)0xca894140000000c8)(local_a28,s_modify__00193112);
          }
          if (*(char *)(param_2 + 1) != '\0') {
            lVar1 = sub_18da74(lVar2,s_unix_owner__0019311a);
            if (lVar1 != 0) {
              *(undefined4 *)(param_1 + 0xd68) = 1;
              (*(code *)0xca894140000000c8)(local_a28,s_unix_owner__0019311a);
            }
            if (*(char *)(param_2 + 1) != '\0') {
              lVar1 = sub_18da74(lVar2,s_unix_group__00193126);
              if (lVar1 != 0) {
                *(undefined4 *)(param_1 + 0xd60) = 1;
                (*(code *)0xca894140000000c8)(local_a28,s_unix_group__00193126);
              }
              if ((*(char *)(param_2 + 1) != '\0') &&
                 (lVar2 = sub_18da74(lVar2,s_unix_mode__00193132), lVar2 != 0)) {
                *(undefined4 *)(param_1 + 0xd64) = 1;
                (*(code *)0xca894140000000c8)(local_a28,s_unix_mode__00193132);
              }
            }
          }
        }
      }
    }
  }
  (*(code *)0x75d3854de3d349cb)(local_528,0x4ff,s_200_MLST_OPTS__s_0019313d,local_a28);
  uVar3 = (*(code *)0xf98944217b8b4400)(local_528);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),local_528,uVar3,0x20000);
  return;
}

