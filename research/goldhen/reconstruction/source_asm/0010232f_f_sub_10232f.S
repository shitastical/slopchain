/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10232f, "ax"
    .globl f_sub_10232f
f_sub_10232f:
a_10232f:
    endbr64
a_102333:
    push rbx
a_102334:
    mov rbx, rdi
a_102337:
    call qword ptr [rip + 0x9a613]
a_10233d:
    test rax, rax
a_102340:
    .byte 0x75
    .byte (a_102349 - . - 1) & 0xff
a_102342:
    mov eax, 1
a_102347:
    .byte 0xeb
    .byte (a_102373 - . - 1) & 0xff
a_102349:
    cmp qword ptr [rbx + 0x20], 0
a_10234e:
    .byte 0x74
    .byte (a_102342 - . - 1) & 0xff
a_102350:
    mov rdi, rbx
a_102353:
    call a_103965
a_102358:
    test rax, rax
a_10235b:
    mov rdi, rax
a_10235e:
    .byte 0x74
    .byte (a_102342 - . - 1) & 0xff
a_102360:
    mov rsi, qword ptr [rbx + 0x20]
a_102364:
    xor edx, edx
a_102366:
    call a_1046d5
a_10236b:
    cdqe
a_10236d:
    mov qword ptr [rbx + 0x28], rax
a_102371:
    xor eax, eax
a_102373:
    pop rbx
a_102374:
    ret
