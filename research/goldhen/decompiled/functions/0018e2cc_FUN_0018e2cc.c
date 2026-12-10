// FUN_0018e2cc @ 0018e2cc
// undefined FUN_0018e2cc()


void FUN_0018e2cc(long param_1)

{
  undefined8 uVar1;
  
  if (DAT_00193d58 == 0) {
    uVar1 = (*(code *)0xf98944217b8b4400)(s_200_SELF_decryption_enabled__00193464);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_200_SELF_decryption_enabled__00193464,uVar1,0x20000);
    DAT_00193d58 = 1;
    return;
  }
  uVar1 = (*(code *)0xf98944217b8b4400)(s_200_SELF_decryption_disabled__00193484);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_200_SELF_decryption_disabled__00193484,uVar1,0x20000);
  DAT_00193d58 = 0;
  return;
}

