/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114452, "ax"
    .globl f_ps2_emu_compiler_self
f_ps2_emu_compiler_self:
    .globl a_114452
a_114452:
    endbr64
a_114456:
    push r13
a_114458:
    push r12
a_11445a:
    push rbp
a_11445b:
    push rbx
a_11445c:
    sub rsp, 0x18
a_114460:
    xor edi, edi
a_114462:
    lea r12, [rsp + 8]
a_114467:
    mov rsi, r12
a_11446a:
    call a_11b22d
a_11446f:
    mov rdi, qword ptr [rsp + 8]
a_114474:
    or eax, 0xffffffff
a_114477:
    test rdi, rdi
a_11447a:
    .byte 0x74
    .byte (a_1144f9 - . - 1) & 0xff
a_11447c:
    imul rdi, rdi, 0x34
a_114480:
    lea r13, [rip + d_184f86]
a_114487:
    call qword ptr [rip + d_18a698]
a_11448d:
    mov rsi, r12
a_114490:
    xor r12d, r12d
a_114493:
    mov rdi, rax
a_114496:
    mov rbp, rax
a_114499:
    call a_11b22d
a_11449e:
    mov rbx, rbp
a_1144a1:
    cmp qword ptr [rsp + 8], r12
a_1144a6:
    .byte 0x76
    .byte (a_1144eb - . - 1) & 0xff
a_1144a8:
    mov rsi, r13
a_1144ab:
    mov rdi, rbx
a_1144ae:
    call qword ptr [rip + d_18a638]
a_1144b4:
    test eax, eax
a_1144b6:
    .byte 0x74
    .byte (a_1144e2 - . - 1) & 0xff
a_1144b8:
    mov rsi, qword ptr [rip + d_189d48]
a_1144bf:
    lea rdi, [rbx + 0x24]
a_1144c3:
    call qword ptr [rip + d_18a638]
a_1144c9:
    test eax, eax
a_1144cb:
    .byte 0x75
    .byte (a_1144e2 - . - 1) & 0xff
a_1144cd:
    mov rdi, rbx
a_1144d0:
    call qword ptr [rip + d_18a5e8]
a_1144d6:
    mov ebx, dword ptr [rbx + 0x20]
a_1144d9:
    mov qword ptr [rip + d_189d78], rax
a_1144e0:
    .byte 0xeb
    .byte (a_1144ee - . - 1) & 0xff
a_1144e2:
    inc r12
a_1144e5:
    add rbx, 0x34
a_1144e9:
    .byte 0xeb
    .byte (a_1144a1 - . - 1) & 0xff
a_1144eb:
    or ebx, 0xffffffff
a_1144ee:
    mov rdi, rbp
a_1144f1:
    call qword ptr [rip + d_18a690]
a_1144f7:
    mov eax, ebx
a_1144f9:
    add rsp, 0x18
a_1144fd:
    pop rbx
a_1144fe:
    pop rbp
a_1144ff:
    pop r12
a_114501:
    pop r13
a_114503:
    ret
