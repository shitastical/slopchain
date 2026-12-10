/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137506, "ax"
    .globl f_sub_137506
f_sub_137506:
a_137506:
    endbr64
a_13750a:
    push r15
a_13750c:
    push r14
a_13750e:
    push r13
a_137510:
    push r12
a_137512:
    push rbp
a_137513:
    or r12, 0xffffffffffffffff
a_137517:
    sub rsp, 0x10
a_13751b:
    test rdi, rdi
a_13751e:
    .byte 0x0f, 0x84
    .long a_1375cd - . - 4
a_137524:
    mov rax, rsi
a_137527:
    mov r14, rdi
a_13752a:
    or rax, rdx
a_13752d:
    test rsi, rsi
a_137530:
    mov r15, rsi
a_137533:
    mov r8, rdx
a_137536:
    .byte 0x75
    .byte (a_137541 - . - 1) & 0xff
a_137538:
    test rdx, rdx
a_13753b:
    .byte 0x0f, 0x85
    .long a_1375cd - . - 4
a_137541:
    xor r12d, r12d
a_137544:
    test rax, rax
a_137547:
    mov qword ptr [rsp + 8], r8
a_13754c:
    .byte 0x74
    .byte (a_1375cd - . - 1) & 0xff
a_13754e:
    mov edx, dword ptr [r14 + 0x10]
a_137552:
    mov esi, 0x20
a_137557:
    mov r12, 0xffffffffffffffeb
a_13755e:
    mov qword ptr [rsp], rdx
a_137562:
    mov r13, rdx
a_137565:
    mov rdi, rdx
a_137568:
    call qword ptr [rip + d_18a688]
a_13756e:
    test rax, rax
a_137571:
    mov rbp, rax
a_137574:
    .byte 0x74
    .byte (a_1375cd - . - 1) & 0xff
a_137576:
    mov dword ptr [r14 + 0x14], 1
a_13757e:
    mov r8, qword ptr [rsp + 8]
a_137583:
    mov rdx, qword ptr [rsp]
a_137587:
    mov rcx, r15
a_13758a:
    mov rsi, rax
a_13758d:
    mov rdi, r14
a_137590:
    call a_136cb4
a_137595:
    test rax, rax
a_137598:
    mov r12, rax
a_13759b:
    .byte 0x78
    .byte (a_1375c4 - . - 1) & 0xff
a_13759d:
    mov rdx, qword ptr [rsp]
a_1375a1:
    mov rsi, rbp
a_1375a4:
    mov rdi, r14
a_1375a7:
    call a_12d402
a_1375ac:
    test eax, eax
a_1375ae:
    movsxd r12, eax
a_1375b1:
    .byte 0x78
    .byte (a_1375c4 - . - 1) & 0xff
a_1375b3:
    mov edx, r13d
a_1375b6:
    mov rsi, rbp
a_1375b9:
    mov rdi, r14
a_1375bc:
    call a_12ce8f
a_1375c1:
    mov r12, rax
a_1375c4:
    mov rdi, rbp
a_1375c7:
    call qword ptr [rip + d_18a690]
a_1375cd:
    add rsp, 0x10
a_1375d1:
    mov rax, r12
a_1375d4:
    pop rbp
a_1375d5:
    pop r12
a_1375d7:
    pop r13
a_1375d9:
    pop r14
a_1375db:
    pop r15
a_1375dd:
    ret
