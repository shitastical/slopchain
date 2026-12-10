/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d8f7, "ax"
    .globl f_plugin_goldhen_game_patch_patches
f_plugin_goldhen_game_patch_patches:
a_11d8f7:
    endbr64
a_11d8fb:
    push r13
a_11d8fd:
    push r12
a_11d8ff:
    push rbp
a_11d900:
    mov rbp, rdi
a_11d903:
    movzx edi, byte ptr [rip + d_18aa81]
a_11d90a:
    mov r13, rdx
a_11d90d:
    mov r12, rsi
a_11d910:
    call a_11b3c2
a_11d915:
    movzx edx, byte ptr [rip + d_18aa81]
a_11d91c:
    cmp eax, edx
a_11d91e:
    .byte 0x74
    .byte (a_11d935 - . - 1) & 0xff
a_11d920:
    test eax, eax
a_11d922:
    lea rdi, [rip + d_1868ce]
a_11d929:
    setne byte ptr [rip + d_18aa81]
a_11d930:
    call a_1272e0
a_11d935:
    mov rdx, r13
a_11d938:
    mov rsi, r12
a_11d93b:
    mov rdi, rbp
a_11d93e:
    pop rbp
a_11d93f:
    pop r12
a_11d941:
    pop r13
a_11d943:
    jmp a_122ca8
