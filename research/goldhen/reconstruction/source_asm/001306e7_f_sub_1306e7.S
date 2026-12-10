/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1306e7, "ax"
    .globl f_sub_1306e7
f_sub_1306e7:
a_1306e7:
    endbr64
a_1306eb:
    push r15
a_1306ed:
    push r14
a_1306ef:
    push r13
a_1306f1:
    push r12
a_1306f3:
    push rbp
a_1306f4:
    push rbx
a_1306f5:
    sub rsp, 0x1000
a_1306fc:
    or qword ptr [rsp], 0
a_130701:
    sub rsp, 0x1000
a_130708:
    or qword ptr [rsp], 0
a_13070d:
    sub rsp, 0xe8
a_130714:
    xor ebx, ebx
a_130716:
    mov qword ptr [rsp + 8], rsi
a_13071b:
    and ecx, 0xfffffff9
a_13071e:
    mov qword ptr [rdx], 0
a_130725:
    mov r13d, ecx
a_130728:
    mov dword ptr [rsp + 0x28], 0
a_130730:
    mov r14, rdi
a_130733:
    mov r12, rdx
a_130736:
    xor r15d, r15d
a_130739:
    xor ebp, ebp
a_13073b:
    or r13d, 4
a_13073f:
    mov rax, qword ptr [rsp + 8]
a_130744:
    mov rdx, rbx
a_130747:
    xor r8d, r8d
a_13074a:
    sub rax, r15
a_13074d:
    mov qword ptr [rsp + 0x18], rax
a_130752:
    mov rax, qword ptr [r12]
a_130756:
    sub rdx, rax
a_130759:
    test rbp, rbp
a_13075c:
    mov qword ptr [rsp + 0x20], rdx
a_130761:
    .byte 0x74
    .byte (a_130768 - . - 1) & 0xff
a_130763:
    lea r8, [rbp + rax]
a_130768:
    lea rdx, [rsp + 0x18]
a_13076d:
    lea rdi, [rsp + 0x28]
a_130772:
    push rax
a_130773:
    push r13
a_130775:
    lea r9, [rsp + 0x30]
a_13077a:
    mov rcx, rbp
a_13077d:
    lea rsi, [r14 + r15]
a_130781:
    call a_12ed1b
a_130786:
    pop rdx
a_130787:
    test eax, eax
a_130789:
    pop rcx
a_13078a:
    .byte 0x78
    .byte (a_1307c3 - . - 1) & 0xff
a_13078c:
    cmp eax, 1
a_13078f:
    .byte 0x74
    .byte (a_1307c3 - . - 1) & 0xff
a_130791:
    mov rdx, qword ptr [rsp + 0x20]
a_130796:
    add r15, qword ptr [rsp + 0x18]
a_13079b:
    add qword ptr [r12], rdx
a_13079f:
    test eax, eax
a_1307a1:
    .byte 0x74
    .byte (a_1307e0 - . - 1) & 0xff
a_1307a3:
    mov eax, 0x80
a_1307a8:
    add rbx, rbx
a_1307ab:
    cmp rbx, rax
a_1307ae:
    mov rdi, rbp
a_1307b1:
    cmovb rbx, rax
a_1307b5:
    mov rsi, rbx
a_1307b8:
    call qword ptr [rip + d_18a680]
a_1307be:
    test rax, rax
a_1307c1:
    .byte 0x75
    .byte (a_1307d8 - . - 1) & 0xff
a_1307c3:
    mov rdi, rbp
a_1307c6:
    xor ebp, ebp
a_1307c8:
    call qword ptr [rip + d_18a690]
a_1307ce:
    mov qword ptr [r12], 0
a_1307d6:
    .byte 0xeb
    .byte (a_1307e0 - . - 1) & 0xff
a_1307d8:
    mov rbp, rax
a_1307db:
    .byte 0xe9
    .long a_13073f - . - 4
a_1307e0:
    add rsp, 0x20e8
a_1307e7:
    mov rax, rbp
a_1307ea:
    pop rbx
a_1307eb:
    pop rbp
a_1307ec:
    pop r12
a_1307ee:
    pop r13
a_1307f0:
    pop r14
a_1307f2:
    pop r15
a_1307f4:
    ret
