/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1368c2, "ax"
    .globl f_sub_1368c2
f_sub_1368c2:
a_1368c2:
    endbr64
a_1368c6:
    test rdi, rdi
a_1368c9:
    .byte 0x74
    .byte (a_13690d - . - 1) & 0xff
a_1368cb:
    push rbp
a_1368cc:
    cmp dword ptr [rdi + 0x14], 2
a_1368d0:
    mov rbp, rdi
a_1368d3:
    .byte 0x75
    .byte (a_1368da - . - 1) & 0xff
a_1368d5:
    call a_133c98
a_1368da:
    mov eax, dword ptr [rbp + 0x14]
a_1368dd:
    sub eax, 2
a_1368e0:
    cmp eax, 1
a_1368e3:
    .byte 0x77
    .byte (a_1368f5 - . - 1) & 0xff
a_1368e5:
    mov rdi, rbp
a_1368e8:
    call a_12d54a
a_1368ed:
    mov rdi, rbp
a_1368f0:
    call a_133f6c
a_1368f5:
    cmp dword ptr [rbp + 0x14], 1
a_1368f9:
    .byte 0x75
    .byte (a_136903 - . - 1) & 0xff
a_1368fb:
    mov rdi, rbp
a_1368fe:
    call a_1309f9
a_136903:
    mov rdi, rbp
a_136906:
    pop rbp
a_136907:
    jmp qword ptr [rip + d_18a690]
a_13690d:
    ret
