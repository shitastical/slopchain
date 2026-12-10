// FUN_0018dd84 @ 0018dd84
// undefined FUN_0018dd84()


void FUN_0018dd84(long param_1)

{
  long lVar1;
  undefined8 uVar2;
  char *pcVar3;
  
  if (*(long *)(param_1 + 0x538) == 0) {
    pcVar3 = s_501_Syntax_error_in_arguments__00193334;
  }
  else {
    lVar1 = (*(code *)0xb8f88041f8e08341)(*(long *)(param_1 + 0x538),&DAT_00192fc5);
    if (lVar1 == *(long *)(param_1 + 0x538)) {
      uVar2 = (*(code *)0x88cd8941c8894108)(lVar1,0x20);
      FUN_0018db34(param_1,uVar2);
      return;
    }
    pcVar3 = s_504_Command_not_implemented_for_t_0019338c;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

