/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1022d8, "ax"
    .globl f_sub_1022d8
f_sub_1022d8:
a_1022d8:
    endbr64
a_1022dc:
    push rbp
a_1022dd:
    push rbx
a_1022de:
    mov rbx, rdi
a_1022e1:
    push rcx
a_1022e2:
    call qword ptr [rip + 0x9a668]
a_1022e8:
    test rax, rax
a_1022eb:
    .byte 0x75
    .byte (a_1022f4 - . - 1) & 0xff
a_1022ed:
    mov eax, 1
a_1022f2:
    .byte 0xeb
    .byte (a_10232b - . - 1) & 0xff
a_1022f4:
    lea rbp, [rbx + 0x20]
a_1022f8:
    mov rdi, rbp
a_1022fb:
    call qword ptr [rip + 0x9a64f]
a_102301:
    test rax, rax
a_102304:
    .byte 0x74
    .byte (a_1022ed - . - 1) & 0xff
a_102306:
    mov rdi, rbx
a_102309:
    call a_103965
a_10230e:
    test rax, rax
a_102311:
    mov rdi, rax
a_102314:
    .byte 0x74
    .byte (a_1022ed - . - 1) & 0xff
a_102316:
    xor edx, edx
a_102318:
    mov rsi, rbp
a_10231b:
    call a_104425
a_102320:
    cdqe
a_102322:
    mov qword ptr [rbx + 0x84], rax
a_102329:
    xor eax, eax
a_10232b:
    pop rdx
a_10232c:
    pop rbx
a_10232d:
    pop rbp
a_10232e:
    ret
