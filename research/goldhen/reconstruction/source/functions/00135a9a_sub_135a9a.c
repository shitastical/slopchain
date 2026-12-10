/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135a9a
 * address:    0x135a9a
 * size:       245 bytes, 77 instructions, 25 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135a9a @ 00135a9a
// undefined sub_135a9a()


undefined8 sub_135a9a(ulong *param_1,uint param_2)

{
  ulong uVar1;
  int iVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  uint local_484;
  undefined1 local_480 [80];
  undefined1 local_430 [1040];
  
  if (param_1 == (ulong *)0x0) {
    return 0;
  }
  uVar1 = param_1[0xd];
  if ((((uVar1 == 0) || (param_1[5] == 0)) || (param_1[6] == 0)) || (param_1[9] == 0)) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if (*(int *)(uVar1 + 100) == 0) {
    if (0xffff < (uint)param_1[2]) goto LAB_00135af0;
    bVar4 = *param_1 < 0xffffffff;
    bVar5 = *param_1 == 0xffffffff;
  }
  else {
    bVar4 = *(ulong *)(uVar1 + 8) < 0xfffffffe;
    bVar5 = *(ulong *)(uVar1 + 8) == 0xfffffffe;
  }
  if (bVar4 || bVar5) {
    uVar3 = 0;
    do {
      if ((uint)param_1[2] <= uVar3) {
        return 1;
      }
      if ((param_2 & 0x1000) != 0) {
        iVar2 = sub_134588(param_1,uVar3,local_480);
        if (iVar2 == 0) {
          return 0;
        }
        iVar2 = sub_131239(param_1,local_430,0,0,&local_484);
        if (iVar2 == 0) {
          return 0;
        }
        if (local_484 != uVar3) {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x1e;
          return 0;
        }
      }
      iVar2 = sub_1351a6(param_1,uVar3,param_2);
      if (iVar2 == 0) {
        return 0;
      }
      uVar3 = uVar3 + 1;
    } while( true );
  }
LAB_00135af0:
  *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
  return 0;
}

