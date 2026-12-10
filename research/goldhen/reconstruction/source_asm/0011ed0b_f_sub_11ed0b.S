/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ed0b, "ax"
    .globl f_sub_11ed0b
f_sub_11ed0b:
    .globl a_11ed0b
a_11ed0b:
    endbr64
a_11ed0f:
    push rbx
a_11ed10:
    mov rbx, rsi
a_11ed13:
    sub rsp, 0x10
a_11ed17:
    mov qword ptr [rsp + 8], rdi
a_11ed1c:
    lea rdi, [rsp + 8]
a_11ed21:
    call qword ptr [rip + d_18a518]
a_11ed27:
    test rax, rax
a_11ed2a:
    .byte 0x74
    .byte (a_11ed64 - . - 1) & 0xff
a_11ed2c:
    mov ecx, dword ptr [rax + 0x14]
a_11ed2f:
    lea edx, [rcx + 0x76c]
a_11ed35:
    mov ecx, dword ptr [rax + 0x10]
a_11ed38:
    mov word ptr [rbx], dx
a_11ed3b:
    lea edx, [rcx + 1]
a_11ed3e:
    mov word ptr [rbx + 2], dx
a_11ed42:
    mov edx, dword ptr [rax + 0xc]
a_11ed45:
    mov word ptr [rbx + 4], dx
a_11ed49:
    mov edx, dword ptr [rax + 8]
a_11ed4c:
    mov word ptr [rbx + 6], dx
a_11ed50:
    mov edx, dword ptr [rax + 4]
a_11ed53:
    mov eax, dword ptr [rax]
a_11ed55:
    mov dword ptr [rbx + 0xc], 0
a_11ed5c:
    mov word ptr [rbx + 8], dx
a_11ed60:
    mov word ptr [rbx + 0xa], ax
a_11ed64:
    add rsp, 0x10
a_11ed68:
    pop rbx
a_11ed69:
    ret
