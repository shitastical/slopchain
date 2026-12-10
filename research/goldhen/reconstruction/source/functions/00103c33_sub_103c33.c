/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_103c33
 * address:    0x103c33
 * size:       247 bytes, 66 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_103c33 @ 00103c33
// undefined sub_103c33()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
sub_103c33(long param_1,undefined8 param_2,long param_3,undefined8 param_4,long *param_5,
            int param_6)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 *in_GS_OFFSET;
  undefined8 local_78;
  long local_70;
  undefined8 *local_68;
  undefined4 local_60;
  undefined8 local_58;
  long local_50;
  undefined4 local_48;
  uint local_44;
  undefined8 local_40;
  
  uVar1 = *in_GS_OFFSET;
  uVar2 = 1;
  if (param_1 != 0) {
    if (param_3 == 0) {
      uVar2 = 0;
      if (param_5 != (long *)0x0) {
        *param_5 = 0;
      }
    }
    else {
      (*_DAT_0019c968)(&local_78,0,0x10);
      local_78 = param_4;
      local_70 = param_3;
      (*_DAT_0019c968)(&local_68,0,0x30);
      local_60 = 1;
      local_48 = 1;
      local_44 = (uint)(param_6 != 0);
      local_68 = &local_78;
      local_58 = param_2;
      local_50 = param_3;
      local_40 = uVar1;
      uVar2 = (*_DAT_0019c8d8)(param_1,&local_68);
      if (param_5 != (long *)0x0) {
        *param_5 = param_3 - local_50;
      }
    }
  }
  return uVar2;
}

