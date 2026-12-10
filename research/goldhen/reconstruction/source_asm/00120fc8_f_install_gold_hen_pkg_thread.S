/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120fc8, "ax"
    .globl f_install_gold_hen_pkg_thread
f_install_gold_hen_pkg_thread:
a_120fc8:
    endbr64
a_120fcc:
    sub rsp, 0x18
a_120fd0:
    mov rcx, rdi
a_120fd3:
    lea r8, [rip + d_187aaf]
a_120fda:
    lea rdi, [rsp + 8]
a_120fdf:
    lea rdx, [rip - 0x13a]
a_120fe6:
    xor esi, esi
a_120fe8:
    call qword ptr [rip + d_18a7b8]
a_120fee:
    mov rdi, qword ptr [rsp + 8]
a_120ff3:
    call qword ptr [rip + d_18a7b0]
a_120ff9:
    add rsp, 0x18
a_120ffd:
    ret
