/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1158c2, "ax"
    .globl f_sub_1158c2
f_sub_1158c2:
    .globl a_1158c2
a_1158c2:
    endbr64
a_1158c6:
    test rdi, rdi
a_1158c9:
    push r12
a_1158cb:
    sete r12b
a_1158cf:
    test rsi, rsi
a_1158d2:
    sete al
a_1158d5:
    push rbx
a_1158d6:
    or r12b, al
a_1158d9:
    mov rbx, rdi
a_1158dc:
    push rcx
a_1158dd:
    .byte 0x74
    .byte (a_1158eb - . - 1) & 0xff
a_1158df:
    mov byte ptr [rdi + 0x100], 0xff
a_1158e6:
    xor r12d, r12d
a_1158e9:
    .byte 0xeb
    .byte (a_115917 - . - 1) & 0xff
a_1158eb:
    cmp byte ptr [rdi + 0x110], 0
a_1158f2:
    .byte 0x74
    .byte (a_115917 - . - 1) & 0xff
a_1158f4:
    mov edx, 0x100
a_1158f9:
    call qword ptr [rip + d_18a630]
a_1158ff:
    test eax, eax
a_115901:
    .byte 0x75
    .byte (a_115917 - . - 1) & 0xff
a_115903:
    mov al, byte ptr [rip + d_18a2a0]
a_115909:
    mov r12b, 1
a_11590c:
    mov byte ptr [rbx + 0x100], al
a_115912:
    call a_114d8a
a_115917:
    pop rdx
a_115918:
    mov eax, r12d
a_11591b:
    pop rbx
a_11591c:
    pop r12
a_11591e:
    ret
