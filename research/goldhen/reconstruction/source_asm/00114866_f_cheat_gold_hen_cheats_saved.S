/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114866, "ax"
    .globl f_cheat_gold_hen_cheats_saved
f_cheat_gold_hen_cheats_saved:
    .globl a_114866
a_114866:
    endbr64
a_11486a:
    push rbp
a_11486b:
    mov rbp, rdi
a_11486e:
    sub rsp, 0x110
a_114875:
    lea r8, [rsp + 0x10]
a_11487a:
    mov rdi, r8
a_11487d:
    mov qword ptr [rsp + 8], r8
a_114882:
    call a_1147fa
a_114887:
    mov r8, qword ptr [rsp + 8]
a_11488c:
    mov rdi, rbp
a_11488f:
    lea rcx, [rip + d_184f66]
a_114896:
    lea rdx, [rip + d_184fc6]
a_11489d:
    mov esi, 0x100
a_1148a2:
    xor eax, eax
a_1148a4:
    call qword ptr [rip + d_18a668]
a_1148aa:
    add rsp, 0x110
a_1148b1:
    pop rbp
a_1148b2:
    ret
