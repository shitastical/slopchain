/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121498, "ax"
    .globl f_gold_hen_cache0001_plugins
f_gold_hen_cache0001_plugins:
a_121498:
    endbr64
a_12149c:
    lea rdi, [rip + d_184d53]
a_1214a3:
    push rax
a_1214a4:
    xor eax, eax
a_1214a6:
    call a_127a03
a_1214ab:
    lea rdi, [rip + d_187cb5]
a_1214b2:
    xor eax, eax
a_1214b4:
    call a_127a03
a_1214b9:
    lea rdi, [rip + d_187b59]
a_1214c0:
    xor eax, eax
a_1214c2:
    call a_127a03
a_1214c7:
    movsxd rdx, dword ptr [rip + d_1828f0]
a_1214ce:
    lea rsi, [rip + d_16d300]
a_1214d5:
    lea rdi, [rip + d_187cca]
a_1214dc:
    call a_127bea
a_1214e1:
    movsxd rdx, dword ptr [rip + d_16d2fc]
a_1214e8:
    lea rsi, [rip + d_16a154]
a_1214ef:
    pop rcx
a_1214f0:
    lea rdi, [rip + d_187879]
a_1214f7:
    jmp a_127bea
