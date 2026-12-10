/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d7fd, "ax"
    .globl f_sysinfo_goldhen_game_overlay_scanlines
f_sysinfo_goldhen_game_overlay_scanlines:
a_11d7fd:
    endbr64
a_11d801:
    push rbp
a_11d802:
    mov rbp, rdi
a_11d805:
    sub rsp, 0x10
a_11d809:
    lea rdi, [rip + d_186879]
a_11d810:
    mov qword ptr [rsp + 8], rsi
a_11d815:
    mov qword ptr [rsp], rdx
a_11d819:
    call a_1272e0
a_11d81e:
    mov rdx, qword ptr [rsp]
a_11d822:
    mov rdi, rbp
a_11d825:
    mov rsi, qword ptr [rsp + 8]
a_11d82a:
    add rsp, 0x10
a_11d82e:
    pop rbp
a_11d82f:
    jmp a_11a796
