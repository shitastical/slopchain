/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12c031, "ax"
    .globl f_sub_12c031
f_sub_12c031:
    .globl a_12c031
a_12c031:
    push r12
a_12c033:
    push rbp
a_12c034:
    push rbx
a_12c035:
    mov r12, rdi
a_12c038:
    sub rsp, 0x210
a_12c03f:
    mov edx, 0x201
a_12c044:
    lea rbp, [rsp + 0xf]
a_12c049:
    xor esi, esi
a_12c04b:
    mov rdi, rbp
a_12c04e:
    mov rbx, rbp
a_12c051:
    call qword ptr [rip + d_18a650]
a_12c057:
    mov edx, 0x200
a_12c05c:
    mov rsi, r12
a_12c05f:
    mov rdi, rbp
a_12c062:
    call qword ptr [rip + d_18a618]
a_12c068:
    mov dl, byte ptr [rbx + 1]
a_12c06b:
    mov rax, qword ptr [rip + d_18a8d0]
a_12c072:
    test dl, dl
a_12c074:
    .byte 0x74
    .byte (a_12c092 - . - 1) & 0xff
a_12c076:
    cmp dl, 0x2f
a_12c079:
    .byte 0x75
    .byte (a_12c08d - . - 1) & 0xff
a_12c07b:
    mov byte ptr [rbx + 1], 0
a_12c07f:
    mov esi, 0x1ff
a_12c084:
    mov rdi, rbp
a_12c087:
    call rax
a_12c089:
    mov byte ptr [rbx + 1], 0x2f
a_12c08d:
    inc rbx
a_12c090:
    .byte 0xeb
    .byte (a_12c068 - . - 1) & 0xff
a_12c092:
    mov rdi, rbp
a_12c095:
    mov esi, 0x1ff
a_12c09a:
    call rax
a_12c09c:
    add rsp, 0x210
a_12c0a3:
    pop rbx
a_12c0a4:
    pop rbp
a_12c0a5:
    pop r12
a_12c0a7:
    ret
