/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128357, "ax"
    .globl f_certificate_verify
f_certificate_verify:
    .globl a_128357
a_128357:
    endbr64
a_12835b:
    test rdi, rdi
a_12835e:
    .byte 0x74
    .byte (a_128375 - . - 1) & 0xff
a_128360:
    lea rsi, [rip + d_188d78]
a_128367:
    push rax
a_128368:
    call a_127e37
a_12836d:
    pop rdx
a_12836e:
    test rax, rax
a_128371:
    setne al
a_128374:
    ret
a_128375:
    xor eax, eax
a_128377:
    ret
