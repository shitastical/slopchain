/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195268, "ax"
    .globl f_sub_195268
f_sub_195268:
    .globl a_195268
a_195268:
    endbr64
a_19526c:
    push r12
a_19526e:
    mov edi, 0x10
a_195273:
    call qword ptr [rip + d_196ab4]
a_195279:
    mov edi, 0xf0
a_19527e:
    mov dword ptr [rax + 8], 0
a_195285:
    mov r12, rax
a_195288:
    call qword ptr [rip + d_196ab4]
a_19528e:
    mov qword ptr [r12], rax
a_195292:
    mov rax, r12
a_195295:
    pop r12
a_195297:
    ret
