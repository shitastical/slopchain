/*
 * GoldHEN 2.4b18.14 reconstruction -- config_sub_138f0a
 * address:    0x138f0a
 * size:       128 bytes, 37 instructions, 7 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   config
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_sub_138f0a @ 00138f0a
// undefined config_sub_138f0a()


undefined8 config_sub_138f0a(long *param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  if (*param_1 == 0) {
    puVar2 = (undefined8 *)sub_11c085(0x18);
    *param_1 = (long)puVar2;
    puVar2[2] = param_2;
    *puVar2 = 0;
    puVar2[1] = 0;
  }
  else {
    if (*param_1 == param_1[1]) {
      puVar2 = (undefined8 *)sub_11c085(0x18);
      puVar1 = (undefined8 *)*param_1;
      param_1[1] = (long)puVar2;
      puVar2[2] = param_2;
      *puVar2 = 0;
      puVar2[1] = puVar1;
      *puVar1 = puVar2;
      return param_3;
    }
    puVar2 = (undefined8 *)sub_11c085(0x18);
    puVar1 = (undefined8 *)param_1[1];
    puVar2[2] = param_2;
    *puVar2 = 0;
    puVar2[1] = puVar1;
    *puVar1 = puVar2;
  }
  param_1[1] = (long)puVar2;
  return param_3;
}

