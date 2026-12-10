/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125ca2, "ax"
    .globl f_sub_125ca2
f_sub_125ca2:
a_125ca2:
    endbr64
a_125ca6:
    push rbp
a_125ca7:
    mov rbp, qword ptr [rip + 0xbf0d2]
a_125cae:
    test rbp, rbp
a_125cb1:
    .byte 0x74
    .byte (a_125cc3 - . - 1) & 0xff
a_125cb3:
    mov rdi, rbp
a_125cb6:
    call a_118f40
a_125cbb:
    mov rdi, rbp
a_125cbe:
    call a_11c095
a_125cc3:
    mov rbp, qword ptr [rip + 0xbf0ae]
a_125cca:
    test rbp, rbp
a_125ccd:
    .byte 0x74
    .byte (a_125cdf - . - 1) & 0xff
a_125ccf:
    mov rdi, rbp
a_125cd2:
    call a_118f40
a_125cd7:
    mov rdi, rbp
a_125cda:
    call a_11c095
a_125cdf:
    mov rbp, qword ptr [rip + 0xbf08a]
a_125ce6:
    test rbp, rbp
a_125ce9:
    .byte 0x74
    .byte (a_125cfb - . - 1) & 0xff
a_125ceb:
    mov rdi, rbp
a_125cee:
    call a_118f40
a_125cf3:
    mov rdi, rbp
a_125cf6:
    call a_11c095
a_125cfb:
    mov rbp, qword ptr [rip + 0xbf066]
a_125d02:
    test rbp, rbp
a_125d05:
    .byte 0x74
    .byte (a_125d17 - . - 1) & 0xff
a_125d07:
    mov rdi, rbp
a_125d0a:
    call a_118f40
a_125d0f:
    mov rdi, rbp
a_125d12:
    call a_11c095
a_125d17:
    mov rbp, qword ptr [rip + 0xbf042]
a_125d1e:
    test rbp, rbp
a_125d21:
    .byte 0x74
    .byte (a_125d33 - . - 1) & 0xff
a_125d23:
    mov rdi, rbp
a_125d26:
    call a_118f40
a_125d2b:
    mov rdi, rbp
a_125d2e:
    call a_11c095
a_125d33:
    mov rbp, qword ptr [rip + 0xbf01e]
a_125d3a:
    test rbp, rbp
a_125d3d:
    .byte 0x74
    .byte (a_125d50 - . - 1) & 0xff
a_125d3f:
    mov rdi, rbp
a_125d42:
    call a_118f40
a_125d47:
    mov rdi, rbp
a_125d4a:
    pop rbp
a_125d4b:
    jmp a_11c095
a_125d50:
    pop rbp
a_125d51:
    ret
