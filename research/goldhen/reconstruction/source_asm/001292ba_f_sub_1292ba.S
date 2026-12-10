/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1292ba, "ax"
    .globl f_sub_1292ba
f_sub_1292ba:
    .globl a_1292ba
a_1292ba:
    endbr64
a_1292be:
    push r12
a_1292c0:
    push rbx
a_1292c1:
    push rcx
a_1292c2:
    mov r12, qword ptr [rdi + 0x10]
a_1292c6:
    mov rbx, rsi
a_1292c9:
    test r12, r12
a_1292cc:
    .byte 0x74
    .byte (a_1292eb - . - 1) & 0xff
a_1292ce:
    mov rdi, qword ptr [r12 + 8]
a_1292d3:
    test rdi, rdi
a_1292d6:
    .byte 0x75
    .byte (a_1292de - . - 1) & 0xff
a_1292d8:
    mov r12, qword ptr [r12]
a_1292dc:
    .byte 0xeb
    .byte (a_1292c9 - . - 1) & 0xff
a_1292de:
    mov rsi, rbx
a_1292e1:
    call qword ptr [rip + d_18a638]
a_1292e7:
    test eax, eax
a_1292e9:
    .byte 0x75
    .byte (a_1292d8 - . - 1) & 0xff
a_1292eb:
    pop rdx
a_1292ec:
    mov rax, r12
a_1292ef:
    pop rbx
a_1292f0:
    pop r12
a_1292f2:
    ret
