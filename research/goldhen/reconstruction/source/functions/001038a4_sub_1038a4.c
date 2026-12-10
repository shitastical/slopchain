/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1038a4
 * address:    0x1038a4
 * size:       193 bytes, 48 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1038a4 @ 001038a4
// undefined sub_1038a4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1038a4(int param_1)

{
  undefined2 uVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStack_240 [6];
  undefined8 uStack_228;
  undefined4 local_220 [14];
  undefined1 local_1e8 [384];
  long local_68;
  undefined1 *local_20;
  
  bVar5 = 0;
  local_20 = &stack0x00000008;
  if (param_1 == 0) {
    if (_DAT_0019c680 != 0) {
      puVar3 = (undefined4 *)&DAT_0019c6a0;
      puVar4 = auStack_240;
      for (lVar2 = 8; lVar2 != 0; lVar2 = lVar2 + -1) {
        *puVar4 = *puVar3;
        puVar3 = puVar3 + 1;
        puVar4 = puVar4 + 1;
      }
      sub_105e89();
      _DAT_0019c680 = 0;
    }
  }
  else if (_DAT_0019c680 == 0) {
    uStack_228 = 0x1038db;
    uVar1 = install_sub_113620();
    uStack_228 = 0x1038f1;
    goldhen_offsets_dispatch(local_1e8,uVar1);
    uStack_228 = 0x1038f8;
    lVar2 = install_sub_113604();
    uStack_228 = 0x10390e;
    sub_105d9a(local_220,lVar2 + local_68,&LAB_0010389f);
    puVar3 = local_220;
    puVar4 = (undefined4 *)&DAT_0019c6a0;
    for (lVar2 = 8; lVar2 != 0; lVar2 = lVar2 + -1) {
      *puVar4 = *puVar3;
      puVar3 = puVar3 + (ulong)bVar5 * -2 + 1;
      puVar4 = puVar4 + (ulong)bVar5 * -2 + 1;
    }
    _DAT_0019c680 = 1;
  }
  return;
}

