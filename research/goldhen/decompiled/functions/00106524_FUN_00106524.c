// FUN_00106524 @ 00106524
// undefined FUN_00106524()


undefined4 * FUN_00106524(undefined4 *param_1,ushort param_2)

{
  long lVar1;
  undefined4 *puVar2;
  
  if ((param_2 & 0xfffd) == 0x1f9) {
    FUN_0010c6ad();
  }
  else if (param_2 == 0x29f) {
    FUN_0010ccad();
  }
  else if (param_2 == 0x2a0) {
    FUN_0010d2cd();
  }
  else if ((ushort)(param_2 - 700) < 3) {
    FUN_0010d8ed();
  }
  else if (param_2 == 0x2ee) {
    FUN_0010df14();
  }
  else if (param_2 == 0x2ef) {
    FUN_0010e558();
  }
  else if (param_2 == 0x2f3) {
    FUN_0010eb9c();
  }
  else if (param_2 == 800) {
    FUN_0010f1c3();
  }
  else if (param_2 == 0x321) {
    FUN_0010f7e4();
  }
  else if (param_2 == 0x323) {
    FUN_0010fe22();
  }
  else if (param_2 == 0x352) {
    FUN_00110460();
  }
  else if (param_2 == 0x354) {
    FUN_00110a9e();
  }
  else if (param_2 == 900) {
    FUN_001110dc();
  }
  else if (param_2 == 0x387) {
    FUN_001116fd();
  }
  else if (param_2 == 0x388) {
    FUN_00111d3b();
  }
  else if (param_2 == 0x3b6) {
    FUN_00112379();
  }
  else if (param_2 == 0x3b7) {
    FUN_001129b1();
  }
  else if (param_2 == 0x3c0) {
    FUN_00112fe9();
  }
  else if (param_2 == 1000) {
    FUN_001069ab();
  }
  else if (param_2 == 0x3e9) {
    FUN_00106fc6();
  }
  else if (param_2 == 0x41a) {
    FUN_001075e1();
  }
  else if ((ushort)(param_2 - 0x42e) < 2) {
    FUN_00107c13();
  }
  else if (param_2 == 0x44c) {
    FUN_00108245();
  }
  else if (param_2 == 0x44e) {
    FUN_0010887d();
  }
  else if ((param_2 - 0x47e & 0xfffd) == 0) {
    FUN_00108eb5();
  }
  else if ((param_2 & 0xfffd) == 0x4b0) {
    FUN_001094ed();
  }
  else if ((param_2 - 0x4e2 & 0xfffd) == 0) {
    FUN_00109b25();
  }
  else if (param_2 == 0x514) {
    FUN_0010a15d();
  }
  else if ((param_2 - 0x516 & 0xfffd) == 0) {
    FUN_0010a795();
  }
  else if (param_2 == 0x546) {
    FUN_0010adcd();
  }
  else if (param_2 == 0x548) {
    FUN_0010b405();
  }
  else if (param_2 == 0x578) {
    FUN_0010ba3d();
  }
  else if (param_2 == 0x57a) {
    FUN_0010c075();
  }
  else {
    puVar2 = param_1;
    for (lVar1 = 0x4d; lVar1 != 0; lVar1 = lVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
    }
  }
  return param_1;
}

