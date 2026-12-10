/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115920, "ax"
    .globl f_sub_115920
f_sub_115920:
    .globl a_115920
a_115920:
    endbr64
a_115924:
    test rdi, rdi
a_115927:
    .byte 0x74
    .byte (a_115996 - . - 1) & 0xff
a_115929:
    push rbp
a_11592a:
    push rbx
a_11592b:
    push rdx
a_11592c:
    cmp byte ptr [rdi + 0x110], 0
a_115933:
    mov rbx, rdi
a_115936:
    .byte 0x74
    .byte (a_11597b - . - 1) & 0xff
a_115938:
    xor ebp, ebp
a_11593a:
    movzx eax, byte ptr [rbx + 0x110]
a_115941:
    mov rdi, qword ptr [rbx + 0x108]
a_115948:
    cmp eax, ebp
a_11594a:
    .byte 0x7e
    .byte (a_115975 - . - 1) & 0xff
a_11594c:
    mov rdi, qword ptr [rdi + rbp*8]
a_115950:
    mov edx, 1
a_115955:
    mov esi, 1
a_11595a:
    call a_115594
a_11595f:
    mov rax, qword ptr [rbx + 0x108]
a_115966:
    mov rdi, qword ptr [rax + rbp*8]
a_11596a:
    inc rbp
a_11596d:
    call qword ptr [rip + d_18a690]
a_115973:
    .byte 0xeb
    .byte (a_11593a - . - 1) & 0xff
a_115975:
    call qword ptr [rip + d_18a690]
a_11597b:
    mov rdi, rbx
a_11597e:
    mov edx, 0x118
a_115983:
    xor esi, esi
a_115985:
    call qword ptr [rip + d_18a650]
a_11598b:
    mov byte ptr [rbx + 0x100], 0xff
a_115992:
    pop rax
a_115993:
    pop rbx
a_115994:
    pop rbp
a_115995:
    ret
a_115996:
    ret
