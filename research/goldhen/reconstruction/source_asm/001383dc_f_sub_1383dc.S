/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1383dc, "ax"
    .globl f_sub_1383dc
f_sub_1383dc:
    .globl a_1383dc
a_1383dc:
    endbr64
a_1383e0:
    test rdi, rdi
a_1383e3:
    .byte 0x74
    .byte (a_138431 - . - 1) & 0xff
a_1383e5:
    push rbp
a_1383e6:
    mov rax, qword ptr [rdi]
a_1383e9:
    mov rbp, rdi
a_1383ec:
    test rax, rax
a_1383ef:
    .byte 0x74
    .byte (a_13842d - . - 1) & 0xff
a_1383f1:
    mov rdi, qword ptr [rax]
a_1383f4:
    test rdi, rdi
a_1383f7:
    .byte 0x74
    .byte (a_13842d - . - 1) & 0xff
a_1383f9:
    call qword ptr [rip + d_18a4a0]
a_1383ff:
    test rax, rax
a_138402:
    mov rdi, rax
a_138405:
    .byte 0x74
    .byte (a_13842d - . - 1) & 0xff
a_138407:
    call qword ptr [rip + d_18a490]
a_13840d:
    test rax, rax
a_138410:
    mov rsi, rax
a_138413:
    .byte 0x74
    .byte (a_13842d - . - 1) & 0xff
a_138415:
    mov rdi, qword ptr [rip + d_18a9d0]
a_13841c:
    call qword ptr [rip + d_18a4c8]
a_138422:
    test rax, rax
a_138425:
    .byte 0x74
    .byte (a_13842d - . - 1) & 0xff
a_138427:
    mov rdi, rbp
a_13842a:
    pop rbp
a_13842b:
    jmp rax
a_13842d:
    xor eax, eax
a_13842f:
    pop rbp
a_138430:
    ret
a_138431:
    xor eax, eax
a_138433:
    ret
