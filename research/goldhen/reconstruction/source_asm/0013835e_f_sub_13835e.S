/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13835e, "ax"
    .globl f_sub_13835e
f_sub_13835e:
    .globl a_13835e
a_13835e:
    endbr64
a_138362:
    push r12
a_138364:
    push rbp
a_138365:
    mov r12, rdx
a_138368:
    push r9
a_13836a:
    mov rdx, rcx
a_13836d:
    mov ecx, 1
a_138372:
    mov ebp, r8d
a_138375:
    call a_11e7be
a_13837a:
    test rax, rax
a_13837d:
    .byte 0x74
    .byte (a_138397 - . - 1) & 0xff
a_13837f:
    test r12, r12
a_138382:
    .byte 0x74
    .byte (a_13838f - . - 1) & 0xff
a_138384:
    pop rcx
a_138385:
    mov esi, ebp
a_138387:
    mov rdi, r12
a_13838a:
    pop rbp
a_13838b:
    pop r12
a_13838d:
    jmp rax
a_13838f:
    pop rdx
a_138390:
    mov edi, ebp
a_138392:
    pop rbp
a_138393:
    pop r12
a_138395:
    jmp rax
a_138397:
    pop rax
a_138398:
    pop rbp
a_138399:
    pop r12
a_13839b:
    ret
