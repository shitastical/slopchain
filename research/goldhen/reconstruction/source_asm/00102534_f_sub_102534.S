/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_102534, "ax"
    .globl f_sub_102534
f_sub_102534:
    .globl a_102534
a_102534:
    endbr64
a_102538:
    lea r10, [rsp + 8]
a_10253d:
    and rsp, 0xffffffffffffffe0
a_102541:
    push qword ptr [r10 - 8]
a_102545:
    push rbp
a_102546:
    mov rbp, rsp
a_102549:
    push r12
a_10254b:
    push r10
a_10254d:
    sub rsp, 0x200
a_102554:
    test edi, edi
a_102556:
    mov eax, dword ptr [rip + 0x9a0e4]
a_10255c:
    .byte 0x74
    .byte (a_1025be - . - 1) & 0xff
a_10255e:
    test eax, eax
a_102560:
    .byte 0x0f, 0x85
    .long a_1025ea - . - 4
a_102566:
    call a_113620
a_10256b:
    lea rdi, [rbp - 0x1d8]
a_102572:
    lea r12, [rbp - 0x210]
a_102579:
    movzx esi, ax
a_10257c:
    call a_105ffe
a_102581:
    xor eax, eax
a_102583:
    call a_113604
a_102588:
    add rax, qword ptr [rbp - 0x90]
a_10258f:
    mov rdi, r12
a_102592:
    lea rdx, [rip + d_102513]
a_102599:
    mov rsi, rax
a_10259c:
    call a_105d9a
a_1025a1:
    lea rdi, [rip + 0x9a0b8]
a_1025a8:
    mov ecx, 8
a_1025ad:
    mov rsi, r12
a_1025b0:
    .byte 0xf3, 0xa5
a_1025b2:
    mov dword ptr [rip + 0x9a084], 1
a_1025bc:
    .byte 0xeb
    .byte (a_1025ea - . - 1) & 0xff
a_1025be:
    test eax, eax
a_1025c0:
    .byte 0x74
    .byte (a_1025ea - . - 1) & 0xff
a_1025c2:
    sub rsp, 0x20
a_1025c6:
    lea rsi, [rip + 0x9a093]
a_1025cd:
    mov rdi, rsp
a_1025d0:
    mov ecx, 8
a_1025d5:
    .byte 0xf3, 0xa5
a_1025d7:
    call a_105e89
a_1025dc:
    mov dword ptr [rip + 0x9a05a], 0
a_1025e6:
    add rsp, 0x20
a_1025ea:
    lea rsp, [rbp - 0x10]
a_1025ee:
    pop r10
a_1025f0:
    pop r12
a_1025f2:
    pop rbp
a_1025f3:
    lea rsp, [r10 - 8]
a_1025f7:
    ret
