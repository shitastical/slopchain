/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18caa4, "ax"
    .globl f_fstype_fspath_large_static
f_fstype_fspath_large_static:
a_18caa4:
    endbr64
a_18caa8:
    push r15
a_18caaa:
    push r14
a_18caac:
    push r13
a_18caae:
    push r12
a_18cab0:
    push rbp
a_18cab1:
    push rbx
a_18cab2:
    sub rsp, 0x18
a_18cab6:
    mov r15, rdi
a_18cab9:
    lea r12, [rsp + 4]
a_18cabe:
    lea rbp, [rsp + 8]
a_18cac3:
    mov rbx, rsi
a_18cac6:
    mov r13, rcx
a_18cac9:
    mov rsi, r12
a_18cacc:
    mov rcx, rdx
a_18cacf:
    mov rdi, rbp
a_18cad2:
    lea rdx, [rip + d_192e89]
a_18cad9:
    mov r14d, r8d
a_18cadc:
    mov r8, 0xffffffffffffffff
a_18cae3:
    mov qword ptr [rsp + 8], 0
a_18caec:
    mov dword ptr [rsp + 4], 0
a_18caf4:
    call a_18c994
a_18caf9:
    mov r8, 0xffffffffffffffff
a_18cb00:
    mov rcx, rbx
a_18cb03:
    lea rdx, [rip + d_192e90]
a_18cb0a:
    mov rsi, r12
a_18cb0d:
    mov rdi, rbp
a_18cb10:
    call a_18c994
a_18cb15:
    mov rcx, r15
a_18cb18:
    mov r8, 0xffffffffffffffff
a_18cb1f:
    lea rdx, [rip + d_192e97]
a_18cb26:
    mov rsi, r12
a_18cb29:
    mov rdi, rbp
a_18cb2c:
    lea r15, [rip + d_19320d]
a_18cb33:
    call a_18c994
a_18cb38:
    mov r8, 0xffffffffffffffff
a_18cb3f:
    lea rcx, [rip + d_192e9c]
a_18cb46:
    lea rdx, [rip + d_192ea0]
a_18cb4d:
    mov rsi, r12
a_18cb50:
    mov rdi, rbp
a_18cb53:
    call a_18c994
a_18cb58:
    mov r8, 0xffffffffffffffff
a_18cb5f:
    lea rcx, [rip + d_192ea6]
a_18cb66:
    lea rdx, [rip + d_192ead]
a_18cb6d:
    mov rsi, r12
a_18cb70:
    mov rdi, rbp
a_18cb73:
    call a_18c994
a_18cb78:
    mov r8, 0xffffffffffffffff
a_18cb7f:
    mov rcx, r15
a_18cb82:
    lea rdx, [rip + d_192eb6]
a_18cb89:
    mov rsi, r12
a_18cb8c:
    mov rdi, rbp
a_18cb8f:
    call a_18c994
a_18cb94:
    mov r8, 0xffffffffffffffff
a_18cb9b:
    mov rcx, r15
a_18cb9e:
    lea rdx, [rip + d_192ebc]
a_18cba5:
    mov rsi, r12
a_18cba8:
    mov rdi, rbp
a_18cbab:
    call a_18c994
a_18cbb0:
    test r13, r13
a_18cbb3:
    .byte 0x74
    .byte (a_18cbed - . - 1) & 0xff
a_18cbb5:
    mov r8, 0xffffffffffffffff
a_18cbbc:
    mov rcx, r13
a_18cbbf:
    lea rdx, [rip + d_192ec6]
a_18cbc6:
    mov rsi, r12
a_18cbc9:
    mov rdi, rbp
a_18cbcc:
    call a_18c994
a_18cbd1:
    mov r8, 0xffffffffffffffff
a_18cbd8:
    mov rcx, r13
a_18cbdb:
    lea rdx, [rip + d_192ec9]
a_18cbe2:
    mov rsi, r12
a_18cbe5:
    mov rdi, rbp
a_18cbe8:
    call a_18c994
a_18cbed:
    mov esi, dword ptr [rsp + 4]
a_18cbf1:
    mov edx, r14d
a_18cbf4:
    mov rdi, qword ptr [rsp + 8]
a_18cbf9:
    call a_18c890
a_18cbfe:
    add rsp, 0x18
a_18cc02:
    pop rbx
a_18cc03:
    pop rbp
a_18cc04:
    pop r12
a_18cc06:
    pop r13
a_18cc08:
    pop r14
a_18cc0a:
    pop r15
a_18cc0c:
    ret
