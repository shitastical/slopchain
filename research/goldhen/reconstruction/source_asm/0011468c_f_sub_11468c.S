/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11468c, "ax"
    .globl f_sub_11468c
f_sub_11468c:
    .globl a_11468c
a_11468c:
    endbr64
a_114690:
    push r15
a_114692:
    push r14
a_114694:
    push r13
a_114696:
    push r12
a_114698:
    push rbp
a_114699:
    push rbx
a_11469a:
    sub rsp, 0x218
a_1146a1:
    mov dword ptr [rcx], 0
a_1146a7:
    lea r14, [rsp + 0x10]
a_1146ac:
    mov r8, rdx
a_1146af:
    lea r15, [rsp + 0x110]
a_1146b7:
    mov qword ptr [rsp], rdi
a_1146bb:
    xor eax, eax
a_1146bd:
    mov rdi, r14
a_1146c0:
    mov r12, rsi
a_1146c3:
    mov r13, rdx
a_1146c6:
    mov rbp, rcx
a_1146c9:
    lea rdx, [rip + d_185713]
a_1146d0:
    mov rcx, rsi
a_1146d3:
    mov esi, 0x100
a_1146d8:
    call qword ptr [rip + d_18a668]
a_1146de:
    mov rcx, qword ptr [rsp]
a_1146e2:
    mov rdi, r15
a_1146e5:
    mov r8, r14
a_1146e8:
    lea rdx, [rip + d_185713]
a_1146ef:
    mov esi, 0x100
a_1146f4:
    xor eax, eax
a_1146f6:
    call qword ptr [rip + d_18a668]
a_1146fc:
    xor esi, esi
a_1146fe:
    mov rdi, r15
a_114701:
    call qword ptr [rip + d_18a6a0]
a_114707:
    xor r15d, r15d
a_11470a:
    test eax, eax
a_11470c:
    .byte 0x75
    .byte (a_11473d - . - 1) & 0xff
a_11470e:
    mov eax, dword ptr [rbp]
a_114711:
    xor edi, edi
a_114713:
    lea esi, [rax + 1]
a_114716:
    movsxd rsi, esi
a_114719:
    shl rsi, 3
a_11471d:
    call qword ptr [rip + d_18a680]
a_114723:
    mov rdi, r14
a_114726:
    mov r15, rax
a_114729:
    movsxd rax, dword ptr [rbp]
a_11472d:
    lea rbx, [r15 + rax*8]
a_114731:
    call qword ptr [rip + d_18a5e8]
a_114737:
    mov qword ptr [rbx], rax
a_11473a:
    inc dword ptr [rbp]
a_11473d:
    mov ebx, 2
a_114742:
    lea r14, [rsp + 0x10]
a_114747:
    mov r9, r13
a_11474a:
    mov r8d, ebx
a_11474d:
    mov rcx, r12
a_114750:
    lea rdx, [rip + d_184fab]
a_114757:
    mov esi, 0x100
a_11475c:
    mov rdi, r14
a_11475f:
    xor eax, eax
a_114761:
    call qword ptr [rip + d_18a668]
a_114767:
    lea rdi, [rsp + 0x110]
a_11476f:
    mov rcx, qword ptr [rsp]
a_114773:
    mov qword ptr [rsp + 8], rdi
a_114778:
    mov r8, r14
a_11477b:
    lea rdx, [rip + d_185713]
a_114782:
    mov esi, 0x100
a_114787:
    xor eax, eax
a_114789:
    call qword ptr [rip + d_18a668]
a_11478f:
    mov rdi, qword ptr [rsp + 8]
a_114794:
    xor esi, esi
a_114796:
    call qword ptr [rip + d_18a6a0]
a_11479c:
    test eax, eax
a_11479e:
    .byte 0x75
    .byte (a_1147da - . - 1) & 0xff
a_1147a0:
    mov eax, dword ptr [rbp]
a_1147a3:
    mov rdi, r15
a_1147a6:
    lea esi, [rax + 1]
a_1147a9:
    movsxd rsi, esi
a_1147ac:
    shl rsi, 3
a_1147b0:
    call qword ptr [rip + d_18a680]
a_1147b6:
    mov rdi, r14
a_1147b9:
    mov r15, rax
a_1147bc:
    movsxd rax, dword ptr [rbp]
a_1147c0:
    lea rdx, [r15 + rax*8]
a_1147c4:
    mov qword ptr [rsp + 8], rdx
a_1147c9:
    call qword ptr [rip + d_18a5e8]
a_1147cf:
    mov rdx, qword ptr [rsp + 8]
a_1147d4:
    mov qword ptr [rdx], rax
a_1147d7:
    inc dword ptr [rbp]
a_1147da:
    inc ebx
a_1147dc:
    cmp ebx, 9
a_1147df:
    .byte 0x0f, 0x85
    .long a_114742 - . - 4
a_1147e5:
    add rsp, 0x218
a_1147ec:
    mov rax, r15
a_1147ef:
    pop rbx
a_1147f0:
    pop rbp
a_1147f1:
    pop r12
a_1147f3:
    pop r13
a_1147f5:
    pop r14
a_1147f7:
    pop r15
a_1147f9:
    ret
