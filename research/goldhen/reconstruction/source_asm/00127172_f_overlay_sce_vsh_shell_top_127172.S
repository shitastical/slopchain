/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127172, "ax"
    .globl f_overlay_sce_vsh_shell_top_127172
f_overlay_sce_vsh_shell_top_127172:
a_127172:
    endbr64
a_127176:
    push r13
a_127178:
    push r12
a_12717a:
    push rbp
a_12717b:
    lea r12, [rip + d_1853a7]
a_127182:
    sub rsp, 0x10
a_127186:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12718d:
    mov rsi, r12
a_127190:
    lea rdx, [rip + d_185393]
a_127197:
    call a_11e562
a_12719c:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1271a3:
    mov rsi, r12
a_1271a6:
    lea rdx, [rip + d_188bde]
a_1271ad:
    mov rbp, rax
a_1271b0:
    call a_11e562
a_1271b5:
    mov esi, 0xa
a_1271ba:
    mov rdi, rbp
a_1271bd:
    mov r12, rax
a_1271c0:
    call a_11e90e
a_1271c5:
    test rax, rax
a_1271c8:
    .byte 0x0f, 0x84
    .long a_1272a2 - . - 4
a_1271ce:
    mov rbp, rax
a_1271d1:
    mov rax, qword ptr [rax]
a_1271d4:
    test rax, rax
a_1271d7:
    .byte 0x0f, 0x84
    .long a_1272a2 - . - 4
a_1271dd:
    mov rdi, qword ptr [rax]
a_1271e0:
    test rdi, rdi
a_1271e3:
    .byte 0x0f, 0x84
    .long a_1272a2 - . - 4
a_1271e9:
    lea rsi, [rip + d_1853bf]
a_1271f0:
    call qword ptr [rip + d_18a498]
a_1271f6:
    test rax, rax
a_1271f9:
    mov rsi, rax
a_1271fc:
    .byte 0x0f, 0x84
    .long a_1272a2 - . - 4
a_127202:
    lea r13, [rsp + 8]
a_127207:
    mov rdi, rbp
a_12720a:
    mov rdx, r13
a_12720d:
    call qword ptr [rip + d_18a408]
a_127213:
    mov rbp, qword ptr [rsp + 8]
a_127218:
    test rbp, rbp
a_12721b:
    .byte 0x0f, 0x84
    .long a_1272a2 - . - 4
a_127221:
    mov rax, qword ptr [rbp]
a_127225:
    test rax, rax
a_127228:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_12722a:
    mov rdi, qword ptr [rax]
a_12722d:
    test rdi, rdi
a_127230:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_127232:
    lea rsi, [rip + d_188beb]
a_127239:
    call qword ptr [rip + d_18a498]
a_12723f:
    test rax, rax
a_127242:
    mov rsi, rax
a_127245:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_127247:
    mov rdi, rbp
a_12724a:
    mov rdx, r13
a_12724d:
    call qword ptr [rip + d_18a408]
a_127253:
    mov rbp, qword ptr [rsp + 8]
a_127258:
    test rbp, rbp
a_12725b:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_12725d:
    mov rdi, rbp
a_127260:
    call qword ptr [rip + d_18a438]
a_127266:
    test rax, rax
a_127269:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_12726b:
    xor edx, edx
a_12726d:
    mov esi, 8
a_127272:
    mov rdi, rbp
a_127275:
    call qword ptr [rip + d_18a428]
a_12727b:
    mov rdx, qword ptr [rax]
a_12727e:
    test rdx, rdx
a_127281:
    .byte 0x74
    .byte (a_1272a2 - . - 1) & 0xff
a_127283:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12728a:
    add rsp, 0x10
a_12728e:
    pop rbp
a_12728f:
    mov rsi, r12
a_127292:
    pop r12
a_127294:
    lea rcx, [rip + d_188bfa]
a_12729b:
    pop r13
a_12729d:
    jmp a_139098
a_1272a2:
    add rsp, 0x10
a_1272a6:
    pop rbp
a_1272a7:
    pop r12
a_1272a9:
    pop r13
a_1272ab:
    ret
