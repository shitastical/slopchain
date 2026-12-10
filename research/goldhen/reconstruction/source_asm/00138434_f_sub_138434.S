/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138434, "ax"
    .globl f_sub_138434
f_sub_138434:
    .globl a_138434
a_138434:
    endbr64
a_138438:
    push r12
a_13843a:
    push rbp
a_13843b:
    mov r12, rdx
a_13843e:
    push r9
a_138440:
    mov rdx, rcx
a_138443:
    mov ecx, 1
a_138448:
    mov ebp, r8d
a_13844b:
    call a_11e7be
a_138450:
    test rax, rax
a_138453:
    .byte 0x74
    .byte (a_13846e - . - 1) & 0xff
a_138455:
    test r12, r12
a_138458:
    .byte 0x74
    .byte (a_138466 - . - 1) & 0xff
a_13845a:
    pop r8
a_13845c:
    mov esi, ebp
a_13845e:
    mov rdi, r12
a_138461:
    pop rbp
a_138462:
    pop r12
a_138464:
    jmp rax
a_138466:
    pop rcx
a_138467:
    mov edi, ebp
a_138469:
    pop rbp
a_13846a:
    pop r12
a_13846c:
    jmp rax
a_13846e:
    pop rdx
a_13846f:
    xor eax, eax
a_138471:
    pop rbp
a_138472:
    pop r12
a_138474:
    ret
