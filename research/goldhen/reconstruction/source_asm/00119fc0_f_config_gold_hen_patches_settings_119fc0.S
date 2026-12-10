/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119fc0, "ax"
    .globl f_config_gold_hen_patches_settings_119fc0
f_config_gold_hen_patches_settings_119fc0:
a_119fc0:
    endbr64
a_119fc4:
    push r12
a_119fc6:
    push rbp
a_119fc7:
    push rbx
a_119fc8:
    mov r12, rdi
a_119fcb:
    sub rsp, 0x110
a_119fd2:
    mov ebx, esi
a_119fd4:
    lea rdi, [rip + d_1857f3]
a_119fdb:
    xor eax, eax
a_119fdd:
    lea rbp, [rsp + 0x10]
a_119fe2:
    call a_127a03
a_119fe7:
    xor eax, eax
a_119fe9:
    mov rcx, r12
a_119fec:
    lea rdx, [rip + d_1857c8]
a_119ff3:
    mov esi, 0x100
a_119ff8:
    mov rdi, rbp
a_119ffb:
    call qword ptr [rip + d_18a668]
a_11a001:
    dec ebx
a_11a003:
    .byte 0x75
    .byte (a_11a01e - . - 1) & 0xff
a_11a005:
    lea rsi, [rsp + 0xf]
a_11a00a:
    mov edx, 1
a_11a00f:
    mov rdi, rbp
a_11a012:
    mov byte ptr [rsp + 0xf], 0x31
a_11a017:
    call a_127bea
a_11a01c:
    .byte 0xeb
    .byte (a_11a033 - . - 1) & 0xff
a_11a01e:
    mov rdi, rbp
a_11a021:
    call a_127b12
a_11a026:
    test eax, eax
a_11a028:
    .byte 0x74
    .byte (a_11a033 - . - 1) & 0xff
a_11a02a:
    mov rdi, rbp
a_11a02d:
    call qword ptr [rip + d_18a888]
a_11a033:
    add rsp, 0x110
a_11a03a:
    pop rbx
a_11a03b:
    pop rbp
a_11a03c:
    pop r12
a_11a03e:
    ret
