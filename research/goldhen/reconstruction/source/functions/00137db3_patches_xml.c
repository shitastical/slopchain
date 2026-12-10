/*
 * GoldHEN 2.4b18.14 reconstruction -- patches_xml
 * address:    0x137db3
 * size:       147 bytes, 37 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('patches/xml/' is referenced only from this function)
 * evidence:   patches/xml/
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// patches_xml @ 00137db3
// undefined patches_xml()


undefined4
patches_xml(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5,undefined4 param_6)

{
  undefined4 uVar1;
  int iVar2;
  long lVar3;
  undefined4 *puVar4;
  char *local_58;
  undefined1 *local_50;
  undefined4 local_48 [2];
  char *local_40;
  undefined1 local_37;
  undefined8 local_30;
  undefined4 local_28;
  undefined1 local_24;
  undefined4 local_20;
  
  local_50 = (undefined1 *)&local_58;
  local_58 = s__user_data_GoldHEN_patches_xml___00185763 + 0x21;
  puVar4 = local_48;
  for (lVar3 = 0xc; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  local_48[0] = 1;
  local_40 = s_patches_xml__0018914d;
  local_20 = 1;
  local_37 = 1;
  local_24 = 1;
  local_30 = param_5;
  local_28 = param_6;
  uVar1 = sub_136100(param_1,param_2,param_3,param_4,&local_50);
  iVar2 = sub_1309f9(param_1);
  if (iVar2 == 0) {
    uVar1 = 0xffffffe7;
  }
  return uVar1;
}

