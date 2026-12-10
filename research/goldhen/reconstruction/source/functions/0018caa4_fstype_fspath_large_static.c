/*
 * GoldHEN 2.4b18.14 reconstruction -- fstype_fspath_large_static
 * address:    0x18caa4
 * size:       361 bytes, 85 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('fstype' is referenced only from this function)
 * evidence:   fstype | fspath | large
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// fstype_fspath_large_static @ 0018caa4
// undefined fstype_fspath_large_static()


void fstype_fspath_large_static(undefined8 param_1,undefined8 param_2,undefined8 param_3,long param_4,
                 undefined4 param_5)

{
  undefined4 local_44;
  undefined8 local_40 [2];
  
  local_40[0] = 0;
  local_44 = 0;
  sub_18c994(local_40,&local_44,s_fstype_00192e89,param_3,0xffffffffffffffff);
  sub_18c994(local_40,&local_44,s_fspath_00192e90,param_2,0xffffffffffffffff);
  sub_18c994(local_40,&local_44,&DAT_00192e97,param_1,0xffffffffffffffff);
  sub_18c994(local_40,&local_44,s_large_00192ea0,&DAT_00192e9c,0xffffffffffffffff);
  sub_18c994(local_40,&local_44,s_timezone_00192ead,s_static_00192ea6,0xffffffffffffffff);
  sub_18c994(local_40,&local_44,s_async_00192eb6,s_257___s__created__001931fa + 0x13,
               0xffffffffffffffff);
  sub_18c994(local_40,&local_44,s_ignoreacl_00192ebc,s_257___s__created__001931fa + 0x13,
               0xffffffffffffffff);
  if (param_4 != 0) {
    sub_18c994(local_40,&local_44,s_dirmask_00192ec6,param_4,0xffffffffffffffff);
    sub_18c994(local_40,&local_44,s_dirmask_00192ec6 + 3,param_4,0xffffffffffffffff);
  }
  sub_18c890(local_40[0],local_44,param_5);
  return;
}

