/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137ff8, "ax"
    .globl f_cheat_sub_137ff8
f_cheat_sub_137ff8:
    .globl a_137ff8
a_137ff8:
    endbr64
a_137ffc:
    push rbx
a_137ffd:
    mov rax, qword ptr [rdi]
a_138000:
    mov rbx, rdi
a_138003:
    mov edi, 0x38
a_138008:
    test rax, rax
a_13800b:
    .byte 0x75
    .byte (a_138036 - . - 1) & 0xff
a_13800d:
    call a_11c085
a_138012:
    mov ecx, 0xa
a_138017:
    lea rsi, [rsp + 0x10]
a_13801c:
    lea rdi, [rax + 0x10]
a_138020:
    mov qword ptr [rbx], rax
a_138023:
    .byte 0xf3, 0xa5
a_138025:
    mov qword ptr [rax], 0
a_13802c:
    mov qword ptr [rax + 8], 0
a_138034:
    .byte 0xeb
    .byte (a_13808f - . - 1) & 0xff
a_138036:
    cmp rax, qword ptr [rbx + 8]
a_13803a:
    .byte 0x75
    .byte (a_138068 - . - 1) & 0xff
a_13803c:
    call a_11c085
a_138041:
    mov rdx, qword ptr [rbx]
a_138044:
    mov ecx, 0xa
a_138049:
    mov qword ptr [rbx + 8], rax
a_13804d:
    lea rdi, [rax + 0x10]
a_138051:
    lea rsi, [rsp + 0x10]
a_138056:
    .byte 0xf3, 0xa5
a_138058:
    mov qword ptr [rax], 0
a_13805f:
    mov qword ptr [rax + 8], rdx
a_138063:
    mov qword ptr [rdx], rax
a_138066:
    .byte 0xeb
    .byte (a_138093 - . - 1) & 0xff
a_138068:
    call a_11c085
a_13806d:
    mov rdx, qword ptr [rbx + 8]
a_138071:
    mov ecx, 0xa
a_138076:
    lea rdi, [rax + 0x10]
a_13807a:
    lea rsi, [rsp + 0x10]
a_13807f:
    .byte 0xf3, 0xa5
a_138081:
    mov qword ptr [rax], 0
a_138088:
    mov qword ptr [rax + 8], rdx
a_13808c:
    mov qword ptr [rdx], rax
a_13808f:
    mov qword ptr [rbx + 8], rax
a_138093:
    pop rbx
a_138094:
    ret
