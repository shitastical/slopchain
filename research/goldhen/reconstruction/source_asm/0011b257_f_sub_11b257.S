/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b257, "ax"
    .globl f_sub_11b257
f_sub_11b257:
    .globl a_11b257
a_11b257:
    endbr64
a_11b25b:
    push rbp
a_11b25c:
    push rbx
a_11b25d:
    sub rsp, 0x18
a_11b261:
    movsxd rbx, edi
a_11b264:
    lea rbp, [rsp + 8]
a_11b269:
    mov edx, 8
a_11b26e:
    mov rdi, rbp
a_11b271:
    xor esi, esi
a_11b273:
    call qword ptr [rip + d_18a650]
a_11b279:
    mov rsi, rbp
a_11b27c:
    mov edi, 1
a_11b281:
    mov qword ptr [rsp + 8], rbx
a_11b286:
    call a_11b214
a_11b28b:
    add rsp, 0x18
a_11b28f:
    pop rbx
a_11b290:
    pop rbp
a_11b291:
    ret
