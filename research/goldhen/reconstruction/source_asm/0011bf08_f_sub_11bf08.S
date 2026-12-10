/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bf08, "ax"
    .globl f_sub_11bf08
f_sub_11bf08:
    .globl a_11bf08
a_11bf08:
    endbr64
a_11bf0c:
    push r14
a_11bf0e:
    push r13
a_11bf10:
    push r12
a_11bf12:
    push rbp
a_11bf13:
    push rbx
a_11bf14:
    mov r12, rsi
a_11bf17:
    mov rbx, rdi
a_11bf1a:
    mov r14d, 8
a_11bf20:
    call a_11bc2a
a_11bf25:
    mov r13d, eax
a_11bf28:
    movsxd rbp, r13d
a_11bf2b:
    mov rax, qword ptr [rbx + 8]
a_11bf2f:
    imul rbp, rbp, 0x18
a_11bf33:
    add rax, rbp
a_11bf36:
    cmp dword ptr [rax + 8], 1
a_11bf3a:
    .byte 0x75
    .byte (a_11bf6e - . - 1) & 0xff
a_11bf3c:
    mov rdi, qword ptr [rax]
a_11bf3f:
    mov rsi, r12
a_11bf42:
    call qword ptr [rip + d_18a638]
a_11bf48:
    test eax, eax
a_11bf4a:
    .byte 0x75
    .byte (a_11bf6e - . - 1) & 0xff
a_11bf4c:
    mov rdx, qword ptr [rbx + 8]
a_11bf50:
    add rdx, rbp
a_11bf53:
    mov dword ptr [rdx + 8], 0
a_11bf5a:
    mov qword ptr [rdx + 0x10], 0
a_11bf62:
    mov qword ptr [rdx], 0
a_11bf69:
    dec dword ptr [rbx + 4]
a_11bf6c:
    .byte 0xeb
    .byte (a_11bf82 - . - 1) & 0xff
a_11bf6e:
    lea eax, [r13 + 1]
a_11bf72:
    cdq
a_11bf73:
    idiv dword ptr [rbx]
a_11bf75:
    dec r14d
a_11bf78:
    mov r13d, edx
a_11bf7b:
    .byte 0x75
    .byte (a_11bf28 - . - 1) & 0xff
a_11bf7d:
    mov eax, 0xfffffffd
a_11bf82:
    pop rbx
a_11bf83:
    pop rbp
a_11bf84:
    pop r12
a_11bf86:
    pop r13
a_11bf88:
    pop r14
a_11bf8a:
    ret
