/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125f50, "ax"
    .globl f_overlay_sce_vsh_shell_top_init
f_overlay_sce_vsh_shell_top_init:
    .globl a_125f50
a_125f50:
    endbr64
a_125f54:
    push r13
a_125f56:
    mov edi, 0x40
a_125f5b:
    push r12
a_125f5d:
    push rbp
a_125f5e:
    call a_11c085
a_125f63:
    lea r12, [rip + d_1853a7]
a_125f6a:
    lea r13, [rip + d_18889e]
a_125f71:
    mov rdi, rax
a_125f74:
    mov rbp, rax
a_125f77:
    call a_118ea8
a_125f7c:
    mov rsi, qword ptr [rip + d_18a9c0]
a_125f83:
    mov rcx, r13
a_125f86:
    push rax
a_125f87:
    lea rax, [rip + d_125bd4]
a_125f8e:
    mov rdx, r12
a_125f91:
    push rax
a_125f92:
    xor r9d, r9d
a_125f95:
    lea r8, [rip + d_188892]
a_125f9c:
    mov rdi, rbp
a_125f9f:
    mov qword ptr [rip + 0xbedda], rbp
a_125fa6:
    call a_118dec
a_125fab:
    mov edi, 0x40
a_125fb0:
    call a_11c085
a_125fb5:
    mov rdi, rax
a_125fb8:
    mov rbp, rax
a_125fbb:
    call a_118ea8
a_125fc0:
    mov rsi, qword ptr [rip + d_18a9c0]
a_125fc7:
    mov rdx, r12
a_125fca:
    mov r9d, 1
a_125fd0:
    lea r8, [rip + d_1888b3]
a_125fd7:
    lea rcx, [rip + d_1888c6]
a_125fde:
    mov rdi, rbp
a_125fe1:
    lea rax, [rip + d_125bdc]
a_125fe8:
    mov qword ptr [rsp], rax
a_125fec:
    mov qword ptr [rip + 0xbed85], rbp
a_125ff3:
    call a_118dec
a_125ff8:
    mov edi, 0x40
a_125ffd:
    call a_11c085
a_126002:
    mov rdi, rax
a_126005:
    mov rbp, rax
a_126008:
    call a_118ea8
a_12600d:
    mov rsi, qword ptr [rip + d_18a9c0]
a_126014:
    mov rcx, r13
a_126017:
    mov rdx, r12
a_12601a:
    xor r9d, r9d
a_12601d:
    lea r8, [rip + d_1888db]
a_126024:
    mov rdi, rbp
a_126027:
    lea rax, [rip + d_125be8]
a_12602e:
    mov qword ptr [rsp], rax
a_126032:
    mov qword ptr [rip + 0xbed37], rbp
a_126039:
    call a_118dec
a_12603e:
    mov edi, 0x40
a_126043:
    call a_11c085
a_126048:
    mov esi, 1
a_12604d:
    mov rdi, rax
a_126050:
    mov rbp, rax
a_126053:
    call a_118ef4
a_126058:
    mov rsi, qword ptr [rip + d_18a9c0]
a_12605f:
    mov rcx, r13
a_126062:
    mov rdx, r12
a_126065:
    xor r9d, r9d
a_126068:
    lea r8, [rip + d_1888e8]
a_12606f:
    mov rdi, rbp
a_126072:
    lea rax, [rip + d_12617c]
a_126079:
    mov qword ptr [rsp], rax
a_12607d:
    lea r13, [rip + d_1888fd]
a_126084:
    mov qword ptr [rip + 0xbecdd], rbp
a_12608b:
    call a_118dec
a_126090:
    mov edi, 0x40
a_126095:
    call a_11c085
a_12609a:
    mov rdi, rax
a_12609d:
    mov rbp, rax
a_1260a0:
    call a_118ea8
a_1260a5:
    mov rsi, qword ptr [rip + d_18a9c0]
a_1260ac:
    mov rcx, r13
a_1260af:
    mov rdx, r12
a_1260b2:
    mov r9d, 1
a_1260b8:
    lea r8, [rip + d_1888f1]
a_1260bf:
    mov rdi, rbp
a_1260c2:
    lea rax, [rip + d_125bfa]
a_1260c9:
    mov qword ptr [rsp], rax
a_1260cd:
    mov qword ptr [rip + 0xbec8c], rbp
a_1260d4:
    call a_118dec
a_1260d9:
    mov edi, 0x40
a_1260de:
    call a_11c085
a_1260e3:
    mov rdi, rax
a_1260e6:
    mov rbp, rax
a_1260e9:
    call a_118ea8
a_1260ee:
    mov rsi, qword ptr [rip + d_18a9c0]
a_1260f5:
    mov rdx, r12
a_1260f8:
    mov r9d, 6
a_1260fe:
    lea r8, [rip + d_18890c]
a_126105:
    lea rcx, [rip + d_1887fe]
a_12610c:
    mov rdi, rbp
a_12610f:
    lea rax, [rip + d_125c00]
a_126116:
    mov qword ptr [rsp], rax
a_12611a:
    mov qword ptr [rip + 0xbec37], rbp
a_126121:
    call a_118dec
a_126126:
    mov edi, 0x40
a_12612b:
    call a_11c085
a_126130:
    mov rdi, rax
a_126133:
    mov rbp, rax
a_126136:
    call a_118ea8
a_12613b:
    mov rsi, qword ptr [rip + d_18a9c0]
a_126142:
    mov rcx, r13
a_126145:
    mov rdx, r12
a_126148:
    lea rax, [rip + d_125be2]
a_12614f:
    mov rdi, rbp
a_126152:
    mov r9d, 5
a_126158:
    lea r8, [rip + d_188915]
a_12615f:
    mov qword ptr [rip + 0xbebea], rbp
a_126166:
    mov qword ptr [rsp], rax
a_12616a:
    call a_118dec
a_12616f:
    pop rdx
a_126170:
    pop rcx
a_126171:
    pop rbp
a_126172:
    pop r12
a_126174:
    pop r13
a_126176:
    jmp a_125e10
