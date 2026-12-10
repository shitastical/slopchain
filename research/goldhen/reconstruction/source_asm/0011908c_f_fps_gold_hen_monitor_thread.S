/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11908c, "ax"
    .globl f_fps_gold_hen_monitor_thread
f_fps_gold_hen_monitor_thread:
    .globl a_11908c
a_11908c:
    endbr64
a_119090:
    push rbp
a_119091:
    sub rsp, 0x10
a_119095:
    mov qword ptr [rip + d_189730], 0
a_1190a0:
    mov rbp, rsp
a_1190a3:
    mov byte ptr [rip + d_18972c], 1
a_1190aa:
    mov rdi, rbp
a_1190ad:
    call qword ptr [rip + d_18a7c8]
a_1190b3:
    mov esi, 0x80000
a_1190b8:
    mov rdi, rbp
a_1190bb:
    call qword ptr [rip + d_18a7c0]
a_1190c1:
    cmp byte ptr [rip + d_18aa65], 0
a_1190c8:
    .byte 0x74
    .byte (a_1190e8 - . - 1) & 0xff
a_1190ca:
    lea rdi, [rsp + 8]
a_1190cf:
    lea r8, [rip + d_1854f2]
a_1190d6:
    xor ecx, ecx
a_1190d8:
    lea rdx, [rip + d_118f98]
a_1190df:
    mov rsi, rbp
a_1190e2:
    call qword ptr [rip + d_18a7b8]
a_1190e8:
    add rsp, 0x10
a_1190ec:
    pop rbp
a_1190ed:
    ret
