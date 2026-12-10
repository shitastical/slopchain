/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1183b4, "ax"
    .globl f_overlay_area_manager_sce_vsh
f_overlay_area_manager_sce_vsh:
a_1183b4:
    endbr64
a_1183b8:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1183bf:
    push rbp
a_1183c0:
    lea rdx, [rip + d_185393]
a_1183c7:
    lea rsi, [rip + d_1853a7]
a_1183ce:
    call a_11e562
a_1183d3:
    mov esi, 0xa
a_1183d8:
    mov rdi, rax
a_1183db:
    mov rbp, rax
a_1183de:
    call a_11e90e
a_1183e3:
    test rax, rax
a_1183e6:
    .byte 0x74
    .byte (a_11844f - . - 1) & 0xff
a_1183e8:
    lea rdx, [rip + d_1853bf]
a_1183ef:
    mov rdi, rbp
a_1183f2:
    mov rsi, rax
a_1183f5:
    call a_1384c3
a_1183fa:
    lea rsi, [rip + d_1853c7]
a_118401:
    mov rdi, rax
a_118404:
    call a_138475
a_118409:
    mov rbp, rax
a_11840c:
    mov rdi, rax
a_11840f:
    call qword ptr [rip + d_18a438]
a_118415:
    cmp rax, 1
a_118419:
    .byte 0x76
    .byte (a_11844f - . - 1) & 0xff
a_11841b:
    xor edx, edx
a_11841d:
    mov esi, 8
a_118422:
    mov rdi, rbp
a_118425:
    call qword ptr [rip + d_18a428]
a_11842b:
    mov rdi, qword ptr [rax]
a_11842e:
    call a_1181e2
a_118433:
    mov rdi, rbp
a_118436:
    mov edx, 1
a_11843b:
    mov esi, 8
a_118440:
    call qword ptr [rip + d_18a428]
a_118446:
    pop rbp
a_118447:
    mov rdi, qword ptr [rax]
a_11844a:
    jmp a_1181e2
a_11844f:
    pop rbp
a_118450:
    ret
