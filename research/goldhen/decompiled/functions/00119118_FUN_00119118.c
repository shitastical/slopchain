// FUN_00119118 @ 00119118
// undefined FUN_00119118()


float FUN_00119118(int *param_1,char param_2)

{
  float fVar1;
  
  fVar1 = 0.0;
  if (param_2 != '\0') {
    fVar1 = (float)*param_1 * DAT_001856cc + DAT_00189744;
    *param_1 = *param_1 + 1;
  }
  return fVar1;
}

