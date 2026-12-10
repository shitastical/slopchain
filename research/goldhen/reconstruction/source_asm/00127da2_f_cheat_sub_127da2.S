/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127da2, "ax"
    .globl f_cheat_sub_127da2
f_cheat_sub_127da2:
    .globl a_127da2
a_127da2:
    endbr64
a_127da6:
    push rbp
a_127da7:
    push rbx
a_127da8:
    mov ebp, esi
a_127daa:
    push rdx
a_127dab:
    mov rbx, rdi
a_127dae:
    call qword ptr [rip + d_18a628]
a_127db4:
    xor ecx, ecx
a_127db6:
    xor esi, esi
a_127db8:
    movsxd rdx, esi
a_127dbb:
    add rdx, rbx
a_127dbe:
    cmp eax, ecx
a_127dc0:
    .byte 0x7e
    .byte (a_127dd5 - . - 1) & 0xff
a_127dc2:
    mov dil, byte ptr [rbx + rcx]
a_127dc6:
    cmp dil, bpl
a_127dc9:
    .byte 0x74
    .byte (a_127dd0 - . - 1) & 0xff
a_127dcb:
    mov byte ptr [rdx], dil
a_127dce:
    inc esi
a_127dd0:
    inc rcx
a_127dd3:
    .byte 0xeb
    .byte (a_127db8 - . - 1) & 0xff
a_127dd5:
    mov byte ptr [rdx], 0
a_127dd8:
    pop rax
a_127dd9:
    pop rbx
a_127dda:
    pop rbp
a_127ddb:
    ret
