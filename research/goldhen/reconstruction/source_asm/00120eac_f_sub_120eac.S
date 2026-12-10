/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120eac, "ax"
    .globl f_sub_120eac
f_sub_120eac:
a_120eac:
    endbr64
a_120eb0:
    push r12
a_120eb2:
    push rbp
a_120eb3:
    push rbx
a_120eb4:
    mov rbx, rdi
a_120eb7:
    sub rsp, 0x90
a_120ebe:
    mov dword ptr [rsp], 0xffffffff
a_120ec5:
    lea rbp, [rsp + 0xe]
a_120eca:
    mov dword ptr [rsp + 4], 0
a_120ed2:
    mov dword ptr [rsp + 8], 0xffffffff
a_120eda:
    call qword ptr [rip + d_18a590]
a_120ee0:
    xor esi, esi
a_120ee2:
    mov edx, 0x12
a_120ee7:
    mov r12, rax
a_120eea:
    mov rdi, rbp
a_120eed:
    call qword ptr [rip + d_18a650]
a_120ef3:
    mov rdx, rsp
a_120ef6:
    mov rsi, rbp
a_120ef9:
    mov rdi, rbx
a_120efc:
    call qword ptr [rip + d_18a388]
a_120f02:
    test eax, eax
a_120f04:
    .byte 0x0f, 0x85
    .long a_120fa4 - . - 4
a_120f0a:
    lea rsi, [rsp + 4]
a_120f0f:
    mov rdi, rbp
a_120f12:
    call qword ptr [rip + d_18a380]
a_120f18:
    cmp eax, 0x80a3000e
a_120f1d:
    .byte 0x75
    .byte (a_120f29 - . - 1) & 0xff
a_120f1f:
    mov dword ptr [rsp + 4], 0
a_120f27:
    .byte 0xeb
    .byte (a_120f2d - . - 1) & 0xff
a_120f29:
    test eax, eax
a_120f2b:
    .byte 0x75
    .byte (a_120fa4 - . - 1) & 0xff
a_120f2d:
    lea rbp, [rsp + 0x20]
a_120f32:
    xor esi, esi
a_120f34:
    mov edx, 0x70
a_120f39:
    mov rdi, rbp
a_120f3c:
    call qword ptr [rip + d_18a650]
a_120f42:
    lea rax, [rip + d_188e82]
a_120f49:
    mov dword ptr [rsp + 0x24], 5
a_120f51:
    mov qword ptr [rsp + 0x28], rax
a_120f56:
    lea rsi, [rsp + 8]
a_120f5b:
    mov qword ptr [rsp + 0x48], rax
a_120f60:
    lea rax, [rip + d_187306]
a_120f67:
    mov qword ptr [rsp + 0x60], rax
a_120f6c:
    mov eax, dword ptr [rsp + 4]
a_120f70:
    mov qword ptr [rsp + 0x30], rbx
a_120f75:
    mov qword ptr [rsp + 0x40], r12
a_120f7a:
    mov rdi, rbp
a_120f7d:
    mov dword ptr [rsp + 0x58], 0x10000
a_120f85:
    mov dword ptr [rsp + 0x88], eax
a_120f8c:
    call qword ptr [rip + d_18a3a0]
a_120f92:
    test eax, eax
a_120f94:
    .byte 0x75
    .byte (a_120fa4 - . - 1) & 0xff
a_120f96:
    mov edi, dword ptr [rsp + 8]
a_120f9a:
    call qword ptr [rip + d_18a398]
a_120fa0:
    test eax, eax
a_120fa2:
    .byte 0x74
    .byte (a_120fb2 - . - 1) & 0xff
a_120fa4:
    mov esi, dword ptr [rsp + 8]
a_120fa8:
    mov rdx, r12
a_120fab:
    mov edi, eax
a_120fad:
    call a_120d42
a_120fb2:
    xor edi, edi
a_120fb4:
    call qword ptr [rip + d_18a7a8]
a_120fba:
    add rsp, 0x90
a_120fc1:
    xor eax, eax
a_120fc3:
    pop rbx
a_120fc4:
    pop rbp
a_120fc5:
    pop r12
a_120fc7:
    ret
