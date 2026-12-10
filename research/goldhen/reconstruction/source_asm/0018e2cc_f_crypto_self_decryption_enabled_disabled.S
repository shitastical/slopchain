/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18e2cc, "ax"
    .globl f_crypto_self_decryption_enabled_disabled
f_crypto_self_decryption_enabled_disabled:
a_18e2cc:
    endbr64
a_18e2d0:
    push r12
a_18e2d2:
    push rbp
a_18e2d3:
    push rbx
a_18e2d4:
    mov rbx, rdi
a_18e2d7:
    mov eax, dword ptr [rip + d_193d58]
a_18e2dd:
    test eax, eax
a_18e2df:
    lea rax, [rip + 0x5c56]
a_18e2e6:
    mov r12, qword ptr [rax]
a_18e2e9:
    .byte 0x75
    .byte (a_18e324 - . - 1) & 0xff
a_18e2eb:
    lea rax, [rip + 0x5d6a]
a_18e2f2:
    lea rbp, [rip + d_193464]
a_18e2f9:
    mov rdi, rbp
a_18e2fc:
    call qword ptr [rax]
a_18e2fe:
    mov edi, dword ptr [rbx + 8]
a_18e301:
    mov rsi, rbp
a_18e304:
    mov rdx, rax
a_18e307:
    mov ecx, 0x20000
a_18e30c:
    call r12
a_18e30f:
    mov dword ptr [rip + d_193d58], 1
a_18e319:
    mfence
a_18e31c:
    pop rbx
a_18e31d:
    pop rbp
a_18e31e:
    pop r12
a_18e320:
    ret
    .byte 0x0f, 0x1f, 0x00
a_18e324:
    lea rax, [rip + 0x5d31]
a_18e32b:
    lea rbp, [rip + d_193484]
a_18e332:
    mov rdi, rbp
a_18e335:
    call qword ptr [rax]
a_18e337:
    mov edi, dword ptr [rbx + 8]
a_18e33a:
    mov rsi, rbp
a_18e33d:
    mov rdx, rax
a_18e340:
    mov ecx, 0x20000
a_18e345:
    call r12
a_18e348:
    mov dword ptr [rip + d_193d58], 0
a_18e352:
    mfence
a_18e355:
    pop rbx
a_18e356:
    pop rbp
a_18e357:
    pop r12
a_18e359:
    ret
