/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12ce37, "ax"
    .globl f_sub_12ce37
f_sub_12ce37:
    .globl a_12ce37
a_12ce37:
    push rbp
a_12ce38:
    push rbx
a_12ce39:
    sub rsp, 0x18
a_12ce3d:
    mov rbp, rsi
a_12ce40:
    mov qword ptr [rsp + 8], rdi
a_12ce45:
    mov rbx, rdx
a_12ce48:
    lea rdi, [rsp + 8]
a_12ce4d:
    call qword ptr [rip + d_18a518]
a_12ce53:
    mov rdx, rax
a_12ce56:
    mov eax, dword ptr [rax + 8]
a_12ce59:
    mov ecx, dword ptr [rdx + 4]
a_12ce5c:
    mov esi, dword ptr [rdx + 0x10]
a_12ce5f:
    shl eax, 0xb
a_12ce62:
    shl ecx, 5
a_12ce65:
    add eax, ecx
a_12ce67:
    mov ecx, dword ptr [rdx]
a_12ce69:
    sar ecx, 1
a_12ce6b:
    add eax, ecx
a_12ce6d:
    lea ecx, [rsi + 1]
a_12ce70:
    mov word ptr [rbp], ax
a_12ce74:
    mov eax, dword ptr [rdx + 0x14]
a_12ce77:
    shl ecx, 5
a_12ce7a:
    sub eax, 0x50
a_12ce7d:
    shl eax, 9
a_12ce80:
    add eax, ecx
a_12ce82:
    add eax, dword ptr [rdx + 0xc]
a_12ce85:
    mov word ptr [rbx], ax
a_12ce88:
    add rsp, 0x18
a_12ce8c:
    pop rbx
a_12ce8d:
    pop rbp
a_12ce8e:
    ret
