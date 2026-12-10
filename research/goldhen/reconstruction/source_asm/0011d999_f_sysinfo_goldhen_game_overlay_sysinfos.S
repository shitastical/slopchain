/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d999, "ax"
    .globl f_sysinfo_goldhen_game_overlay_sysinfos
f_sysinfo_goldhen_game_overlay_sysinfos:
a_11d999:
    endbr64
a_11d99d:
    push rbp
a_11d99e:
    mov rbp, rdi
a_11d9a1:
    sub rsp, 0x10
a_11d9a5:
    lea rdi, [rip + d_18691f]
a_11d9ac:
    mov qword ptr [rsp + 8], rsi
a_11d9b1:
    mov qword ptr [rsp], rdx
a_11d9b5:
    call a_1272e0
a_11d9ba:
    lea rdi, [rip + d_186952]
a_11d9c1:
    call a_1272e0
a_11d9c6:
    lea rdi, [rip + d_186986]
a_11d9cd:
    call a_1272e0
a_11d9d2:
    lea rdi, [rip + d_1869b9]
a_11d9d9:
    call a_1272e0
a_11d9de:
    lea rdi, [rip + d_1869f0]
a_11d9e5:
    call a_1272e0
a_11d9ea:
    lea rdi, [rip + d_186a22]
a_11d9f1:
    call a_1272e0
a_11d9f6:
    lea rdi, [rip + d_186a54]
a_11d9fd:
    call a_1272e0
a_11da02:
    lea rdi, [rip + d_186a8a]
a_11da09:
    call a_1272e0
a_11da0e:
    mov rdx, qword ptr [rsp]
a_11da12:
    mov rdi, rbp
a_11da15:
    mov rsi, qword ptr [rsp + 8]
a_11da1a:
    add rsp, 0x10
a_11da1e:
    pop rbp
a_11da1f:
    jmp a_122ca8
