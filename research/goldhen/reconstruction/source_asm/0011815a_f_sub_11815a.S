/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11815a, "ax"
    .globl f_sub_11815a
f_sub_11815a:
    .globl a_11815a
a_11815a:
    endbr64
a_11815e:
    push rbp
a_11815f:
    push rbx
a_118160:
    push r8
a_118162:
    mov rbx, rcx
a_118165:
    call a_11810b
a_11816a:
    mov rbp, rax
a_11816d:
    xor eax, eax
a_11816f:
    test rbp, rbp
a_118172:
    .byte 0x74
    .byte (a_1181ba - . - 1) & 0xff
a_118174:
    lea rsi, [rip + d_1888ee]
a_11817b:
    mov rdi, rbp
a_11817e:
    call qword ptr [rip + d_18a608]
a_118184:
    test eax, eax
a_118186:
    .byte 0x75
    .byte (a_11818d - . - 1) & 0xff
a_118188:
    mov byte ptr [rbx], 1
a_11818b:
    .byte 0xeb
    .byte (a_1181b8 - . - 1) & 0xff
a_11818d:
    lea rsi, [rip + d_1852c4]
a_118194:
    mov rdi, rbp
a_118197:
    call qword ptr [rip + d_18a608]
a_11819d:
    test eax, eax
a_11819f:
    .byte 0x74
    .byte (a_118188 - . - 1) & 0xff
a_1181a1:
    lea rsi, [rip + d_187cc8]
a_1181a8:
    mov rdi, rbp
a_1181ab:
    call qword ptr [rip + d_18a608]
a_1181b1:
    test eax, eax
a_1181b3:
    .byte 0x74
    .byte (a_118188 - . - 1) & 0xff
a_1181b5:
    mov byte ptr [rbx], 0
a_1181b8:
    mov al, 1
a_1181ba:
    pop rdx
a_1181bb:
    pop rbx
a_1181bc:
    pop rbp
a_1181bd:
    ret
