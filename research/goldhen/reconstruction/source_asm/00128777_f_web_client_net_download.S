/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128777, "ax"
    .globl f_web_client_net_download
f_web_client_net_download:
    .globl a_128777
a_128777:
    endbr64
a_12877b:
    push r15
a_12877d:
    push r14
a_12877f:
    push r13
a_128781:
    push r12
a_128783:
    push rbp
a_128784:
    push rbx
a_128785:
    sub rsp, 0x38
a_128789:
    test rdi, rdi
a_12878c:
    sete r12b
a_128790:
    test rsi, rsi
a_128793:
    sete al
a_128796:
    or r12b, al
a_128799:
    .byte 0x74
    .byte (a_1287a3 - . - 1) & 0xff
a_12879b:
    xor r12d, r12d
a_12879e:
    .byte 0xe9
    .long a_12889a - . - 4
a_1287a3:
    mov rbp, rdi
a_1287a6:
    mov rdi, qword ptr [rip + d_18a970]
a_1287ad:
    mov r13, rsi
a_1287b0:
    lea rdx, [rip + d_188d92]
a_1287b7:
    lea rsi, [rip + d_188cf8]
a_1287be:
    call a_11e562
a_1287c3:
    test rax, rax
a_1287c6:
    mov r14, rax
a_1287c9:
    .byte 0x74
    .byte (a_12879b - . - 1) & 0xff
a_1287cb:
    mov edx, 2
a_1287d0:
    lea rsi, [rip + d_188e31]
a_1287d7:
    mov rdi, rax
a_1287da:
    call qword ptr [rip + d_18a430]
a_1287e0:
    test rax, rax
a_1287e3:
    mov r15, rax
a_1287e6:
    .byte 0x74
    .byte (a_12879b - . - 1) & 0xff
a_1287e8:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1287ef:
    mov rsi, r14
a_1287f2:
    call qword ptr [rip + d_18a450]
a_1287f8:
    mov rdi, rbp
a_1287fb:
    mov r14, rax
a_1287fe:
    xor eax, eax
a_128800:
    call a_11e5a2
a_128805:
    mov rdi, r13
a_128808:
    mov rbx, rax
a_12880b:
    xor eax, eax
a_12880d:
    call a_11e5a2
a_128812:
    mov qword ptr [rsp + 0x20], rbx
a_128817:
    mov rdi, r15
a_12881a:
    mov qword ptr [rsp + 0x28], rax
a_12881f:
    lea rcx, [rsp + 0x18]
a_128824:
    mov qword ptr [rsp + 0x18], 0
a_12882d:
    lea rdx, [rsp + 0x20]
a_128832:
    mov rsi, r14
a_128835:
    call qword ptr [rip + d_18a480]
a_12883b:
    mov rdi, qword ptr [rsp + 0x18]
a_128840:
    test rdi, rdi
a_128843:
    .byte 0x74
    .byte (a_128897 - . - 1) & 0xff
a_128845:
    xor esi, esi
a_128847:
    call qword ptr [rip + d_18a3c0]
a_12884d:
    mov rdi, rax
a_128850:
    call qword ptr [rip + d_18a3f8]
a_128856:
    mov rdi, rax
a_128859:
    mov qword ptr [rsp + 8], rax
a_12885e:
    call a_128357
a_128863:
    mov rdi, qword ptr [rsp + 8]
a_128868:
    test al, al
a_12886a:
    mov rax, qword ptr [rip + d_18a3c8]
a_128871:
    .byte 0x74
    .byte (a_128893 - . - 1) & 0xff
a_128873:
    cmp byte ptr [rip + 0xbc526], 0
a_12887a:
    .byte 0x75
    .byte (a_128893 - . - 1) & 0xff
a_12887c:
    call rax
a_12887e:
    call a_1281db
a_128883:
    mov rsi, r13
a_128886:
    mov rdi, rbp
a_128889:
    .byte 0xe8
    .long a_128777 - . - 4
a_12888e:
    mov r12d, eax
a_128891:
    .byte 0xeb
    .byte (a_12889a - . - 1) & 0xff
a_128893:
    call rax
a_128895:
    .byte 0xeb
    .byte (a_12889a - . - 1) & 0xff
a_128897:
    mov r12b, 1
a_12889a:
    add rsp, 0x38
a_12889e:
    mov eax, r12d
a_1288a1:
    pop rbx
a_1288a2:
    pop rbp
a_1288a3:
    pop r12
a_1288a5:
    pop r13
a_1288a7:
    pop r14
a_1288a9:
    pop r15
a_1288ab:
    ret
