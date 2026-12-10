/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119f32, "ax"
    .globl f_config_gold_hen_patches_settings
f_config_gold_hen_patches_settings:
a_119f32:
    endbr64
a_119f36:
    push r12
a_119f38:
    mov rcx, rdi
a_119f3b:
    sub rsp, 0x110
a_119f42:
    lea rdx, [rip + d_1857c8]
a_119f49:
    lea r12, [rsp + 0x10]
a_119f4e:
    mov qword ptr [rsp], 0
a_119f56:
    mov qword ptr [rsp + 8], 0
a_119f5f:
    mov rdi, r12
a_119f62:
    mov esi, 0x100
a_119f67:
    xor eax, eax
a_119f69:
    call qword ptr [rip + d_18a668]
a_119f6f:
    mov rdi, r12
a_119f72:
    mov esi, 0x1ff
a_119f77:
    call qword ptr [rip + d_18a8d0]
a_119f7d:
    xor ecx, ecx
a_119f7f:
    mov rdi, r12
a_119f82:
    lea rdx, [rsp + 8]
a_119f87:
    mov rsi, rsp
a_119f8a:
    call a_127b39
a_119f8f:
    xor r12d, r12d
a_119f92:
    test eax, eax
a_119f94:
    .byte 0x75
    .byte (a_119fb3 - . - 1) & 0xff
a_119f96:
    cmp qword ptr [rsp + 8], 0
a_119f9c:
    mov rdi, qword ptr [rsp]
a_119fa0:
    .byte 0x74
    .byte (a_119fa9 - . - 1) & 0xff
a_119fa2:
    cmp byte ptr [rdi], 0x31
a_119fa5:
    sete r12b
a_119fa9:
    movzx r12d, r12b
a_119fad:
    call qword ptr [rip + d_18a690]
a_119fb3:
    add rsp, 0x110
a_119fba:
    mov eax, r12d
a_119fbd:
    pop r12
a_119fbf:
    ret
