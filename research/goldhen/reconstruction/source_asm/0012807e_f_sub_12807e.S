/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12807e, "ax"
    .globl f_sub_12807e
f_sub_12807e:
    .globl a_12807e
a_12807e:
    endbr64
a_128082:
    test rdi, rdi
a_128085:
    .byte 0x74
    .byte (a_1280d1 - . - 1) & 0xff
a_128087:
    test rsi, rsi
a_12808a:
    push r12
a_12808c:
    mov r12, rsi
a_12808f:
    push rbp
a_128090:
    push rbx
a_128091:
    .byte 0x75
    .byte (a_128097 - . - 1) & 0xff
a_128093:
    xor eax, eax
a_128095:
    .byte 0xeb
    .byte (a_1280cc - . - 1) & 0xff
a_128097:
    mov rbx, rdi
a_12809a:
    call qword ptr [rip + d_18a628]
a_1280a0:
    mov rdi, r12
a_1280a3:
    mov rbp, rax
a_1280a6:
    call qword ptr [rip + d_18a628]
a_1280ac:
    cmp rbp, rax
a_1280af:
    mov rdx, rax
a_1280b2:
    .byte 0x72
    .byte (a_128093 - . - 1) & 0xff
a_1280b4:
    sub rbp, rax
a_1280b7:
    mov rsi, r12
a_1280ba:
    lea rdi, [rbx + rbp]
a_1280be:
    call qword ptr [rip + d_18a630]
a_1280c4:
    test eax, eax
a_1280c6:
    sete al
a_1280c9:
    movzx eax, al
a_1280cc:
    pop rbx
a_1280cd:
    pop rbp
a_1280ce:
    pop r12
a_1280d0:
    ret
a_1280d1:
    xor eax, eax
a_1280d3:
    ret
