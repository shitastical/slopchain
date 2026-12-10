/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1958cf, "ax"
    .globl f_plugin_sub_1958cf
f_plugin_sub_1958cf:
    .globl a_1958cf
a_1958cf:
    endbr64
a_1958d3:
    test rdi, rdi
a_1958d6:
    .byte 0x74
    .byte (a_195930 - . - 1) & 0xff
a_1958d8:
    push rbp
a_1958d9:
    cmp byte ptr [rdi], 0
a_1958dc:
    mov rbp, rdi
a_1958df:
    .byte 0x75
    .byte (a_1958e5 - . - 1) & 0xff
a_1958e1:
    mov al, 1
a_1958e3:
    .byte 0xeb
    .byte (a_19592e - . - 1) & 0xff
a_1958e5:
    mov edx, 2
a_1958ea:
    lea rsi, [rip + d_1968c6]
a_1958f1:
    call qword ptr [rip + 0x11e5]
a_1958f7:
    test eax, eax
a_1958f9:
    .byte 0x74
    .byte (a_1958e1 - . - 1) & 0xff
a_1958fb:
    mov edx, 4
a_195900:
    lea rsi, [rip + d_1961b9]
a_195907:
    mov rdi, rbp
a_19590a:
    call qword ptr [rip + 0x11cc]
a_195910:
    test eax, eax
a_195912:
    .byte 0x74
    .byte (a_1958e1 - . - 1) & 0xff
a_195914:
    mov edx, 1
a_195919:
    lea rsi, [rip + d_1961be]
a_195920:
    mov rdi, rbp
a_195923:
    call qword ptr [rip + 0x11b3]
a_195929:
    test eax, eax
a_19592b:
    sete al
a_19592e:
    pop rbp
a_19592f:
    ret
a_195930:
    mov al, 1
a_195932:
    ret
