/*
 * GoldHEN 2.4b18.14 reconstruction -- lib
 * address:    0x104fd1
 * size:       216 bytes, 59 instructions, 11 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/system/common/lib/' is referenced only from this function)
 * evidence:   /system/common/lib/
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// lib @ 00104fd1
// undefined lib()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 lib(long param_1,undefined8 param_2)

{
  code *pcVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 *puVar5;
  undefined1 auStack_428 [1032];
  
  if ((param_1 != 0) && (*(undefined8 **)(param_1 + 0x340) != (undefined8 *)0x0)) {
    puVar5 = (undefined8 *)**(undefined8 **)(param_1 + 0x340);
    do {
      if (puVar5 == (undefined8 *)0x0) {
        return 0;
      }
      uVar3 = sub_105f0c(puVar5[1]);
      lVar4 = (*_DAT_0019c8b0)(uVar3,param_2);
      pcVar1 = _DAT_0019c898;
      if (lVar4 != 0) {
        uVar3 = (*_DAT_0019c950)(s__system_common_lib__0019af30);
        iVar2 = (*pcVar1)(puVar5[1],s__system_common_lib__0019af30,uVar3);
        if (iVar2 != 0) {
          (*_DAT_0019c880)(auStack_428,&DAT_0019af44,s__system_common_lib__0019af30,param_2);
          pcVar1 = _DAT_0019c970;
          lVar4 = (*_DAT_0019c950)(auStack_428);
          (*pcVar1)(puVar5[1],auStack_428,lVar4 + 1);
          return 1;
        }
      }
      puVar5 = (undefined8 *)*puVar5;
    } while( true );
  }
  return 1;
}

