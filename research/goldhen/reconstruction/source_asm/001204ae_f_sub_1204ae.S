/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1204ae, "ax"
    .globl f_sub_1204ae
f_sub_1204ae:
    .globl a_1204ae
a_1204ae:
    push r15
a_1204b0:
    push r14
a_1204b2:
    push r13
a_1204b4:
    push r12
a_1204b6:
    push rbp
a_1204b7:
    push rbx
a_1204b8:
    sub rsp, 0x128
a_1204bf:
    mov r13, rdi
a_1204c2:
    lea r14, [rsp + 0x18]
a_1204c7:
    xor edi, edi
a_1204c9:
    mov r12, rsi
a_1204cc:
    mov rsi, r14
a_1204cf:
    call a_11b1a2
a_1204d4:
    mov rdi, qword ptr [rsp + 0x18]
a_1204d9:
    test rdi, rdi
a_1204dc:
    .byte 0x75
    .byte (a_1204e8 - . - 1) & 0xff
a_1204de:
    mov eax, 1
a_1204e3:
    .byte 0xe9
    .long a_1205a7 - . - 4
a_1204e8:
    imul rdi, rdi, 0x24
a_1204ec:
    call qword ptr [rip + d_18a698]
a_1204f2:
    test rax, rax
a_1204f5:
    mov rbp, rax
a_1204f8:
    .byte 0x74
    .byte (a_1204de - . - 1) & 0xff
a_1204fa:
    mov rsi, r14
a_1204fd:
    mov rdi, rax
a_120500:
    call a_11b1a2
a_120505:
    mov rbx, rbp
a_120508:
    xor r14d, r14d
a_12050b:
    cmp r14, qword ptr [rsp + 0x18]
a_120510:
    .byte 0x73
    .byte (a_12054d - . - 1) & 0xff
a_120512:
    mov rcx, qword ptr [rip + d_18a630]
a_120519:
    mov rdi, r13
a_12051c:
    mov r15, rbx
a_12051f:
    mov qword ptr [rsp + 8], rcx
a_120524:
    call qword ptr [rip + d_18a628]
a_12052a:
    mov rcx, qword ptr [rsp + 8]
a_12052f:
    mov rdi, rbx
a_120532:
    mov rdx, rax
a_120535:
    mov rsi, r13
a_120538:
    add rbx, 0x24
a_12053c:
    call rcx
a_12053e:
    test eax, eax
a_120540:
    .byte 0x75
    .byte (a_120548 - . - 1) & 0xff
a_120542:
    mov ebx, dword ptr [r15 + 0x20]
a_120546:
    .byte 0xeb
    .byte (a_12054f - . - 1) & 0xff
a_120548:
    inc r14
a_12054b:
    .byte 0xeb
    .byte (a_12050b - . - 1) & 0xff
a_12054d:
    xor ebx, ebx
a_12054f:
    mov rdi, rbp
a_120552:
    call qword ptr [rip + d_18a690]
a_120558:
    or eax, 0xffffffff
a_12055b:
    test ebx, ebx
a_12055d:
    .byte 0x74
    .byte (a_1205a7 - . - 1) & 0xff
a_12055f:
    movsxd rbp, ebx
a_120562:
    lea r13, [rsp + 0x20]
a_120567:
    xor edx, edx
a_120569:
    mov esi, 0xa
a_12056e:
    mov rdi, rbp
a_120571:
    call a_11b1df
a_120576:
    mov edx, 0x100
a_12057b:
    xor esi, esi
a_12057d:
    mov rdi, r13
a_120580:
    call qword ptr [rip + d_18a650]
a_120586:
    mov edx, 0xff
a_12058b:
    mov rsi, r12
a_12058e:
    mov rdi, r13
a_120591:
    call qword ptr [rip + d_18a618]
a_120597:
    mov rdx, r13
a_12059a:
    mov esi, 0xc
a_12059f:
    mov rdi, rbp
a_1205a2:
    call a_11b1df
a_1205a7:
    add rsp, 0x128
a_1205ae:
    pop rbx
a_1205af:
    pop rbp
a_1205b0:
    pop r12
a_1205b2:
    pop r13
a_1205b4:
    pop r14
a_1205b6:
    pop r15
a_1205b8:
    ret
