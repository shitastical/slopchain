/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120d42, "ax"
    .globl f_install_package_added_queue
f_install_package_added_queue:
    .globl a_120d42
a_120d42:
    endbr64
a_120d46:
    push rbp
a_120d47:
    mov rcx, rdx
a_120d4a:
    sub rsp, 0x110
a_120d51:
    cmp edi, 0x80990086
a_120d57:
    mov r10, qword ptr [rip + d_18a668]
a_120d5e:
    lea rbp, [rsp + 0x10]
a_120d63:
    .byte 0x0f, 0x84
    .long a_120e32 - . - 4
a_120d69:
    cmp edi, 0x80990087
a_120d6f:
    mov r9d, edi
a_120d72:
    .byte 0x7d
    .byte (a_120dcf - . - 1) & 0xff
a_120d74:
    cmp edi, 0x80990069
a_120d7a:
    .byte 0x0f, 0x84
    .long a_120e66 - . - 4
a_120d80:
    cmp edi, 0x8099006a
a_120d86:
    .byte 0x7d
    .byte (a_120db1 - . - 1) & 0xff
a_120d88:
    cmp edi, 0x80990039
a_120d8e:
    .byte 0x0f, 0x84
    .long a_120e4b - . - 4
a_120d94:
    cmp edi, 0x8099003a
a_120d9a:
    .byte 0x0f, 0x84
    .long a_120e66 - . - 4
a_120da0:
    cmp edi, 0x80990015
a_120da6:
    .byte 0x0f, 0x84
    .long a_120e32 - . - 4
a_120dac:
    .byte 0xe9
    .long a_120e7c - . - 4
a_120db1:
    lea rdx, [rip + d_187a7c]
a_120db8:
    .byte 0x0f, 0x84
    .long a_120e6d - . - 4
a_120dbe:
    cmp edi, 0x80990085
a_120dc4:
    .byte 0x0f, 0x84
    .long a_120e54 - . - 4
a_120dca:
    .byte 0xe9
    .long a_120e7c - . - 4
a_120dcf:
    cmp edi, 0x80990108
a_120dd5:
    .byte 0x74
    .byte (a_120e54 - . - 1) & 0xff
a_120dd7:
    cmp edi, 0x80990109
a_120ddd:
    .byte 0x7d
    .byte (a_120dfb - . - 1) & 0xff
a_120ddf:
    cmp edi, 0x80990088
a_120de5:
    lea rdx, [rip + d_1879c3]
a_120dec:
    .byte 0x74
    .byte (a_120e6d - . - 1) & 0xff
a_120dee:
    cmp edi, 0x80990107
a_120df4:
    .byte 0x74
    .byte (a_120e4b - . - 1) & 0xff
a_120df6:
    .byte 0xe9
    .long a_120e7c - . - 4
a_120dfb:
    cmp edi, 0x80a30026
a_120e01:
    .byte 0x74
    .byte (a_120e5d - . - 1) & 0xff
a_120e03:
    test edi, edi
a_120e05:
    .byte 0x75
    .byte (a_120e7c - . - 1) & 0xff
a_120e07:
    mov qword ptr [rsp + 8], rdx
a_120e0c:
    mov esi, 0x100
a_120e11:
    lea rdx, [rip + d_187972]
a_120e18:
    mov rdi, rbp
a_120e1b:
    xor eax, eax
a_120e1d:
    call r10
a_120e20:
    mov rsi, rbp
a_120e23:
    mov edi, 4
a_120e28:
    call a_11b1fb
a_120e2d:
    mov rcx, qword ptr [rsp + 8]
a_120e32:
    lea rdx, [rip + d_18799f]
a_120e39:
    mov esi, 0x100
a_120e3e:
    mov rdi, rbp
a_120e41:
    xor eax, eax
a_120e43:
    call qword ptr [rip + d_18a668]
a_120e49:
    .byte 0xeb
    .byte (a_120e96 - . - 1) & 0xff
a_120e4b:
    lea rdx, [rip + d_1879de]
a_120e52:
    .byte 0xeb
    .byte (a_120e6d - . - 1) & 0xff
a_120e54:
    lea rdx, [rip + d_187a0c]
a_120e5b:
    .byte 0xeb
    .byte (a_120e6d - . - 1) & 0xff
a_120e5d:
    lea rdx, [rip + d_187a3d]
a_120e64:
    .byte 0xeb
    .byte (a_120e6d - . - 1) & 0xff
a_120e66:
    lea rdx, [rip + d_187a6b]
a_120e6d:
    mov esi, 0x100
a_120e72:
    mov rdi, rbp
a_120e75:
    xor eax, eax
a_120e77:
    call r10
a_120e7a:
    .byte 0xeb
    .byte (a_120e96 - . - 1) & 0xff
a_120e7c:
    mov r8, rcx
a_120e7f:
    lea rdx, [rip + d_187a8f]
a_120e86:
    mov ecx, r9d
a_120e89:
    mov esi, 0x100
a_120e8e:
    mov rdi, rbp
a_120e91:
    xor eax, eax
a_120e93:
    call r10
a_120e96:
    mov rsi, rbp
a_120e99:
    mov edi, 4
a_120e9e:
    call a_11b1fb
a_120ea3:
    add rsp, 0x110
a_120eaa:
    pop rbp
a_120eab:
    ret
