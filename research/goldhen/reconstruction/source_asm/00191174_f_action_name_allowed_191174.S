/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191174, "ax"
    .globl f_action_name_allowed_191174
f_action_name_allowed_191174:
a_191174:
    endbr64
a_191178:
    push r12
a_19117a:
    push rbp
a_19117b:
    push rbx
a_19117c:
    mov rbp, rdi
a_19117f:
    sub rsp, 0x400
a_191186:
    mov r9, qword ptr [rdi + 0x538]
a_19118d:
    lea rax, [rip + 0x2d18]
a_191194:
    test r9, r9
a_191197:
    mov r10, qword ptr [rax]
a_19119a:
    .byte 0x0f, 0x84
    .long a_191264 - . - 4
a_1911a0:
    cmp byte ptr [r9], 0x2f
a_1911a4:
    .byte 0x74
    .byte (a_191204 - . - 1) & 0xff
a_1911a6:
    cmp byte ptr [rdi + 0x541], 0
a_1911ad:
    lea rax, [rip + d_19305a]
a_1911b4:
    lea r8, [rip + d_19320d]
a_1911bb:
    mov r12, rsp
a_1911be:
    lea rcx, [rdi + 0x540]
a_1911c5:
    lea rdx, [rip + d_1931f3]
a_1911cc:
    mov esi, 0x400
a_1911d1:
    cmovne r8, rax
a_1911d5:
    mov rdi, r12
a_1911d8:
    xor eax, eax
a_1911da:
    call r10
a_1911dd:
    test eax, eax
a_1911df:
    .byte 0x78
    .byte (a_1911ea - . - 1) & 0xff
a_1911e1:
    inc eax
a_1911e3:
    cmp eax, 0x400
a_1911e8:
    .byte 0x77
    .byte (a_191224 - . - 1) & 0xff
a_1911ea:
    mov rsi, r12
a_1911ed:
    mov rdi, rbp
a_1911f0:
    call a_190e74
a_1911f5:
    add rsp, 0x400
a_1911fc:
    pop rbx
a_1911fd:
    pop rbp
a_1911fe:
    pop r12
a_191200:
    ret
    .byte 0x0f, 0x1f, 0x00
a_191204:
    mov r12, rsp
a_191207:
    mov rcx, r9
a_19120a:
    lea rdx, [rip + d_193273]
a_191211:
    mov esi, 0x400
a_191216:
    mov rdi, r12
a_191219:
    xor eax, eax
a_19121b:
    call r10
a_19121e:
    .byte 0xeb
    .byte (a_1911dd - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_191224:
    lea rax, [rip + 0x2d11]
a_19122b:
    lea r12, [rip + d_1934a4]
a_191232:
    mov rdi, r12
a_191235:
    mov rbx, qword ptr [rax]
a_191238:
    lea rax, [rip + 0x2e1d]
a_19123f:
    call qword ptr [rax]
a_191241:
    mov edi, dword ptr [rbp + 8]
a_191244:
    mov rsi, r12
a_191247:
    mov rdx, rax
a_19124a:
    mov ecx, 0x20000
a_19124f:
    call rbx
a_191251:
    add rsp, 0x400
a_191258:
    pop rbx
a_191259:
    pop rbp
a_19125a:
    pop r12
a_19125c:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191264:
    lea rcx, [rdi + 0x540]
a_19126b:
    mov r12, rsp
a_19126e:
    .byte 0xeb
    .byte (a_19120a - . - 1) & 0xff
