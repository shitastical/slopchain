/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ee34, "ax"
    .globl f_sub_11ee34
f_sub_11ee34:
a_11ee34:
    endbr64
a_11ee38:
    push r13
a_11ee3a:
    push r12
a_11ee3c:
    push rbp
a_11ee3d:
    push rbx
a_11ee3e:
    sub rsp, 0x78
a_11ee42:
    mov r12, rsi
a_11ee45:
    lea rsi, [rsp + 8]
a_11ee4a:
    call a_11ed6a
a_11ee4f:
    test eax, eax
a_11ee51:
    .byte 0x79
    .byte (a_11ee5b - . - 1) & 0xff
a_11ee53:
    or eax, 0xffffffff
a_11ee56:
    .byte 0xe9
    .long a_11ef7d - . - 4
a_11ee5b:
    xor ecx, ecx
a_11ee5d:
    mov edx, 2
a_11ee62:
    mov esi, 2
a_11ee67:
    lea rdi, [rip + d_1872f7]
a_11ee6e:
    call qword ptr [rip + d_18a778]
a_11ee74:
    test eax, eax
a_11ee76:
    mov ebp, eax
a_11ee78:
    .byte 0x78
    .byte (a_11ee53 - . - 1) & 0xff
a_11ee7a:
    lea rbx, [rsp + 0x20]
a_11ee7f:
    xor esi, esi
a_11ee81:
    mov edx, 0x10
a_11ee86:
    mov rdi, rbx
a_11ee89:
    call qword ptr [rip + d_18a650]
a_11ee8f:
    mov byte ptr [rsp + 0x21], 2
a_11ee94:
    mov edi, 0x7b
a_11ee99:
    call qword ptr [rip + d_18a758]
a_11ee9f:
    lea r13, [rsp + 0x40]
a_11eea4:
    xor esi, esi
a_11eea6:
    mov word ptr [rsp + 0x22], ax
a_11eeab:
    mov eax, dword ptr [rsp + 8]
a_11eeaf:
    mov edx, 0x30
a_11eeb4:
    mov rdi, r13
a_11eeb7:
    mov dword ptr [rsp + 0x24], eax
a_11eebb:
    call qword ptr [rip + d_18a650]
a_11eec1:
    mov byte ptr [rsp + 0x40], 0x23
a_11eec6:
    lea rcx, [rsp + 0x10]
a_11eecb:
    mov qword ptr [rsp + 0x10], 5
a_11eed4:
    mov r8d, 0x10
a_11eeda:
    mov qword ptr [rsp + 0x18], 0
a_11eee3:
    mov edx, 0x1006
a_11eee8:
    mov esi, 0xffff
a_11eeed:
    mov edi, ebp
a_11eeef:
    call qword ptr [rip + d_18a780]
a_11eef5:
    xor ecx, ecx
a_11eef7:
    mov r9d, 0x10
a_11eefd:
    mov r8, rbx
a_11ef00:
    mov edx, 0x30
a_11ef05:
    mov rsi, r13
a_11ef08:
    mov edi, ebp
a_11ef0a:
    call qword ptr [rip + d_18a738]
a_11ef10:
    test eax, eax
a_11ef12:
    .byte 0x79
    .byte (a_11ef23 - . - 1) & 0xff
a_11ef14:
    mov edi, ebp
a_11ef16:
    call qword ptr [rip + d_18a770]
a_11ef1c:
    mov eax, 0xfffffffe
a_11ef21:
    .byte 0xeb
    .byte (a_11ef7d - . - 1) & 0xff
a_11ef23:
    mov dword ptr [rsp + 0xc], 0x10
a_11ef2b:
    xor ecx, ecx
a_11ef2d:
    mov edi, ebp
a_11ef2f:
    lea r9, [rsp + 0xc]
a_11ef34:
    lea r8, [rsp + 0x30]
a_11ef39:
    mov edx, 0x30
a_11ef3e:
    mov rsi, r13
a_11ef41:
    call qword ptr [rip + d_18a760]
a_11ef47:
    mov edi, ebp
a_11ef49:
    test eax, eax
a_11ef4b:
    mov rax, qword ptr [rip + d_18a770]
a_11ef52:
    .byte 0x79
    .byte (a_11ef5d - . - 1) & 0xff
a_11ef54:
    call rax
a_11ef56:
    mov eax, 0xfffffffd
a_11ef5b:
    .byte 0xeb
    .byte (a_11ef7d - . - 1) & 0xff
a_11ef5d:
    call rax
a_11ef5f:
    mov edi, dword ptr [rsp + 0x68]
a_11ef63:
    call qword ptr [rip + d_18a748]
a_11ef69:
    mov rsi, r12
a_11ef6c:
    lea edi, [rax + 0x7c558180]
a_11ef72:
    mov dword ptr [rsp + 0x68], eax
a_11ef76:
    call a_11ed0b
a_11ef7b:
    xor eax, eax
a_11ef7d:
    add rsp, 0x78
a_11ef81:
    pop rbx
a_11ef82:
    pop rbp
a_11ef83:
    pop r12
a_11ef85:
    pop r13
a_11ef87:
    ret
