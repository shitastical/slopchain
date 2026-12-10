/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127130, "ax"
    .globl f_utility_sce_vsh_shell
f_utility_sce_vsh_shell:
a_127130:
    endbr64
a_127134:
    push r9
a_127136:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12713d:
    lea rdx, [rip + d_188a78]
a_127144:
    lea rsi, [rip + d_185585]
a_12714b:
    call a_11e562
a_127150:
    test rax, rax
a_127153:
    .byte 0x74
    .byte (a_12716f - . - 1) & 0xff
a_127155:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12715c:
    mov rsi, rax
a_12715f:
    pop r8
a_127161:
    lea rcx, [rip + d_188bd4]
a_127168:
    xor edx, edx
a_12716a:
    jmp a_139098
a_12716f:
    pop rax
a_127170:
    ret
