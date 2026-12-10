/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12c0a8, "ax"
    .globl f_sub_12c0a8
f_sub_12c0a8:
    .globl a_12c0a8
a_12c0a8:
    push r15
a_12c0aa:
    push r14
a_12c0ac:
    push r13
a_12c0ae:
    push r12
a_12c0b0:
    push rbp
a_12c0b1:
    push rbx
a_12c0b2:
    sub rsp, 0x18
a_12c0b6:
    mov rbp, rcx
a_12c0b9:
    mov r10d, dword ptr [rsp + 0x58]
a_12c0be:
    mov r12, r8
a_12c0c1:
    mov ecx, dword ptr [rsp + 0x50]
a_12c0c5:
    mov r15d, r9d
a_12c0c8:
    mov r8d, dword ptr [rsp + 0x68]
a_12c0cd:
    mov rbx, rdi
a_12c0d0:
    mov r9d, dword ptr [rsp + 0x60]
a_12c0d5:
    mov r14d, esi
a_12c0d8:
    mov dword ptr [rsp + 8], r10d
a_12c0dd:
    mov dword ptr [rsp + 0xc], ecx
a_12c0e1:
    mov r13d, edx
a_12c0e4:
    mov dword ptr [rsp], r8d
a_12c0e8:
    xor esi, esi
a_12c0ea:
    mov dword ptr [rsp + 4], r9d
a_12c0ef:
    mov edx, 0x1e
a_12c0f4:
    call qword ptr [rip + d_18a650]
a_12c0fa:
    mov ecx, dword ptr [rsp + 0xc]
a_12c0fe:
    mov dword ptr [rbx + 0xe], r15d
a_12c102:
    mov r10d, dword ptr [rsp + 8]
a_12c107:
    mov word ptr [rbx + 0x1a], r14w
a_12c10c:
    mov r9d, dword ptr [rsp + 4]
a_12c111:
    mov word ptr [rbx + 0x1c], r13w
a_12c116:
    mov r8d, dword ptr [rsp]
a_12c11a:
    mov dword ptr [rbx], 0x4034b50
a_12c120:
    mov eax, ecx
a_12c122:
    neg ax
a_12c125:
    mov byte ptr [rbx + 5], 0
a_12c129:
    sbb eax, eax
a_12c12b:
    mov word ptr [rbx + 6], r10w
a_12c130:
    and eax, 0x14
a_12c133:
    mov word ptr [rbx + 8], cx
a_12c137:
    mov byte ptr [rbx + 4], al
a_12c13a:
    mov eax, 0xffffffff
a_12c13f:
    cmp r12, rax
a_12c142:
    mov word ptr [rbx + 0xa], r9w
a_12c147:
    cmova r12, rax
a_12c14b:
    cmp rbp, rax
a_12c14e:
    cmova rbp, rax
a_12c152:
    mov dword ptr [rbx + 0x12], r12d
a_12c156:
    mov dword ptr [rbx + 0x16], ebp
a_12c159:
    mov eax, 1
a_12c15e:
    mov word ptr [rbx + 0xc], r8w
a_12c163:
    add rsp, 0x18
a_12c167:
    pop rbx
a_12c168:
    pop rbp
a_12c169:
    pop r12
a_12c16b:
    pop r13
a_12c16d:
    pop r14
a_12c16f:
    pop r15
a_12c171:
    ret
