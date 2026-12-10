/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19931c, "ax"
    .globl f_libkernel_sprx
f_libkernel_sprx:
a_19931c:
    endbr64
a_199320:
    push r12
a_199322:
    push rbp
a_199323:
    push rbx
a_199324:
    xor r8d, r8d
a_199327:
    sub rsp, 0x10
a_19932b:
    xor edx, edx
a_19932d:
    lea r12, [rsp + 0xc]
a_199332:
    xor eax, eax
a_199334:
    mov rcx, r12
a_199337:
    lea rsi, [rip + d_19a01c]
a_19933e:
    mov edi, 0x252
a_199343:
    mov dword ptr [rsp + 0xc], 0
a_19934b:
    call a_19a00e
