/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135c3f, "ax"
    .globl f_sub_135c3f
f_sub_135c3f:
a_135c3f:
    endbr64
a_135c43:
    push r13
a_135c45:
    push r12
a_135c47:
    push rbp
a_135c48:
    push rbx
a_135c49:
    sub rsp, 0x78
a_135c4d:
    test rdi, rdi
a_135c50:
    mov rbx, rdx
a_135c53:
    .byte 0x75
    .byte (a_135c64 - . - 1) & 0xff
a_135c55:
    test rdx, rdx
a_135c58:
    .byte 0x74
    .byte (a_135c60 - . - 1) & 0xff
a_135c5a:
    mov dword ptr [rdx], 0x18
a_135c60:
    xor eax, eax
a_135c62:
    .byte 0xeb
    .byte (a_135cda - . - 1) & 0xff
a_135c64:
    mov r13, rsp
a_135c67:
    mov ebp, esi
a_135c69:
    mov r12, rdi
a_135c6c:
    mov rdi, r13
a_135c6f:
    call a_1309e2
a_135c74:
    xor r8d, r8d
a_135c77:
    xor ecx, ecx
a_135c79:
    mov edx, ebp
a_135c7b:
    mov rsi, r12
a_135c7e:
    mov rdi, r13
a_135c81:
    call a_130b22
a_135c86:
    test eax, eax
a_135c88:
    .byte 0x75
    .byte (a_135c97 - . - 1) & 0xff
a_135c8a:
    test rbx, rbx
a_135c8d:
    .byte 0x74
    .byte (a_135c60 - . - 1) & 0xff
a_135c8f:
    mov edx, dword ptr [rsp + 0x1c]
a_135c93:
    mov dword ptr [rbx], edx
a_135c95:
    .byte 0xeb
    .byte (a_135cda - . - 1) & 0xff
a_135c97:
    mov esi, ebp
a_135c99:
    mov rdi, r13
a_135c9c:
    call a_135a9a
a_135ca1:
    test eax, eax
a_135ca3:
    mov ebp, eax
a_135ca5:
    .byte 0x75
    .byte (a_135cae - . - 1) & 0xff
a_135ca7:
    mov r12d, dword ptr [rsp + 0x1c]
a_135cac:
    .byte 0xeb
    .byte (a_135cb6 - . - 1) & 0xff
a_135cae:
    xor r12d, r12d
a_135cb1:
    mov ebp, 1
a_135cb6:
    mov esi, ebp
a_135cb8:
    mov rdi, r13
a_135cbb:
    call a_12b92b
a_135cc0:
    test eax, eax
a_135cc2:
    .byte 0x75
    .byte (a_135cd0 - . - 1) & 0xff
a_135cc4:
    test r12d, r12d
a_135cc7:
    .byte 0x75
    .byte (a_135cd2 - . - 1) & 0xff
a_135cc9:
    mov r12d, dword ptr [rsp + 0x1c]
a_135cce:
    .byte 0xeb
    .byte (a_135cd2 - . - 1) & 0xff
a_135cd0:
    mov eax, ebp
a_135cd2:
    test rbx, rbx
a_135cd5:
    .byte 0x74
    .byte (a_135cda - . - 1) & 0xff
a_135cd7:
    mov dword ptr [rbx], r12d
a_135cda:
    add rsp, 0x78
a_135cde:
    pop rbx
a_135cdf:
    pop rbp
a_135ce0:
    pop r12
a_135ce2:
    pop r13
a_135ce4:
    ret
