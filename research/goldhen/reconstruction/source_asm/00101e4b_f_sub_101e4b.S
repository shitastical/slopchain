/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101e4b, "ax"
    .globl f_sub_101e4b
f_sub_101e4b:
a_101e4b:
    endbr64
a_101e4f:
    push rbp
a_101e50:
    push rbx
a_101e51:
    push rcx
a_101e52:
    mov rbx, qword ptr [rdi + 0x10]
a_101e56:
    mov rbp, rsi
a_101e59:
    test rbx, rbx
a_101e5c:
    .byte 0x74
    .byte (a_101ea0 - . - 1) & 0xff
a_101e5e:
    mov eax, dword ptr [rbp]
a_101e61:
    cmp dword ptr [rbx + 0x88], eax
a_101e67:
    .byte 0x75
    .byte (a_101e9a - . - 1) & 0xff
a_101e69:
    movzx eax, word ptr [rbx + 0x380]
a_101e70:
    lea rsi, [rbx + 0x284]
a_101e77:
    lea rdi, [rbp + 8]
a_101e7b:
    mov edx, 0x20
a_101e80:
    mov dword ptr [rbp + 4], eax
a_101e83:
    call qword ptr [rip + 0x9aae7]
a_101e89:
    mov eax, dword ptr [rbp]
a_101e8c:
    cmp dword ptr [rbx + 0x88], eax
a_101e92:
    setne al
a_101e95:
    movzx eax, al
a_101e98:
    .byte 0xeb
    .byte (a_101ea5 - . - 1) & 0xff
a_101e9a:
    mov rbx, qword ptr [rbx + 0x10]
a_101e9e:
    .byte 0xeb
    .byte (a_101e59 - . - 1) & 0xff
a_101ea0:
    mov eax, 1
a_101ea5:
    pop rdx
a_101ea6:
    pop rbx
a_101ea7:
    pop rbp
a_101ea8:
    ret
