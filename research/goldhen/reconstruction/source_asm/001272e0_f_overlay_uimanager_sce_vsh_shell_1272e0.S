/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1272e0, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_1272e0
f_overlay_uimanager_sce_vsh_shell_1272e0:
    .globl a_1272e0
a_1272e0:
    endbr64
a_1272e4:
    push r13
a_1272e6:
    mov r13, rdi
a_1272e9:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1272f0:
    push r12
a_1272f2:
    lea rdx, [rip + d_187768]
a_1272f9:
    push rbp
a_1272fa:
    lea rsi, [rip + d_1876b9]
a_127301:
    call a_11e562
a_127306:
    lea rsi, [rip + d_18703d]
a_12730d:
    mov rdi, rax
a_127310:
    mov rbp, rax
a_127313:
    call a_11e84e
a_127318:
    test rax, rax
a_12731b:
    .byte 0x74
    .byte (a_12734b - . - 1) & 0xff
a_12731d:
    mov r12, rax
a_127320:
    mov rdi, r13
a_127323:
    xor eax, eax
a_127325:
    call a_11e5a2
a_12732a:
    mov rdx, r12
a_12732d:
    mov rsi, rbp
a_127330:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127337:
    mov r8, rax
a_12733a:
    pop rbp
a_12733b:
    lea rcx, [rip + d_188c0b]
a_127342:
    pop r12
a_127344:
    pop r13
a_127346:
    jmp a_1390bf
a_12734b:
    pop rbp
a_12734c:
    pop r12
a_12734e:
    pop r13
a_127350:
    ret
