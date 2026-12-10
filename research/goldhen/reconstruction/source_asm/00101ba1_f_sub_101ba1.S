/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101ba1, "ax"
    .globl f_sub_101ba1
f_sub_101ba1:
a_101ba1:
    endbr64
a_101ba5:
    push r12
a_101ba7:
    push rbp
a_101ba8:
    push rbx
a_101ba9:
    xor ecx, ecx
a_101bab:
    sub rsp, 0x10
a_101baf:
    mov eax, dword ptr [rip + d_18c0f4]
a_101bb5:
    mov rbx, rsi
a_101bb8:
    lea rsi, [rsp + 8]
a_101bbd:
    mov qword ptr [rsp + 8], 0
a_101bc6:
    mov rbp, rdi
a_101bc9:
    lea r12d, [rax + 0x3fff]
a_101bd0:
    and r12d, 0xffffc000
a_101bd7:
    movsxd r12, r12d
a_101bda:
    mov rdx, r12
a_101bdd:
    call a_103d45
a_101be2:
    test eax, eax
a_101be4:
    .byte 0x74
    .byte (a_101bed - . - 1) & 0xff
a_101be6:
    mov eax, 1
a_101beb:
    .byte 0xeb
    .byte (a_101c2d - . - 1) & 0xff
a_101bed:
    mov rsi, qword ptr [rsp + 8]
a_101bf2:
    xor r8d, r8d
a_101bf5:
    lea rcx, [rip + d_18bf58]
a_101bfc:
    mov rdx, r12
a_101bff:
    mov rdi, rbp
a_101c02:
    call a_103d36
a_101c07:
    test eax, eax
a_101c09:
    .byte 0x75
    .byte (a_101be6 - . - 1) & 0xff
a_101c0b:
    mov rsi, qword ptr [rip + d_18bf5c]
a_101c12:
    xor edx, edx
a_101c14:
    add rsi, qword ptr [rsp + 8]
a_101c19:
    mov rdi, rbp
a_101c1c:
    call a_103ee0
a_101c21:
    test eax, eax
a_101c23:
    .byte 0x75
    .byte (a_101be6 - . - 1) & 0xff
a_101c25:
    mov rdx, qword ptr [rsp + 8]
a_101c2a:
    mov qword ptr [rbx], rdx
a_101c2d:
    add rsp, 0x10
a_101c31:
    pop rbx
a_101c32:
    pop rbp
a_101c33:
    pop r12
a_101c35:
    ret
