/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137db3, "ax"
    .globl f_patches_xml
f_patches_xml:
    .globl a_137db3
a_137db3:
    endbr64
a_137db7:
    push r12
a_137db9:
    push rbp
a_137dba:
    sub rsp, 0x48
a_137dbe:
    lea rax, [rip + d_185784]
a_137dc5:
    mov rbp, rdi
a_137dc8:
    mov r10, rcx
a_137dcb:
    mov qword ptr [rsp], rax
a_137dcf:
    lea rdi, [rsp + 0x10]
a_137dd4:
    xor eax, eax
a_137dd6:
    mov ecx, 0xc
a_137ddb:
    .byte 0xf3, 0xab
a_137ddd:
    mov rax, rsp
a_137de0:
    mov qword ptr [rsp + 0x28], r8
a_137de5:
    mov qword ptr [rsp + 8], rax
a_137dea:
    lea r8, [rsp + 8]
a_137def:
    mov rdi, rbp
a_137df2:
    lea rax, [rip + d_18914d]
a_137df9:
    mov rcx, r10
a_137dfc:
    mov dword ptr [rsp + 0x30], r9d
a_137e01:
    mov dword ptr [rsp + 0x10], 1
a_137e09:
    mov qword ptr [rsp + 0x18], rax
a_137e0e:
    mov dword ptr [rsp + 0x38], 1
a_137e16:
    mov byte ptr [rsp + 0x21], 1
a_137e1b:
    mov byte ptr [rsp + 0x34], 1
a_137e20:
    call a_136100
a_137e25:
    mov rdi, rbp
a_137e28:
    mov r12d, eax
a_137e2b:
    call a_1309f9
a_137e30:
    test eax, eax
a_137e32:
    mov eax, 0xffffffe7
a_137e37:
    cmove r12d, eax
a_137e3b:
    add rsp, 0x48
a_137e3f:
    mov eax, r12d
a_137e42:
    pop rbp
a_137e43:
    pop r12
a_137e45:
    ret
