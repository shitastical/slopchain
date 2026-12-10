/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12637e, "ax"
    .globl f_sub_12637e
f_sub_12637e:
a_12637e:
    endbr64
a_126382:
    push rbp
a_126383:
    mov rbp, qword ptr [rip + 0xbea0e]
a_12638a:
    test rbp, rbp
a_12638d:
    .byte 0x74
    .byte (a_12639f - . - 1) & 0xff
a_12638f:
    mov rdi, rbp
a_126392:
    call a_118f40
a_126397:
    mov rdi, rbp
a_12639a:
    call a_11c095
a_12639f:
    mov rbp, qword ptr [rip + 0xbe9ea]
a_1263a6:
    test rbp, rbp
a_1263a9:
    .byte 0x74
    .byte (a_1263bb - . - 1) & 0xff
a_1263ab:
    mov rdi, rbp
a_1263ae:
    call a_118f40
a_1263b3:
    mov rdi, rbp
a_1263b6:
    call a_11c095
a_1263bb:
    mov rbp, qword ptr [rip + 0xbe9c6]
a_1263c2:
    test rbp, rbp
a_1263c5:
    .byte 0x74
    .byte (a_1263d8 - . - 1) & 0xff
a_1263c7:
    mov rdi, rbp
a_1263ca:
    call a_118f40
a_1263cf:
    mov rdi, rbp
a_1263d2:
    pop rbp
a_1263d3:
    jmp a_11c095
a_1263d8:
    pop rbp
a_1263d9:
    ret
