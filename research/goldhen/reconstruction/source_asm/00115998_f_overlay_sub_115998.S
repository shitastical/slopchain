/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115998, "ax"
    .globl f_overlay_sub_115998
f_overlay_sub_115998:
    .globl a_115998
a_115998:
    endbr64
a_11599c:
    push r12
a_11599e:
    push rbp
a_11599f:
    push rbx
a_1159a0:
    xor edx, edx
a_1159a2:
    sub rsp, 0x50
a_1159a6:
    lea r12, [rip + d_185048]
a_1159ad:
    mov rbp, rsp
a_1159b0:
    lea ebx, [rdx + 1]
a_1159b3:
    mov rsi, r12
a_1159b6:
    mov rdi, rbp
a_1159b9:
    xor eax, eax
a_1159bb:
    call qword ptr [rip + d_18a670]
a_1159c1:
    mov rdi, rbp
a_1159c4:
    call a_126694
a_1159c9:
    test rax, rax
a_1159cc:
    .byte 0x74
    .byte (a_1159e9 - . - 1) & 0xff
a_1159ce:
    mov rdi, rbp
a_1159d1:
    call a_127352
a_1159d6:
    mov rdi, qword ptr [rip + d_18a948]
a_1159dd:
    mov rsi, rbp
a_1159e0:
    call a_11bf08
a_1159e5:
    mov edx, ebx
a_1159e7:
    .byte 0xeb
    .byte (a_1159ad - . - 1) & 0xff
a_1159e9:
    add rsp, 0x50
a_1159ed:
    pop rbx
a_1159ee:
    pop rbp
a_1159ef:
    pop r12
a_1159f1:
    ret
