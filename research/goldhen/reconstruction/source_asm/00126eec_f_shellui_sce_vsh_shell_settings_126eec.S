/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126eec, "ax"
    .globl f_shellui_sce_vsh_shell_settings_126eec
f_shellui_sce_vsh_shell_settings_126eec:
    .globl a_126eec
a_126eec:
    endbr64
a_126ef0:
    push r15
a_126ef2:
    push r14
a_126ef4:
    push r13
a_126ef6:
    push r12
a_126ef8:
    push rbp
a_126ef9:
    push rbx
a_126efa:
    sub rsp, 0x18
a_126efe:
    mov rbx, rsi
a_126f01:
    mov qword ptr [rsp + 8], rdi
a_126f06:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126f0d:
    lea rsi, [rip + d_1876b9]
a_126f14:
    mov r15, rdx
a_126f17:
    lea rdx, [rip + d_188b91]
a_126f1e:
    mov r13, r8
a_126f21:
    mov r14, rcx
a_126f24:
    call a_11e562
a_126f29:
    mov rdi, rax
a_126f2c:
    mov rbp, rax
a_126f2f:
    call a_11e56c
a_126f34:
    mov r12, rax
a_126f37:
    mov rdi, rax
a_126f3a:
    call qword ptr [rip + d_18a420]
a_126f40:
    mov rdi, qword ptr [rsp + 8]
a_126f45:
    xor eax, eax
a_126f47:
    call a_11e5a2
a_126f4c:
    lea rdx, [rip + d_187d6e]
a_126f53:
    mov rsi, r12
a_126f56:
    mov rcx, rax
a_126f59:
    mov rdi, rbp
a_126f5c:
    call a_1381ec
a_126f61:
    mov rdi, rbx
a_126f64:
    xor eax, eax
a_126f66:
    call a_11e5a2
a_126f6b:
    lea rdx, [rip + d_188777]
a_126f72:
    mov rsi, r12
a_126f75:
    mov rcx, rax
a_126f78:
    mov rdi, rbp
a_126f7b:
    call a_1381ec
a_126f80:
    test r15, r15
a_126f83:
    .byte 0x74
    .byte (a_126fa4 - . - 1) & 0xff
a_126f85:
    mov rdi, r15
a_126f88:
    xor eax, eax
a_126f8a:
    call a_11e67e
a_126f8f:
    lea rdx, [rip + d_188771]
a_126f96:
    mov rsi, r12
a_126f99:
    mov rcx, rax
a_126f9c:
    mov rdi, rbp
a_126f9f:
    call a_1381ec
a_126fa4:
    test r14, r14
a_126fa7:
    .byte 0x74
    .byte (a_126fc8 - . - 1) & 0xff
a_126fa9:
    mov rdi, r14
a_126fac:
    xor eax, eax
a_126fae:
    call a_11e67e
a_126fb3:
    lea rdx, [rip + d_1850bd]
a_126fba:
    mov rsi, r12
a_126fbd:
    mov rcx, rax
a_126fc0:
    mov rdi, rbp
a_126fc3:
    call a_1381ec
a_126fc8:
    test r13, r13
a_126fcb:
    .byte 0x74
    .byte (a_126fec - . - 1) & 0xff
a_126fcd:
    mov rdi, r13
a_126fd0:
    xor eax, eax
a_126fd2:
    call a_11e5a2
a_126fd7:
    lea rdx, [rip + d_1888ec]
a_126fde:
    mov rsi, r12
a_126fe1:
    mov rcx, rax
a_126fe4:
    mov rdi, rbp
a_126fe7:
    call a_1381ec
a_126fec:
    add rsp, 0x18
a_126ff0:
    mov rax, r12
a_126ff3:
    pop rbx
a_126ff4:
    pop rbp
a_126ff5:
    pop r12
a_126ff7:
    pop r13
a_126ff9:
    pop r14
a_126ffb:
    pop r15
a_126ffd:
    ret
