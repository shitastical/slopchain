/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_110437, "ax"
    .globl f_sub_110437
f_sub_110437:
a_110437:
    endbr64
a_11043b:
    movabs rdx, 0x1b4c40001b4bc
a_110445:
    mov dword ptr [rdi], 0x430bc7
a_11044b:
    mov word ptr [rdi + 4], 0x3beb
a_110451:
    mov rax, rdi
a_110454:
    mov qword ptr [rdi + 8], rdx
a_110458:
    mov dword ptr [rdi + 0x10], 0x25e1cd
a_11045f:
    ret
