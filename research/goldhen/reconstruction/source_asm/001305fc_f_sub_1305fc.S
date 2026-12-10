/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1305fc, "ax"
    .globl f_sub_1305fc
f_sub_1305fc:
a_1305fc:
    endbr64
a_130600:
    push r15
a_130602:
    push r14
a_130604:
    push r13
a_130606:
    push r12
a_130608:
    push rbp
a_130609:
    push rbx
a_13060a:
    sub rsp, 0x78
a_13060e:
    mov rbx, rcx
a_130611:
    mov rbp, rsp
a_130614:
    mov r13, rsi
a_130617:
    mov r14, rdi
a_13061a:
    xor esi, esi
a_13061c:
    mov r15, rdx
a_13061f:
    mov rdi, rbp
a_130622:
    mov edx, 0x70
a_130627:
    mov r12d, 0xffffd8f0
a_13062d:
    call qword ptr [rip + d_18a650]
a_130633:
    mov rdx, qword ptr [rbx]
a_130636:
    mov ecx, 0xffffffff
a_13063b:
    mov rax, qword ptr [r13]
a_13063f:
    mov rsi, rdx
a_130642:
    or rsi, rax
a_130645:
    cmp rsi, rcx
a_130648:
    .byte 0x77
    .byte (a_1306b9 - . - 1) & 0xff
a_13064a:
    mov rdi, rbp
a_13064d:
    mov qword ptr [rsp], r15
a_130651:
    mov dword ptr [rsp + 8], edx
a_130655:
    mov qword ptr [rsp + 0x18], r14
a_13065a:
    mov dword ptr [rsp + 0x20], eax
a_13065e:
    call a_12d892
a_130663:
    test eax, eax
a_130665:
    mov r12d, eax
a_130668:
    .byte 0x75
    .byte (a_1306b9 - . - 1) & 0xff
a_13066a:
    mov esi, 4
a_13066f:
    mov rdi, rbp
a_130672:
    call a_1302e3
a_130677:
    mov r12d, eax
a_13067a:
    mov eax, dword ptr [rsp + 8]
a_13067e:
    sub qword ptr [rbx], rax
a_130681:
    cmp r12d, 1
a_130685:
    .byte 0x74
    .byte (a_1306a5 - . - 1) & 0xff
a_130687:
    mov rdi, rbp
a_13068a:
    call a_12d740
a_13068f:
    cmp r12d, -5
a_130693:
    .byte 0x75
    .byte (a_1306b9 - . - 1) & 0xff
a_130695:
    cmp dword ptr [rsp + 8], 0
a_13069a:
    mov eax, 0xfffffffd
a_13069f:
    cmove r12d, eax
a_1306a3:
    .byte 0xeb
    .byte (a_1306b9 - . - 1) & 0xff
a_1306a5:
    mov rax, qword ptr [rsp + 0x28]
a_1306aa:
    mov rdi, rbp
a_1306ad:
    mov qword ptr [r13], rax
a_1306b1:
    call a_12d740
a_1306b6:
    mov r12d, eax
a_1306b9:
    add rsp, 0x78
a_1306bd:
    mov eax, r12d
a_1306c0:
    pop rbx
a_1306c1:
    pop rbp
a_1306c2:
    pop r12
a_1306c4:
    pop r13
a_1306c6:
    pop r14
a_1306c8:
    pop r15
a_1306ca:
    ret
