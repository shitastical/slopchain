/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135b8f, "ax"
    .globl f_sub_135b8f
f_sub_135b8f:
a_135b8f:
    endbr64
a_135b93:
    push r14
a_135b95:
    push r13
a_135b97:
    push r12
a_135b99:
    push rbp
a_135b9a:
    push rbx
a_135b9b:
    mov rbx, rcx
a_135b9e:
    sub rsp, 0x70
a_135ba2:
    test rdi, rdi
a_135ba5:
    .byte 0x74
    .byte (a_135baf - . - 1) & 0xff
a_135ba7:
    test rsi, rsi
a_135baa:
    mov r14, rsi
a_135bad:
    .byte 0x75
    .byte (a_135bbe - . - 1) & 0xff
a_135baf:
    test rbx, rbx
a_135bb2:
    .byte 0x74
    .byte (a_135bba - . - 1) & 0xff
a_135bb4:
    mov dword ptr [rbx], 0x18
a_135bba:
    xor eax, eax
a_135bbc:
    .byte 0xeb
    .byte (a_135c32 - . - 1) & 0xff
a_135bbe:
    mov r13, rsp
a_135bc1:
    mov ebp, edx
a_135bc3:
    mov r12, rdi
a_135bc6:
    mov rdi, r13
a_135bc9:
    call a_1309e2
a_135bce:
    mov ecx, ebp
a_135bd0:
    mov rdx, r14
a_135bd3:
    mov rsi, r12
a_135bd6:
    mov rdi, r13
a_135bd9:
    call a_130a72
a_135bde:
    test eax, eax
a_135be0:
    .byte 0x75
    .byte (a_135bef - . - 1) & 0xff
a_135be2:
    test rbx, rbx
a_135be5:
    .byte 0x74
    .byte (a_135bba - . - 1) & 0xff
a_135be7:
    mov edx, dword ptr [rsp + 0x1c]
a_135beb:
    mov dword ptr [rbx], edx
a_135bed:
    .byte 0xeb
    .byte (a_135c32 - . - 1) & 0xff
a_135bef:
    mov esi, ebp
a_135bf1:
    mov rdi, r13
a_135bf4:
    call a_135a9a
a_135bf9:
    test eax, eax
a_135bfb:
    mov ebp, eax
a_135bfd:
    .byte 0x75
    .byte (a_135c06 - . - 1) & 0xff
a_135bff:
    mov r12d, dword ptr [rsp + 0x1c]
a_135c04:
    .byte 0xeb
    .byte (a_135c0e - . - 1) & 0xff
a_135c06:
    xor r12d, r12d
a_135c09:
    mov ebp, 1
a_135c0e:
    mov esi, ebp
a_135c10:
    mov rdi, r13
a_135c13:
    call a_12b92b
a_135c18:
    test eax, eax
a_135c1a:
    .byte 0x75
    .byte (a_135c28 - . - 1) & 0xff
a_135c1c:
    test r12d, r12d
a_135c1f:
    .byte 0x75
    .byte (a_135c2a - . - 1) & 0xff
a_135c21:
    mov r12d, dword ptr [rsp + 0x1c]
a_135c26:
    .byte 0xeb
    .byte (a_135c2a - . - 1) & 0xff
a_135c28:
    mov eax, ebp
a_135c2a:
    test rbx, rbx
a_135c2d:
    .byte 0x74
    .byte (a_135c32 - . - 1) & 0xff
a_135c2f:
    mov dword ptr [rbx], r12d
a_135c32:
    add rsp, 0x70
a_135c36:
    pop rbx
a_135c37:
    pop rbp
a_135c38:
    pop r12
a_135c3a:
    pop r13
a_135c3c:
    pop r14
a_135c3e:
    ret
