/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_139033, "ax"
    .globl f_sub_139033
f_sub_139033:
    .globl a_139033
a_139033:
    endbr64
a_139037:
    push r14
a_139039:
    push r13
a_13903b:
    mov r13, rdx
a_13903e:
    push r12
a_139040:
    mov rdx, rcx
a_139043:
    push rbp
a_139044:
    mov ecx, 3
a_139049:
    push r10
a_13904b:
    mov rbp, r8
a_13904e:
    mov r14d, dword ptr [rsp + 0x30]
a_139053:
    mov r12, r9
a_139056:
    call a_11e7be
a_13905b:
    test rax, rax
a_13905e:
    .byte 0x74
    .byte (a_13908f - . - 1) & 0xff
a_139060:
    test r13, r13
a_139063:
    .byte 0x74
    .byte (a_13907c - . - 1) & 0xff
a_139065:
    pop r8
a_139067:
    mov ecx, r14d
a_13906a:
    mov rdx, r12
a_13906d:
    mov rsi, rbp
a_139070:
    mov rdi, r13
a_139073:
    pop rbp
a_139074:
    pop r12
a_139076:
    pop r13
a_139078:
    pop r14
a_13907a:
    jmp rax
a_13907c:
    pop rcx
a_13907d:
    mov edx, r14d
a_139080:
    mov rsi, r12
a_139083:
    mov rdi, rbp
a_139086:
    pop rbp
a_139087:
    pop r12
a_139089:
    pop r13
a_13908b:
    pop r14
a_13908d:
    jmp rax
a_13908f:
    pop rax
a_139090:
    pop rbp
a_139091:
    pop r12
a_139093:
    pop r13
a_139095:
    pop r14
a_139097:
    ret
