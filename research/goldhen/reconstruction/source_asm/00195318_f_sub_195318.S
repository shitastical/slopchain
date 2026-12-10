/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195318, "ax"
    .globl f_sub_195318
f_sub_195318:
    .globl a_195318
a_195318:
    endbr64
a_19531c:
    cmp byte ptr [rip + d_196a8c], 0
a_195323:
    .byte 0x74
    .byte (a_195336 - . - 1) & 0xff
a_195325:
    inc edi
a_195327:
    .byte 0x75
    .byte (a_195336 - . - 1) & 0xff
a_195329:
    mov byte ptr [rip + d_196a8c], 0
a_195330:
    mov eax, 0x7fffffff
a_195335:
    ret
a_195336:
    or eax, 0xffffffff
a_195339:
    ret
