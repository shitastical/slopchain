/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12683e, "ax"
    .globl f_shellui_sce_vsh_shell_monitor
f_shellui_sce_vsh_shell_monitor:
a_12683e:
    endbr64
a_126842:
    push r13
a_126844:
    mov r13, rdi
a_126847:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12684e:
    push r12
a_126850:
    lea r12, [rip + d_185585]
a_126857:
    push rbp
a_126858:
    lea rdx, [rip + d_1883ef]
a_12685f:
    mov rsi, r12
a_126862:
    call a_11e562
a_126867:
    test rax, rax
a_12686a:
    .byte 0x75
    .byte (a_126874 - . - 1) & 0xff
a_12686c:
    xor r8d, r8d
a_12686f:
    .byte 0xe9
    .long a_126904 - . - 4
a_126874:
    mov rdi, r13
a_126877:
    mov rbp, rax
a_12687a:
    xor eax, eax
a_12687c:
    call a_11e5a2
a_126881:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126888:
    mov ecx, 1
a_12688d:
    lea rdx, [rip + d_188a6f]
a_126894:
    mov rsi, rbp
a_126897:
    mov r13, rax
a_12689a:
    call a_11e7be
a_12689f:
    test rax, rax
a_1268a2:
    .byte 0x74
    .byte (a_12686c - . - 1) & 0xff
a_1268a4:
    mov rdi, r13
a_1268a7:
    call rax
a_1268a9:
    test eax, eax
a_1268ab:
    mov ebp, eax
a_1268ad:
    .byte 0x7e
    .byte (a_12686c - . - 1) & 0xff
a_1268af:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1268b6:
    mov rsi, r12
a_1268b9:
    lea rdx, [rip + d_188a78]
a_1268c0:
    call a_11e562
a_1268c5:
    test rax, rax
a_1268c8:
    mov rsi, rax
a_1268cb:
    .byte 0x74
    .byte (a_12686c - . - 1) & 0xff
a_1268cd:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1268d4:
    mov ecx, 6
a_1268d9:
    lea rdx, [rip + d_188a80]
a_1268e0:
    call a_11e7be
a_1268e5:
    mov r8b, 1
a_1268e8:
    test rax, rax
a_1268eb:
    .byte 0x74
    .byte (a_126904 - . - 1) & 0xff
a_1268ed:
    xor r8d, r8d
a_1268f0:
    xor r9d, r9d
a_1268f3:
    xor ecx, ecx
a_1268f5:
    or edx, 0xffffffff
a_1268f8:
    mov esi, 1
a_1268fd:
    mov edi, ebp
a_1268ff:
    call rax
a_126901:
    mov r8b, 1
a_126904:
    pop rbp
a_126905:
    mov eax, r8d
a_126908:
    pop r12
a_12690a:
    pop r13
a_12690c:
    ret
