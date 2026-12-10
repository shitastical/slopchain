/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c194, "ax"
    .globl f_self
f_self:
    .globl a_18c194
a_18c194:
    endbr64
a_18c198:
    push rbp
a_18c199:
    lea rsi, [rip + d_193850]
a_18c1a0:
    mov rbp, rdi
a_18c1a3:
    call a_18c934
a_18c1a8:
    test eax, eax
a_18c1aa:
    .byte 0x74
    .byte (a_18c1b4 - . - 1) & 0xff
a_18c1ac:
    mov eax, 1
a_18c1b1:
    pop rbp
a_18c1b2:
    ret
    .byte 0x90
a_18c1b4:
    lea rsi, [rip + d_192e74]
a_18c1bb:
    mov rdi, rbp
a_18c1be:
    call a_18c934
a_18c1c3:
    test eax, eax
a_18c1c5:
    .byte 0x75
    .byte (a_18c1ac - . - 1) & 0xff
a_18c1c7:
    lea rsi, [rip + d_192e79]
a_18c1ce:
    mov rdi, rbp
a_18c1d1:
    call a_18c934
a_18c1d6:
    test eax, eax
a_18c1d8:
    .byte 0x75
    .byte (a_18c1ac - . - 1) & 0xff
a_18c1da:
    lea rsi, [rip + d_192e7f]
a_18c1e1:
    mov rdi, rbp
a_18c1e4:
    call a_18c934
a_18c1e9:
    test eax, eax
a_18c1eb:
    .byte 0x75
    .byte (a_18c1ac - . - 1) & 0xff
a_18c1ed:
    mov rdi, rbp
a_18c1f0:
    lea rsi, [rip + d_192e84]
a_18c1f7:
    call a_18c934
a_18c1fc:
    pop rbp
a_18c1fd:
    test eax, eax
a_18c1ff:
    setne al
a_18c202:
    movzx eax, al
a_18c205:
    ret
