/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137f5a, "ax"
    .globl f_cheat_sub_137f5a
f_cheat_sub_137f5a:
    .globl a_137f5a
a_137f5a:
    endbr64
a_137f5e:
    push rbx
a_137f5f:
    mov rax, qword ptr [rdi]
a_137f62:
    mov rbx, rdi
a_137f65:
    mov edi, 0x48
a_137f6a:
    test rax, rax
a_137f6d:
    .byte 0x75
    .byte (a_137f98 - . - 1) & 0xff
a_137f6f:
    call a_11c085
a_137f74:
    mov ecx, 0xe
a_137f79:
    lea rsi, [rsp + 0x10]
a_137f7e:
    lea rdi, [rax + 0x10]
a_137f82:
    mov qword ptr [rbx], rax
a_137f85:
    .byte 0xf3, 0xa5
a_137f87:
    mov qword ptr [rax], 0
a_137f8e:
    mov qword ptr [rax + 8], 0
a_137f96:
    .byte 0xeb
    .byte (a_137ff1 - . - 1) & 0xff
a_137f98:
    cmp rax, qword ptr [rbx + 8]
a_137f9c:
    .byte 0x75
    .byte (a_137fca - . - 1) & 0xff
a_137f9e:
    call a_11c085
a_137fa3:
    mov rdx, qword ptr [rbx]
a_137fa6:
    mov ecx, 0xe
a_137fab:
    mov qword ptr [rbx + 8], rax
a_137faf:
    lea rdi, [rax + 0x10]
a_137fb3:
    lea rsi, [rsp + 0x10]
a_137fb8:
    .byte 0xf3, 0xa5
a_137fba:
    mov qword ptr [rax], 0
a_137fc1:
    mov qword ptr [rax + 8], rdx
a_137fc5:
    mov qword ptr [rdx], rax
a_137fc8:
    .byte 0xeb
    .byte (a_137ff5 - . - 1) & 0xff
a_137fca:
    call a_11c085
a_137fcf:
    mov rdx, qword ptr [rbx + 8]
a_137fd3:
    mov ecx, 0xe
a_137fd8:
    lea rdi, [rax + 0x10]
a_137fdc:
    lea rsi, [rsp + 0x10]
a_137fe1:
    .byte 0xf3, 0xa5
a_137fe3:
    mov qword ptr [rax], 0
a_137fea:
    mov qword ptr [rax + 8], rdx
a_137fee:
    mov qword ptr [rdx], rax
a_137ff1:
    mov qword ptr [rbx + 8], rax
a_137ff5:
    pop rbx
a_137ff6:
    ret
