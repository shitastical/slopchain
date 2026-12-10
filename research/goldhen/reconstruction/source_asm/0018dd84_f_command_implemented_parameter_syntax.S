/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18dd84, "ax"
    .globl f_command_implemented_parameter_syntax
f_command_implemented_parameter_syntax:
a_18dd84:
    endbr64
a_18dd88:
    push r12
a_18dd8a:
    push rbp
a_18dd8b:
    mov rbp, rdi
a_18dd8e:
    push rbx
a_18dd8f:
    mov rdi, qword ptr [rdi + 0x538]
a_18dd96:
    test rdi, rdi
a_18dd99:
    .byte 0x74
    .byte (a_18de0c - . - 1) & 0xff
a_18dd9b:
    lea rax, [rip + 0x61aa]
a_18dda2:
    lea rsi, [rip + d_192fc5]
a_18dda9:
    call qword ptr [rax]
a_18ddab:
    cmp rax, qword ptr [rbp + 0x538]
a_18ddb2:
    .byte 0x74
    .byte (a_18ddec - . - 1) & 0xff
a_18ddb4:
    lea rax, [rip + 0x6181]
a_18ddbb:
    lea r12, [rip + d_19338c]
a_18ddc2:
    mov rbx, qword ptr [rax]
a_18ddc5:
    lea rax, [rip + 0x6290]
a_18ddcc:
    mov rdi, r12
a_18ddcf:
    call qword ptr [rax]
a_18ddd1:
    mov edi, dword ptr [rbp + 8]
a_18ddd4:
    mov rsi, r12
a_18ddd7:
    mov rdx, rax
a_18ddda:
    mov rax, rbx
a_18dddd:
    pop rbx
a_18ddde:
    pop rbp
a_18dddf:
    mov ecx, 0x20000
a_18dde4:
    pop r12
a_18dde6:
    jmp rax
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18ddec:
    mov rdi, rax
a_18ddef:
    lea rax, [rip + 0x6276]
a_18ddf6:
    mov esi, 0x20
a_18ddfb:
    call qword ptr [rax]
a_18ddfd:
    pop rbx
a_18ddfe:
    mov rdi, rbp
a_18de01:
    pop rbp
a_18de02:
    mov rsi, rax
a_18de05:
    pop r12
a_18de07:
    jmp a_18db34
a_18de0c:
    lea rax, [rip + 0x6129]
a_18de13:
    lea r12, [rip + d_193334]
a_18de1a:
    mov rbx, qword ptr [rax]
a_18de1d:
    .byte 0xeb
    .byte (a_18ddc5 - . - 1) & 0xff
