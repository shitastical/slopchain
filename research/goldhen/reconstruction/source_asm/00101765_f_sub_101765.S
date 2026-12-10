/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101765, "ax"
    .globl f_sub_101765
f_sub_101765:
a_101765:
    endbr64
a_101769:
    push r15
a_10176b:
    push r14
a_10176d:
    push r13
a_10176f:
    push r12
a_101771:
    push rbp
a_101772:
    push rbx
a_101773:
    sub rsp, 0x18
a_101777:
    cmp qword ptr [rsi + 8], 0
a_10177c:
    mov r13, rdi
a_10177f:
    mov eax, 1
a_101784:
    .byte 0x0f, 0x84
    .long a_101813 - . - 4
a_10178a:
    xor eax, eax
a_10178c:
    mov rbx, rsi
a_10178f:
    call a_113620
a_101794:
    movzx edi, ax
a_101797:
    call a_1067b7
a_10179c:
    cmp qword ptr [rbx], 0
a_1017a0:
    mov rax, qword ptr [rip + 0x9afe1]
a_1017a7:
    .byte 0x75
    .byte (a_1017c3 - . - 1) & 0xff
a_1017a9:
    mov rdx, qword ptr [rax]
a_1017ac:
    xor eax, eax
a_1017ae:
    mov rdx, qword ptr [rdx]
a_1017b1:
    inc eax
a_1017b3:
    test rdx, rdx
a_1017b6:
    .byte 0x75
    .byte (a_1017ae - . - 1) & 0xff
a_1017b8:
    mov rdx, qword ptr [rbx + 8]
a_1017bc:
    cdqe
a_1017be:
    mov qword ptr [rdx], rax
a_1017c1:
    .byte 0xeb
    .byte (a_101811 - . - 1) & 0xff
a_1017c3:
    mov rcx, qword ptr [rbx + 8]
a_1017c7:
    xor r15d, r15d
a_1017ca:
    mov rbp, qword ptr [rax]
a_1017cd:
    mov r12d, edx
a_1017d0:
    mov ecx, dword ptr [rcx]
a_1017d2:
    mov dword ptr [rsp + 0xc], ecx
a_1017d6:
    cmp dword ptr [rsp + 0xc], r15d
a_1017db:
    .byte 0x7e
    .byte (a_101811 - . - 1) & 0xff
a_1017dd:
    imul r14, r15, 0x24
a_1017e1:
    mov rdi, qword ptr [rbx]
a_1017e4:
    lea rsi, [rbp + r12]
a_1017e9:
    mov edx, 0x20
a_1017ee:
    inc r15
a_1017f1:
    add rdi, r14
a_1017f4:
    call qword ptr [rip + 0x9b176]
a_1017fa:
    mov edx, dword ptr [rbp + 0xb0]
a_101800:
    mov rbp, qword ptr [rbp]
a_101804:
    mov rax, qword ptr [rbx]
a_101807:
    test rbp, rbp
a_10180a:
    mov dword ptr [rax + r14 + 0x20], edx
a_10180f:
    .byte 0x75
    .byte (a_1017d6 - . - 1) & 0xff
a_101811:
    xor eax, eax
a_101813:
    movsxd rdx, eax
a_101816:
    mov qword ptr [r13 + 0x398], rdx
a_10181d:
    add rsp, 0x18
a_101821:
    pop rbx
a_101822:
    pop rbp
a_101823:
    pop r12
a_101825:
    pop r13
a_101827:
    pop r14
a_101829:
    pop r15
a_10182b:
    ret
