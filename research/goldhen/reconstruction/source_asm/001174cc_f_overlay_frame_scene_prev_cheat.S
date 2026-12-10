/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1174cc, "ax"
    .globl f_overlay_frame_scene_prev_cheat
f_overlay_frame_scene_prev_cheat:
    .globl a_1174cc
a_1174cc:
    endbr64
a_1174d0:
    push r14
a_1174d2:
    push r13
a_1174d4:
    push r12
a_1174d6:
    mov r12, rdi
a_1174d9:
    push rbp
a_1174da:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1174e1:
    push rbx
a_1174e2:
    mov ebx, esi
a_1174e4:
    mov rsi, qword ptr [rip + d_18a958]
a_1174eb:
    lea rdx, [rip + d_1851b4]
a_1174f2:
    call a_11e562
a_1174f7:
    lea rsi, [rip + d_1851bf]
a_1174fe:
    mov rdi, rax
a_117501:
    mov rbp, rax
a_117504:
    call a_138145
a_117509:
    mov rdi, rbp
a_11750c:
    lea rsi, [rip + d_1851c2]
a_117513:
    mov r14, rax
a_117516:
    call a_138145
a_11751b:
    mov rsi, qword ptr [rip + d_18a958]
a_117522:
    lea rdx, [rip + d_1851b9]
a_117529:
    mov rdi, qword ptr [rip + d_18a9b0]
a_117530:
    mov r13, rax
a_117533:
    call a_11e562
a_117538:
    xor r9d, r9d
a_11753b:
    test bl, bl
a_11753d:
    mov rbp, rax
a_117540:
    .byte 0x74
    .byte (a_117553 - . - 1) & 0xff
a_117542:
    lea rdi, [rip + d_1851c5]
a_117549:
    xor eax, eax
a_11754b:
    call a_11e5a2
a_117550:
    mov r9, rax
a_117553:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11755a:
    mov r8, r14
a_11755d:
    lea r14, [rip + d_1851d0]
a_117564:
    mov rcx, r14
a_117567:
    mov rdx, r12
a_11756a:
    mov rsi, rbp
a_11756d:
    call a_1381a0
a_117572:
    xor r9d, r9d
a_117575:
    test bl, bl
a_117577:
    .byte 0x74
    .byte (a_11758a - . - 1) & 0xff
a_117579:
    lea rdi, [rip + d_1851e4]
a_117580:
    xor eax, eax
a_117582:
    call a_11e5a2
a_117587:
    mov r9, rax
a_11758a:
    pop rbx
a_11758b:
    mov r8, r13
a_11758e:
    mov rcx, r14
a_117591:
    mov rdi, qword ptr [rip + d_18a9b0]
a_117598:
    mov rdx, r12
a_11759b:
    mov rsi, rbp
a_11759e:
    pop rbp
a_11759f:
    pop r12
a_1175a1:
    pop r13
a_1175a3:
    pop r14
a_1175a5:
    jmp a_1381a0
