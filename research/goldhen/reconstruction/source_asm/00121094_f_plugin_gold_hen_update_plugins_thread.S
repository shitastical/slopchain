/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121094, "ax"
    .globl f_plugin_gold_hen_update_plugins_thread
f_plugin_gold_hen_update_plugins_thread:
a_121094:
    endbr64
a_121098:
    cmp byte ptr [rip + d_18aa20], 0
a_12109f:
    .byte 0x75
    .byte (a_1210e3 - . - 1) & 0xff
a_1210a1:
    mov eax, 1
a_1210a6:
    sub rsp, 0x18
a_1210aa:
    shl rax, 0x20
a_1210ae:
    mov byte ptr [rip + d_18aa20], 1
a_1210b5:
    mov qword ptr [rip + d_18aa18], rax
a_1210bc:
    lea rdi, [rsp + 8]
a_1210c1:
    lea r8, [rip + d_187aca]
a_1210c8:
    lea rcx, [rip + d_18aa18]
a_1210cf:
    lea rdx, [rip + 0x188]
a_1210d6:
    xor esi, esi
a_1210d8:
    call qword ptr [rip + d_18a7b8]
a_1210de:
    add rsp, 0x18
a_1210e2:
    ret
a_1210e3:
    ret
