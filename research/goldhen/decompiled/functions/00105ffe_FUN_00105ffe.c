// FUN_00105ffe @ 00105ffe
// undefined FUN_00105ffe()


undefined4 * FUN_00105ffe(undefined4 *param_1,ushort param_2)

{
  long lVar1;
  undefined4 *puVar2;
  
  if ((param_2 & 0xfffd) == 0x1f9) {
    FUN_0010c92d();
  }
  else if (param_2 == 0x29f) {
    FUN_0010cf2d();
  }
  else if (param_2 == 0x2a0) {
    FUN_0010d54d();
  }
  else if ((ushort)(param_2 - 700) < 3) {
    FUN_0010db6d();
  }
  else if (param_2 == 0x2ee) {
    FUN_0010e194();
  }
  else if (param_2 == 0x2ef) {
    FUN_0010e7d8();
  }
  else if (param_2 == 0x2f3) {
    FUN_0010ee1c();
  }
  else if (param_2 == 800) {
    FUN_0010f443();
  }
  else if (param_2 == 0x321) {
    FUN_0010fa64();
  }
  else if (param_2 == 0x323) {
    FUN_001100a2();
  }
  else if (param_2 == 0x352) {
    FUN_001106e0();
  }
  else if (param_2 == 0x354) {
    FUN_00110d1e();
  }
  else if (param_2 == 900) {
    FUN_0011135c();
  }
  else if (param_2 == 0x387) {
    FUN_0011197d();
  }
  else if (param_2 == 0x388) {
    FUN_00111fbb();
  }
  else if (param_2 == 0x3b6) {
    FUN_001125f9();
  }
  else if (param_2 == 0x3b7) {
    FUN_00112c31();
  }
  else if (param_2 == 0x3c0) {
    FUN_00113269();
  }
  else if (param_2 == 1000) {
    FUN_00106c2b();
  }
  else if (param_2 == 0x3e9) {
    FUN_00107246();
  }
  else if (param_2 == 0x41a) {
    FUN_00107861();
  }
  else if ((ushort)(param_2 - 0x42e) < 2) {
    FUN_00107e93();
  }
  else if (param_2 == 0x44c) {
    FUN_001084c5();
  }
  else if (param_2 == 0x44e) {
    FUN_00108afd();
  }
  else if ((param_2 - 0x47e & 0xfffd) == 0) {
    FUN_00109135();
  }
  else if ((param_2 & 0xfffd) == 0x4b0) {
    FUN_0010976d();
  }
  else if ((param_2 - 0x4e2 & 0xfffd) == 0) {
    FUN_00109da5();
  }
  else if (param_2 == 0x514) {
    FUN_0010a3dd();
  }
  else if ((param_2 - 0x516 & 0xfffd) == 0) {
    FUN_0010aa15();
  }
  else if (param_2 == 0x546) {
    FUN_0010b04d();
  }
  else if (param_2 == 0x548) {
    FUN_0010b685();
  }
  else if (param_2 == 0x578) {
    FUN_0010bcbd();
  }
  else if (param_2 == 0x57a) {
    FUN_0010c2f5();
  }
  else {
    puVar2 = param_1;
    for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
    }
  }
  return param_1;
}

