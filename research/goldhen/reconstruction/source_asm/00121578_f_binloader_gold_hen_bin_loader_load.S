/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121578, "ax"
    .globl f_binloader_gold_hen_bin_loader_load
f_binloader_gold_hen_bin_loader_load:
    .globl a_121578
a_121578:
    endbr64
a_12157c:
    push rbx
a_12157d:
    lea rsi, [rip + d_187cf9]
a_121584:
    sub rsp, 0x10
a_121588:
    mov ebx, edi
a_12158a:
    lea rdi, [rsp + 8]
a_12158f:
    call qword ptr [rip + d_18a828]
a_121595:
    test eax, eax
a_121597:
    .byte 0x79
    .byte (a_1215b7 - . - 1) & 0xff
a_121599:
    mov byte ptr [rip + d_18aa48], 0
a_1215a0:
    call a_121f44
a_1215a5:
    test bl, bl
a_1215a7:
    .byte 0x74
    .byte (a_1215d8 - . - 1) & 0xff
a_1215a9:
    lea rdi, [rip + d_186bca]
a_1215b0:
    call a_1272e0
a_1215b5:
    .byte 0xeb
    .byte (a_1215d8 - . - 1) & 0xff
a_1215b7:
    cmp byte ptr [rip + d_18aa48], 0
a_1215be:
    mov esi, 1
a_1215c3:
    mov rax, qword ptr [rip + d_18a820]
a_1215ca:
    mov rdi, qword ptr [rsp + 8]
a_1215cf:
    .byte 0x75
    .byte (a_1215d6 - . - 1) & 0xff
a_1215d1:
    mov esi, 0x10
a_1215d6:
    call rax
a_1215d8:
    add rsp, 0x10
a_1215dc:
    pop rbx
a_1215dd:
    ret
