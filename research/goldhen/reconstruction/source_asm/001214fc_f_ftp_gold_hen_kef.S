/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1214fc, "ax"
    .globl f_ftp_gold_hen_kef
f_ftp_gold_hen_kef:
    .globl a_1214fc
a_1214fc:
    endbr64
a_121500:
    push rbx
a_121501:
    lea rsi, [rip + d_187ce9]
a_121508:
    sub rsp, 0x10
a_12150c:
    mov ebx, edi
a_12150e:
    lea rdi, [rsp + 8]
a_121513:
    call qword ptr [rip + d_18a828]
a_121519:
    test eax, eax
a_12151b:
    .byte 0x79
    .byte (a_12153b - . - 1) & 0xff
a_12151d:
    mov byte ptr [rip + d_18aa49], 0
a_121524:
    call a_121f44
a_121529:
    test bl, bl
a_12152b:
    .byte 0x74
    .byte (a_12155c - . - 1) & 0xff
a_12152d:
    lea rdi, [rip + d_186bb4]
a_121534:
    call a_1272e0
a_121539:
    .byte 0xeb
    .byte (a_12155c - . - 1) & 0xff
a_12153b:
    cmp byte ptr [rip + d_18aa49], 0
a_121542:
    mov esi, 1
a_121547:
    mov rax, qword ptr [rip + d_18a820]
a_12154e:
    mov rdi, qword ptr [rsp + 8]
a_121553:
    .byte 0x75
    .byte (a_12155a - . - 1) & 0xff
a_121555:
    mov esi, 0x10
a_12155a:
    call rax
a_12155c:
    add rsp, 0x10
a_121560:
    pop rbx
a_121561:
    ret
