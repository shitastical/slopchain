/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f7c8, "ax"
    .globl f_config_payload_removed_auto_run_load
f_config_payload_removed_auto_run_load:
    .globl a_11f7c8
a_11f7c8:
    endbr64
a_11f7cc:
    push rbp
a_11f7cd:
    push rbx
a_11f7ce:
    sub rsp, 0x108
a_11f7d5:
    test rdi, rdi
a_11f7d8:
    mov rbp, qword ptr [rip + d_18aa08]
a_11f7df:
    mov rbx, rdi
a_11f7e2:
    .byte 0x0f, 0x84
    .long a_11f8af - . - 4
a_11f7e8:
    test rbp, rbp
a_11f7eb:
    .byte 0x0f, 0x84
    .long a_11f8af - . - 4
a_11f7f1:
    mov rax, qword ptr [rbp + 0x10]
a_11f7f5:
    mov rsi, rbx
a_11f7f8:
    mov rdi, qword ptr [rax]
a_11f7fb:
    call qword ptr [rip + d_18a638]
a_11f801:
    test eax, eax
a_11f803:
    mov rax, qword ptr [rbp]
a_11f807:
    .byte 0x0f, 0x85
    .long a_11f8a7 - . - 4
a_11f80d:
    mov rdx, qword ptr [rbp + 8]
a_11f811:
    test rdx, rdx
a_11f814:
    .byte 0x74
    .byte (a_11f819 - . - 1) & 0xff
a_11f816:
    mov qword ptr [rdx], rax
a_11f819:
    mov rax, qword ptr [rbp]
a_11f81d:
    test rax, rax
a_11f820:
    .byte 0x74
    .byte (a_11f826 - . - 1) & 0xff
a_11f822:
    mov qword ptr [rax + 8], rdx
a_11f826:
    cmp qword ptr [rip + d_18aa08], rbp
a_11f82d:
    .byte 0x75
    .byte (a_11f836 - . - 1) & 0xff
a_11f82f:
    mov qword ptr [rip + d_18aa08], rax
a_11f836:
    cmp qword ptr [rip + d_18aa10], rbp
a_11f83d:
    .byte 0x75
    .byte (a_11f84a - . - 1) & 0xff
a_11f83f:
    mov rax, qword ptr [rbp + 8]
a_11f843:
    mov qword ptr [rip + d_18aa10], rax
a_11f84a:
    mov rax, qword ptr [rbp + 0x10]
a_11f84e:
    mov rdi, qword ptr [rax]
a_11f851:
    test rdi, rdi
a_11f854:
    .byte 0x74
    .byte (a_11f85c - . - 1) & 0xff
a_11f856:
    call qword ptr [rip + d_18a690]
a_11f85c:
    mov rdi, qword ptr [rbp + 0x10]
a_11f860:
    test rdi, rdi
a_11f863:
    .byte 0x74
    .byte (a_11f86a - . - 1) & 0xff
a_11f865:
    call a_11c095
a_11f86a:
    mov rdi, rbp
a_11f86d:
    mov rbp, rsp
a_11f870:
    call a_11c095
a_11f875:
    mov byte ptr [rip + d_18aa00], 1
a_11f87c:
    call a_11f67e
a_11f881:
    mov rdi, rbp
a_11f884:
    lea rdx, [rip + d_187601]
a_11f88b:
    mov esi, 0x100
a_11f890:
    xor eax, eax
a_11f892:
    call qword ptr [rip + d_18a668]
a_11f898:
    mov rsi, rbp
a_11f89b:
    mov edi, 4
a_11f8a0:
    call a_11b1fb
a_11f8a5:
    .byte 0xeb
    .byte (a_11f8af - . - 1) & 0xff
a_11f8a7:
    mov rbp, rax
a_11f8aa:
    .byte 0xe9
    .long a_11f7e8 - . - 4
a_11f8af:
    add rsp, 0x108
a_11f8b6:
    pop rbx
a_11f8b7:
    pop rbp
a_11f8b8:
    ret
