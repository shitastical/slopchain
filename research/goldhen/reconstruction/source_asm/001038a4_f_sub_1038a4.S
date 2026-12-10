/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1038a4, "ax"
    .globl f_sub_1038a4
f_sub_1038a4:
    .globl a_1038a4
a_1038a4:
    endbr64
a_1038a8:
    lea r10, [rsp + 8]
a_1038ad:
    and rsp, 0xffffffffffffffe0
a_1038b1:
    push qword ptr [r10 - 8]
a_1038b5:
    push rbp
a_1038b6:
    mov rbp, rsp
a_1038b9:
    push r12
a_1038bb:
    push r10
a_1038bd:
    sub rsp, 0x200
a_1038c4:
    test edi, edi
a_1038c6:
    mov eax, dword ptr [rip + 0x98db4]
a_1038cc:
    .byte 0x74
    .byte (a_10392b - . - 1) & 0xff
a_1038ce:
    test eax, eax
a_1038d0:
    .byte 0x0f, 0x85
    .long a_103957 - . - 4
a_1038d6:
    call a_113620
a_1038db:
    lea rdi, [rbp - 0x1d8]
a_1038e2:
    lea r12, [rbp - 0x210]
a_1038e9:
    movzx esi, ax
a_1038ec:
    call a_105ffe
a_1038f1:
    xor eax, eax
a_1038f3:
    call a_113604
a_1038f8:
    add rax, qword ptr [rbp - 0x58]
a_1038fc:
    mov rdi, r12
a_1038ff:
    lea rdx, [rip + d_10389f]
a_103906:
    mov rsi, rax
a_103909:
    call a_105d9a
a_10390e:
    lea rdi, [rip + 0x98d8b]
a_103915:
    mov ecx, 8
a_10391a:
    mov rsi, r12
a_10391d:
    .byte 0xf3, 0xa5
a_10391f:
    mov dword ptr [rip + 0x98d57], 1
a_103929:
    .byte 0xeb
    .byte (a_103957 - . - 1) & 0xff
a_10392b:
    test eax, eax
a_10392d:
    .byte 0x74
    .byte (a_103957 - . - 1) & 0xff
a_10392f:
    sub rsp, 0x20
a_103933:
    lea rsi, [rip + 0x98d66]
a_10393a:
    mov rdi, rsp
a_10393d:
    mov ecx, 8
a_103942:
    .byte 0xf3, 0xa5
a_103944:
    call a_105e89
a_103949:
    mov dword ptr [rip + 0x98d2d], 0
a_103953:
    add rsp, 0x20
a_103957:
    lea rsp, [rbp - 0x10]
a_10395b:
    pop r10
a_10395d:
    pop r12
a_10395f:
    pop rbp
a_103960:
    lea rsp, [r10 - 8]
a_103964:
    ret
