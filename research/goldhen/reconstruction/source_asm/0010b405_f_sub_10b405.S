/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10b405, "ax"
    .globl f_sub_10b405
f_sub_10b405:
    .globl a_10b405
a_10b405:
    endbr64
a_10b409:
    movabs rdx, 0x2e0510000001c0
a_10b413:
    movabs rcx, 0x97e000009520
a_10b41d:
    movabs rsi, 0x2bd5a0000096e0
a_10b427:
    mov qword ptr [rdi], rdx
a_10b42a:
    mov qword ptr [rdi + 8], rcx
a_10b42e:
    movabs rdx, 0x394ad0001fa260
a_10b438:
    mov qword ptr [rdi + 0x10], rsi
a_10b43c:
    movabs rcx, 0x36b2f000466290
a_10b446:
    movabs rsi, 0x4c6c000140330
a_10b450:
    mov rax, rdi
a_10b453:
    mov qword ptr [rdi + 0x18], rdx
a_10b457:
    movabs rdx, 0x2f7870003a25a0
a_10b461:
    mov qword ptr [rdi + 0x20], rcx
a_10b465:
    movabs rcx, 0x2f78c0002f7eb0
a_10b46f:
    mov qword ptr [rdi + 0x28], rsi
a_10b473:
    movabs rdi, 0xa3a00000a3840
a_10b47d:
    movabs rsi, 0x2fc6d0002fa370
a_10b487:
    mov qword ptr [rax + 0x30], rdi
a_10b48b:
    mov qword ptr [rax + 0x38], rdx
a_10b48f:
    movabs rdi, 0x2f8a70002fa930
a_10b499:
    mov qword ptr [rax + 0x40], rcx
a_10b49d:
    movabs rdx, 0x2f7790002f7720
a_10b4a7:
    mov qword ptr [rax + 0x48], rsi
a_10b4ab:
    movabs rcx, 0x1e010000366760
a_10b4b5:
    movabs rsi, 0x224230001e01c0
a_10b4bf:
    mov qword ptr [rax + 0x50], rdi
a_10b4c3:
    mov qword ptr [rax + 0x58], rdx
a_10b4c7:
    movabs rdi, 0x2bdc400021cd70
a_10b4d1:
    mov qword ptr [rax + 0x60], rcx
a_10b4d5:
    movabs rdx, 0x3c6bc0002bd6a0
a_10b4df:
    mov qword ptr [rax + 0x68], rsi
a_10b4e3:
    movabs rcx, 0x2e0810003a8b00
a_10b4ed:
    movabs rsi, 0xf00a0002e0750
a_10b4f7:
    mov qword ptr [rax + 0x70], rdi
a_10b4fb:
    mov qword ptr [rax + 0x78], rdx
a_10b4ff:
    movabs rdi, 0x626fb0001f8e60
a_10b509:
    mov qword ptr [rax + 0x80], rcx
a_10b510:
    movabs rdx, 0x3415f00021bd20
a_10b51a:
    mov qword ptr [rax + 0x88], rsi
a_10b521:
    movabs rcx, 0x62b90000341820
a_10b52b:
    movabs rsi, 0x62b4d00062bc40
a_10b535:
    mov qword ptr [rax + 0x90], rdi
a_10b53c:
    mov qword ptr [rax + 0x98], rdx
a_10b543:
    movabs rdi, 0x6250100061c870
a_10b54d:
    mov qword ptr [rax + 0xa0], rcx
a_10b554:
    movabs rdx, 0x6401f00063d8e0
a_10b55e:
    mov qword ptr [rax + 0xa8], rsi
a_10b565:
    movabs rcx, 0x63e4700063d0a0
a_10b56f:
    movabs rsi, 0x3b363000630230
a_10b579:
    mov qword ptr [rax + 0xb0], rdi
a_10b580:
    mov qword ptr [rax + 0xb8], rdx
a_10b587:
    movabs rdi, 0x1d4700001d3990
a_10b591:
    mov qword ptr [rax + 0xc0], rcx
a_10b598:
    movabs rdx, 0x1d41e0001d45f0
a_10b5a2:
    mov qword ptr [rax + 0xc8], rsi
a_10b5a9:
    movabs rcx, 0x22d1f3000470240
a_10b5b3:
    movabs rsi, 0x638b80001da100
a_10b5bd:
    mov qword ptr [rax + 0xd0], rdi
a_10b5c4:
    mov qword ptr [rax + 0xd8], rdx
a_10b5cb:
    movabs rdi, 0x1520d0001a47f40
a_10b5d5:
    mov qword ptr [rax + 0xe0], rcx
a_10b5dc:
    movabs rdx, 0x111fa18022d1d50
a_10b5e6:
    mov qword ptr [rax + 0xe8], rsi
a_10b5ed:
    movabs rcx, 0x1b2853802136e90
a_10b5f7:
    movabs rsi, 0x26542c001102b70
a_10b601:
    mov qword ptr [rax + 0xf0], rdi
a_10b608:
    mov qword ptr [rax + 0xf8], rdx
a_10b60f:
    movabs rdi, 0x21d278c0153d6c8
a_10b619:
    mov qword ptr [rax + 0x100], rcx
a_10b620:
    movabs rdx, 0x26473500004d6d0
a_10b62a:
    mov qword ptr [rax + 0x108], rsi
a_10b631:
    movabs rcx, 0x26680400265c080
a_10b63b:
    movabs rsi, 0x266c00002668050
a_10b645:
    mov qword ptr [rax + 0x110], rdi
a_10b64c:
    mov qword ptr [rax + 0x118], rdx
a_10b653:
    mov qword ptr [rax + 0x120], rcx
a_10b65a:
    mov qword ptr [rax + 0x128], rsi
a_10b661:
    mov dword ptr [rax + 0x130], 0x266c808
a_10b66b:
    ret
