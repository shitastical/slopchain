/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100cac, "ax"
    .globl f_sub_100cac
f_sub_100cac:
a_100cac:
    endbr64
a_100cb0:
    push r13
a_100cb2:
    push r12
a_100cb4:
    push rbp
a_100cb5:
    mov r13, rcx
a_100cb8:
    sub rsp, 0xa0
a_100cbf:
    cmp dword ptr [rdi], 1
a_100cc2:
    mov rbp, rdi
a_100cc5:
    .byte 0x75
    .byte (a_100cd3 - . - 1) & 0xff
a_100cc7:
    test rsi, rsi
a_100cca:
    .byte 0x74
    .byte (a_100d10 - . - 1) & 0xff
a_100ccc:
    test r13, r13
a_100ccf:
    .byte 0x75
    .byte (a_100d04 - . - 1) & 0xff
a_100cd1:
    .byte 0xeb
    .byte (a_100d10 - . - 1) & 0xff
a_100cd3:
    mov qword ptr [rsp], rsi
a_100cd7:
    mov dword ptr [rsp + 0xc], edx
a_100cdb:
    call a_100b26
a_100ce0:
    mov rsi, qword ptr [rsp]
a_100ce4:
    test eax, eax
a_100ce6:
    .byte 0x75
    .byte (a_100cc7 - . - 1) & 0xff
a_100ce8:
    mov edx, dword ptr [rsp + 0xc]
a_100cec:
    add rsp, 0xa0
a_100cf3:
    mov rcx, r13
a_100cf6:
    mov rdi, rbp
a_100cf9:
    pop rbp
a_100cfa:
    pop r12
a_100cfc:
    pop r13
a_100cfe:
    jmp qword ptr [rip + 0x9bb0c]
a_100d04:
    mov rdi, rbp
a_100d07:
    call a_100b26
a_100d0c:
    test eax, eax
a_100d0e:
    .byte 0x75
    .byte (a_100d1b - . - 1) & 0xff
a_100d10:
    mov r12d, 0x16
a_100d16:
    .byte 0xe9
    .long a_100e38 - . - 4
a_100d1b:
    lea rsi, [rsp + 0x10]
a_100d20:
    mov rdi, rbp
a_100d23:
    call qword ptr [rip + 0x9baf7]
a_100d29:
    test eax, eax
a_100d2b:
    mov r12d, eax
a_100d2e:
    .byte 0x0f, 0x85
    .long a_100e38 - . - 4
a_100d34:
    mov eax, dword ptr [rbp]
a_100d37:
    cmp eax, 1
a_100d3a:
    .byte 0x75
    .byte (a_100d4b - . - 1) & 0xff
a_100d3c:
    mov rax, qword ptr [rbp + 0x38]
a_100d40:
    test rax, rax
a_100d43:
    .byte 0x0f, 0x84
    .long a_100e1a - . - 4
a_100d49:
    .byte 0xeb
    .byte (a_100db1 - . - 1) & 0xff
a_100d4b:
    cmp eax, 2
a_100d4e:
    .byte 0x0f, 0x85
    .long a_100e22 - . - 4
a_100d54:
    mov rax, qword ptr [rbp + 0x38]
a_100d58:
    movzx esi, word ptr [rax + 0xc]
a_100d5c:
    movzx edx, word ptr [rax + 0x18]
a_100d60:
    lea rcx, [rsi - 0x20]
a_100d64:
    shl rdx, 5
a_100d68:
    sub rcx, rdx
a_100d6b:
    cmp rcx, 0x3f
a_100d6f:
    .byte 0x0f, 0x86
    .long a_100e2a - . - 4
a_100d75:
    and cl, 0xf
a_100d78:
    .byte 0x0f, 0x85
    .long a_100e2a - . - 4
a_100d7e:
    movzx ecx, word ptr [rax + 0xe]
a_100d82:
    lea rsi, [rsi + rcx - 0x100]
a_100d8a:
    add rsi, rax
a_100d8d:
    lea rax, [rax + rdx + 0x20]
a_100d92:
    cmp qword ptr [rsi], 0x88
a_100d99:
    .byte 0x75
    .byte (a_100db1 - . - 1) & 0xff
a_100d9b:
    add rsi, 8
a_100d9f:
    lea rdi, [rsp + 0x18]
a_100da4:
    mov edx, 0x88
a_100da9:
    call qword ptr [rip + 0x9bbc1]
a_100daf:
    .byte 0xeb
    .byte (a_100e05 - . - 1) & 0xff
a_100db1:
    mov eax, dword ptr [rax + 0x10]
a_100db4:
    cmp ax, 0xfe18
a_100db8:
    .byte 0x74
    .byte (a_100de1 - . - 1) & 0xff
a_100dba:
    .byte 0x77
    .byte (a_100e32 - . - 1) & 0xff
a_100dbc:
    mov edx, eax
a_100dbe:
    and edx, 0xffffffef
a_100dc1:
    cmp dx, 0xfe00
a_100dc6:
    .byte 0x74
    .byte (a_100dce - . - 1) & 0xff
a_100dc8:
    cmp ax, 2
a_100dcc:
    .byte 0x75
    .byte (a_100e32 - . - 1) & 0xff
a_100dce:
    lea rdi, [rsp + 0x18]
a_100dd3:
    mov edx, 0x88
a_100dd8:
    lea rsi, [rip + d_19a860]
a_100ddf:
    .byte 0xeb
    .byte (a_100df2 - . - 1) & 0xff
a_100de1:
    lea rdi, [rsp + 0x18]
a_100de6:
    mov edx, 0x88
a_100deb:
    lea rsi, [rip + d_19a7c0]
a_100df2:
    call qword ptr [rip + 0x9bb78]
a_100df8:
    mov rax, qword ptr [rsp + 0x10]
a_100dfd:
    mov rax, qword ptr [rax]
a_100e00:
    mov qword ptr [rsp + 0x18], rax
a_100e05:
    lea rsi, [rsp + 0x18]
a_100e0a:
    mov edx, 0x88
a_100e0f:
    mov rdi, r13
a_100e12:
    call qword ptr [rip + 0x9bb58]
a_100e18:
    .byte 0xeb
    .byte (a_100e38 - . - 1) & 0xff
a_100e1a:
    mov r12d, 3
a_100e20:
    .byte 0xeb
    .byte (a_100e38 - . - 1) & 0xff
a_100e22:
    mov r12d, 0xffffffdd
a_100e28:
    .byte 0xeb
    .byte (a_100e38 - . - 1) & 0xff
a_100e2a:
    mov r12d, 0xffffffdb
a_100e30:
    .byte 0xeb
    .byte (a_100e38 - . - 1) & 0xff
a_100e32:
    mov r12d, 0x2d
a_100e38:
    add rsp, 0xa0
a_100e3f:
    mov eax, r12d
a_100e42:
    pop rbp
a_100e43:
    pop r12
a_100e45:
    pop r13
a_100e47:
    ret
