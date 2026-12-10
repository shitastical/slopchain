/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f8ba, "ax"
    .globl f_config_pressed_payloads_autorun_gold_load
f_config_pressed_payloads_autorun_gold_load:
a_11f8ba:
    endbr64
a_11f8be:
    push r15
a_11f8c0:
    push r14
a_11f8c2:
    push r13
a_11f8c4:
    push r12
a_11f8c6:
    push rbp
a_11f8c7:
    push rbx
a_11f8c8:
    sub rsp, 0x808
a_11f8cf:
    mov rax, qword ptr [rip + d_18a940]
a_11f8d6:
    test rax, rax
a_11f8d9:
    .byte 0x0f, 0x84
    .long a_11f9b2 - . - 4
a_11f8df:
    cmp qword ptr [rip + d_18a938], 0
a_11f8e7:
    .byte 0x0f, 0x84
    .long a_11f9b2 - . - 4
a_11f8ed:
    cmp qword ptr [rip + d_18a928], 0
a_11f8f5:
    .byte 0x0f, 0x84
    .long a_11f9b2 - . - 4
a_11f8fb:
    cmp qword ptr [rip + d_18a930], 0
a_11f903:
    .byte 0x0f, 0x84
    .long a_11f9b2 - . - 4
a_11f909:
    call rax
a_11f90b:
    mov rax, qword ptr [rip + d_18a920]
a_11f912:
    mov dword ptr [rsp], 0
a_11f919:
    test rax, rax
a_11f91c:
    .byte 0x74
    .byte (a_11f935 - . - 1) & 0xff
a_11f91e:
    cmp qword ptr [rip + d_18a918], 0
a_11f926:
    .byte 0x74
    .byte (a_11f935 - . - 1) & 0xff
a_11f928:
    xor edi, edi
a_11f92a:
    call rax
a_11f92c:
    mov rdi, rsp
a_11f92f:
    call qword ptr [rip + d_18a918]
a_11f935:
    mov edi, dword ptr [rsp]
a_11f938:
    xor ecx, ecx
a_11f93a:
    xor edx, edx
a_11f93c:
    xor esi, esi
a_11f93e:
    call qword ptr [rip + d_18a938]
a_11f944:
    test eax, eax
a_11f946:
    mov ebp, eax
a_11f948:
    .byte 0x7e
    .byte (a_11f9b2 - . - 1) & 0xff
a_11f94a:
    lea r12, [rsp + 0x400]
a_11f952:
    mov edi, eax
a_11f954:
    mov rsi, r12
a_11f957:
    xor ebx, ebx
a_11f959:
    call qword ptr [rip + d_18a928]
a_11f95f:
    test eax, eax
a_11f961:
    .byte 0x75
    .byte (a_11f970 - . - 1) & 0xff
a_11f963:
    mov ebx, dword ptr [rsp + 0x400]
a_11f96a:
    shr ebx, 0xa
a_11f96d:
    and ebx, 1
a_11f970:
    mov edi, ebp
a_11f972:
    call qword ptr [rip + d_18a930]
a_11f978:
    test bl, bl
a_11f97a:
    .byte 0x74
    .byte (a_11f9b2 - . - 1) & 0xff
a_11f97c:
    mov rdi, r12
a_11f97f:
    lea rdx, [rip + d_187624]
a_11f986:
    mov esi, 0x100
a_11f98b:
    xor eax, eax
a_11f98d:
    call qword ptr [rip + d_18a668]
a_11f993:
    mov rsi, r12
a_11f996:
    mov edi, 4
a_11f99b:
    call a_11b1fb
a_11f9a0:
    add rsp, 0x808
a_11f9a7:
    pop rbx
a_11f9a8:
    pop rbp
a_11f9a9:
    pop r12
a_11f9ab:
    pop r13
a_11f9ad:
    pop r14
a_11f9af:
    pop r15
a_11f9b1:
    ret
a_11f9b2:
    call a_117b89
a_11f9b7:
    lea rsi, [rip + d_1875d9]
a_11f9be:
    mov rdi, rax
a_11f9c1:
    mov rbp, rax
a_11f9c4:
    call a_117c39
a_11f9c9:
    test al, al
a_11f9cb:
    .byte 0x75
    .byte (a_11f9e6 - . - 1) & 0xff
a_11f9cd:
    add rsp, 0x808
a_11f9d4:
    mov rdi, rbp
a_11f9d7:
    pop rbx
a_11f9d8:
    pop rbp
a_11f9d9:
    pop r12
a_11f9db:
    pop r13
a_11f9dd:
    pop r14
a_11f9df:
    pop r15
a_11f9e1:
    jmp a_117bb9
a_11f9e6:
    xor r12d, r12d
a_11f9e9:
    lea r13, [rip + d_1875f9]
a_11f9f0:
    cmp dword ptr [rbp + 8], r12d
a_11f9f4:
    .byte 0x7e
    .byte (a_11f9cd - . - 1) & 0xff
a_11f9f6:
    imul rbx, r12, 0x18
a_11f9fa:
    mov rax, qword ptr [rbp]
a_11f9fe:
    mov rsi, r13
a_11fa01:
    inc r12
a_11fa04:
    mov rdi, qword ptr [rax + rbx]
a_11fa08:
    call qword ptr [rip + d_18a638]
a_11fa0e:
    test eax, eax
a_11fa10:
    .byte 0x75
    .byte (a_11f9f0 - . - 1) & 0xff
a_11fa12:
    xor r12d, r12d
a_11fa15:
    add rbx, qword ptr [rbp]
a_11fa19:
    .byte 0x74
    .byte (a_11f9cd - . - 1) & 0xff
a_11fa1b:
    cmp dword ptr [rbx + 0x10], r12d
a_11fa1f:
    .byte 0x7e
    .byte (a_11f9cd - . - 1) & 0xff
a_11fa21:
    mov r8, r12
a_11fa24:
    lea rsi, [rip + d_187cc8]
a_11fa2b:
    shl r8, 4
a_11fa2f:
    add r8, qword ptr [rbx + 8]
a_11fa33:
    mov rdi, qword ptr [r8 + 8]
a_11fa37:
    mov r13, r8
a_11fa3a:
    call qword ptr [rip + d_18a638]
a_11fa40:
    test eax, eax
a_11fa42:
    .byte 0x0f, 0x85
    .long a_11fb04 - . - 4
a_11fa48:
    mov rdi, qword ptr [r13]
a_11fa4c:
    mov esi, 0x2f
a_11fa51:
    call qword ptr [rip + d_18a5e0]
a_11fa57:
    test rax, rax
a_11fa5a:
    lea rcx, [rax + 1]
a_11fa5e:
    .byte 0x75
    .byte (a_11fa64 - . - 1) & 0xff
a_11fa60:
    mov rcx, qword ptr [r13]
a_11fa64:
    lea r14, [rsp + 0x400]
a_11fa6c:
    lea rdx, [rip + d_18529b]
a_11fa73:
    mov esi, 0x400
a_11fa78:
    mov rdi, r14
a_11fa7b:
    xor eax, eax
a_11fa7d:
    call qword ptr [rip + d_18a668]
a_11fa83:
    mov esi, 0x2e
a_11fa88:
    mov rdi, r14
a_11fa8b:
    call a_127da2
a_11fa90:
    mov r15, rsp
a_11fa93:
    mov esi, 0x20
a_11fa98:
    mov rdi, r14
a_11fa9b:
    call a_127da2
a_11faa0:
    mov rcx, r14
a_11faa3:
    lea rdx, [rip + d_18764a]
a_11faaa:
    mov esi, 0x400
a_11faaf:
    mov rdi, r15
a_11fab2:
    xor eax, eax
a_11fab4:
    call qword ptr [rip + d_18a668]
a_11faba:
    mov rdi, r15
a_11fabd:
    call a_127b12
a_11fac2:
    test eax, eax
a_11fac4:
    .byte 0x75
    .byte (a_11fb04 - . - 1) & 0xff
a_11fac6:
    mov rdi, qword ptr [r13]
a_11faca:
    xor esi, esi
a_11facc:
    call a_1206a6
a_11fad1:
    lea rsi, [rip + d_186312]
a_11fad8:
    mov rdi, r15
a_11fadb:
    call qword ptr [rip + d_18a580]
a_11fae1:
    test rax, rax
a_11fae4:
    mov r14, rax
a_11fae7:
    .byte 0x74
    .byte (a_11fb04 - . - 1) & 0xff
a_11fae9:
    mov rdi, rax
a_11faec:
    lea rsi, [rip + d_187cc8]
a_11faf3:
    xor eax, eax
a_11faf5:
    call qword ptr [rip + d_18a678]
a_11fafb:
    mov rdi, r14
a_11fafe:
    call qword ptr [rip + d_18a568]
a_11fb04:
    inc r12
a_11fb07:
    .byte 0xe9
    .long a_11fa1b - . - 4
