/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d948, "ax"
    .globl f_plugin_goldhen_settings_enabled
f_plugin_goldhen_settings_enabled:
a_11d948:
    endbr64
a_11d94c:
    push r13
a_11d94e:
    push r12
a_11d950:
    push rbp
a_11d951:
    mov rbp, rdi
a_11d954:
    movzx edi, byte ptr [rip + d_18aa80]
a_11d95b:
    mov r13, rdx
a_11d95e:
    mov r12, rsi
a_11d961:
    call a_11b387
a_11d966:
    movzx edx, byte ptr [rip + d_18aa80]
a_11d96d:
    cmp eax, edx
a_11d96f:
    .byte 0x74
    .byte (a_11d986 - . - 1) & 0xff
a_11d971:
    test eax, eax
a_11d973:
    lea rdi, [rip + d_1868fc]
a_11d97a:
    setne byte ptr [rip + d_18aa80]
a_11d981:
    call a_1272e0
a_11d986:
    mov rdx, r13
a_11d989:
    mov rsi, r12
a_11d98c:
    mov rdi, rbp
a_11d98f:
    pop rbp
a_11d990:
    pop r12
a_11d992:
    pop r13
a_11d994:
    jmp a_122ca8
