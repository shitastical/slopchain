/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e31a, "ax"
    .globl f_sce_vsh_orbis_metadata
f_sce_vsh_orbis_metadata:
a_11e31a:
    endbr64
a_11e31e:
    push r12
a_11e320:
    push rbp
a_11e321:
    push rbx
a_11e322:
    mov rbx, rdi
a_11e325:
    mov rdi, qword ptr [rip + d_18a980]
a_11e32c:
    lea rbp, [rip + d_186fb8]
a_11e333:
    mov r12, rsi
a_11e336:
    lea rdx, [rip + d_187021]
a_11e33d:
    mov rsi, rbp
a_11e340:
    call a_11e562
a_11e345:
    test rax, rax
a_11e348:
    mov qword ptr [rbx], rax
a_11e34b:
    .byte 0x74
    .byte (a_11e3c9 - . - 1) & 0xff
a_11e34d:
    mov rdi, qword ptr [rip + d_18a980]
a_11e354:
    lea rdx, [rip + d_185789]
a_11e35b:
    mov rsi, rbp
a_11e35e:
    call a_11e562
a_11e363:
    test rax, rax
a_11e366:
    mov qword ptr [rbx + 8], rax
a_11e36a:
    .byte 0x74
    .byte (a_11e3c9 - . - 1) & 0xff
a_11e36c:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e373:
    lea rdx, [rip + d_186fdb]
a_11e37a:
    lea rsi, [rip + d_186fec]
a_11e381:
    call a_11e562
a_11e386:
    test rax, rax
a_11e389:
    mov rbp, rax
a_11e38c:
    .byte 0x74
    .byte (a_11e3c9 - . - 1) & 0xff
a_11e38e:
    mov rdi, r12
a_11e391:
    xor eax, eax
a_11e393:
    call a_11e5a2
a_11e398:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e39f:
    lea rdx, [rip + d_185e3f]
a_11e3a6:
    mov ecx, 1
a_11e3ab:
    mov rsi, rbp
a_11e3ae:
    mov r12, rax
a_11e3b1:
    call a_11e7be
a_11e3b6:
    xor edx, edx
a_11e3b8:
    test rax, rax
a_11e3bb:
    .byte 0x74
    .byte (a_11e3c5 - . - 1) & 0xff
a_11e3bd:
    mov rdi, r12
a_11e3c0:
    call rax
a_11e3c2:
    mov rdx, rax
a_11e3c5:
    mov qword ptr [rbx + 0x10], rdx
a_11e3c9:
    pop rbx
a_11e3ca:
    pop rbp
a_11e3cb:
    pop r12
a_11e3cd:
    ret
