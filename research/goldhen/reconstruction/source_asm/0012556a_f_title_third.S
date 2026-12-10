/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12556a, "ax"
    .globl f_title_third
f_title_third:
a_12556a:
    endbr64
a_12556e:
    push r13
a_125570:
    push r12
a_125572:
    push rbp
a_125573:
    push rbx
a_125574:
    sub rsp, 0x218
a_12557b:
    mov rax, qword ptr [rip + d_18ab10]
a_125582:
    mov bl, byte ptr [rip + d_18aa9d]
a_125588:
    mov qword ptr [rsp + 8], 0
a_125591:
    mov r13, rsi
a_125594:
    call qword ptr [rax + 8]
a_125597:
    test bl, bl
a_125599:
    mov r12, rax
a_12559c:
    .byte 0x74
    .byte (a_125616 - . - 1) & 0xff
a_12559e:
    mov rdi, r13
a_1255a1:
    call qword ptr [rip + d_18a3f8]
a_1255a7:
    xor esi, esi
a_1255a9:
    lea rdx, [rsp + 8]
a_1255ae:
    mov rdi, rax
a_1255b1:
    call a_11b473
a_1255b6:
    xor edi, edi
a_1255b8:
    call qword ptr [rip + d_18a690]
a_1255be:
    mov r8, qword ptr [rsp + 8]
a_1255c3:
    test r8, r8
a_1255c6:
    .byte 0x74
    .byte (a_125616 - . - 1) & 0xff
a_1255c8:
    lea rbp, [rsp + 0x10]
a_1255cd:
    push rax
a_1255ce:
    lea rax, [r8 + 0xba]
a_1255d5:
    lea rcx, [r8 + 0x3a]
a_1255d9:
    push rax
a_1255da:
    lea r9, [r8 + 0xce]
a_1255e1:
    lea rdx, [rip + d_18520c]
a_1255e8:
    mov esi, 0x200
a_1255ed:
    mov rdi, rbp
a_1255f0:
    xor eax, eax
a_1255f2:
    call qword ptr [rip + d_18a668]
a_1255f8:
    mov rdi, rbp
a_1255fb:
    xor eax, eax
a_1255fd:
    call a_11e5a2
a_125602:
    lea rsi, [rip + d_188771]
a_125609:
    mov rdi, r12
a_12560c:
    mov rdx, rax
a_12560f:
    call a_138534
a_125614:
    pop rdx
a_125615:
    pop rcx
a_125616:
    cmp byte ptr [rip + d_18aa9e], 0
a_12561d:
    .byte 0x74
    .byte (a_12563e - . - 1) & 0xff
a_12561f:
    test bl, bl
a_125621:
    lea rsi, [rip + d_188766]
a_125628:
    lea rax, [rip + d_188771]
a_12562f:
    mov rdx, r13
a_125632:
    cmove rsi, rax
a_125636:
    mov rdi, r12
a_125639:
    call a_138534
a_12563e:
    mov rdi, qword ptr [rsp + 8]
a_125643:
    call qword ptr [rip + d_18a690]
a_125649:
    add rsp, 0x218
a_125650:
    mov rax, r12
a_125653:
    pop rbx
a_125654:
    pop rbp
a_125655:
    pop r12
a_125657:
    pop r13
a_125659:
    ret
