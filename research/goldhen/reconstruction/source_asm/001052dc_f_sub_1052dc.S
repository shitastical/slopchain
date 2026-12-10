/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1052dc, "ax"
    .globl f_sub_1052dc
f_sub_1052dc:
    .globl a_1052dc
a_1052dc:
    endbr64
a_1052e0:
    push r13
a_1052e2:
    push r12
a_1052e4:
    push rbp
a_1052e5:
    push rbx
a_1052e6:
    sub rsp, 0x18
a_1052ea:
    test rdi, rdi
a_1052ed:
    .byte 0x74
    .byte (a_105352 - . - 1) & 0xff
a_1052ef:
    test rsi, rsi
a_1052f2:
    mov rbx, rsi
a_1052f5:
    .byte 0x74
    .byte (a_105352 - . - 1) & 0xff
a_1052f7:
    mov rbp, rdi
a_1052fa:
    mov edi, 6
a_1052ff:
    call a_113e99
a_105304:
    xor esi, esi
a_105306:
    mov edx, 6
a_10530b:
    mov r12, rax
a_10530e:
    mov rdi, rax
a_105311:
    call qword ptr [rip + 0x97651]
a_105317:
    mov rdi, rbp
a_10531a:
    mov r13, qword ptr [rip + 0x9764f]
a_105321:
    call a_105f2a
a_105326:
    mov rdi, rbx
a_105329:
    vmovss dword ptr [rsp + 0xc], xmm0
a_10532f:
    call a_105f2a
a_105334:
    vmovss xmm1, dword ptr [rsp + 0xc]
a_10533a:
    mov edx, 5
a_10533f:
    mov rdi, r12
a_105342:
    vcomiss xmm1, xmm0
a_105346:
    cmovbe rbp, rbx
a_10534a:
    mov rsi, rbp
a_10534d:
    call r13
a_105350:
    .byte 0xeb
    .byte (a_105355 - . - 1) & 0xff
a_105352:
    xor r12d, r12d
a_105355:
    add rsp, 0x18
a_105359:
    mov rax, r12
a_10535c:
    pop rbx
a_10535d:
    pop rbp
a_10535e:
    pop r12
a_105360:
    pop r13
a_105362:
    ret
