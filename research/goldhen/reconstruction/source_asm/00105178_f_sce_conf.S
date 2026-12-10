/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105178, "ax"
    .globl f_sce_conf
f_sce_conf:
    .globl a_105178
a_105178:
    endbr64
a_10517c:
    push r15
a_10517e:
    push r14
a_105180:
    push r13
a_105182:
    push r12
a_105184:
    push rbp
a_105185:
    mov r12, rsi
a_105188:
    sub rsp, 0x10
a_10518c:
    test rdi, rdi
a_10518f:
    .byte 0x74
    .byte (a_10519d - . - 1) & 0xff
a_105191:
    cmp dword ptr [rdi + 0xb0], 0
a_105198:
    mov rbp, rdi
a_10519b:
    .byte 0x75
    .byte (a_1051b5 - . - 1) & 0xff
a_10519d:
    lea rdi, [rip + d_19af60]
a_1051a4:
    call a_103965
a_1051a9:
    test rax, rax
a_1051ac:
    mov rbp, rax
a_1051af:
    .byte 0x0f, 0x84
    .long a_1052c0 - . - 4
a_1051b5:
    cmp dword ptr [rbp + 0xb0], 0
a_1051bc:
    .byte 0x0f, 0x84
    .long a_1052c0 - . - 4
a_1051c2:
    test r12, r12
a_1051c5:
    .byte 0x0f, 0x84
    .long a_1052c0 - . - 4
a_1051cb:
    mov r14, qword ptr [rbp + 0x10]
a_1051cf:
    test r14, r14
a_1051d2:
    .byte 0x0f, 0x84
    .long a_1052c0 - . - 4
a_1051d8:
    xor esi, esi
a_1051da:
    mov rdi, r14
a_1051dd:
    call a_113dbd
a_1051e2:
    xor edx, edx
a_1051e4:
    xor esi, esi
a_1051e6:
    mov rcx, r14
a_1051e9:
    mov rdi, r12
a_1051ec:
    call a_105922
a_1051f1:
    test eax, eax
a_1051f3:
    mov r13d, eax
a_1051f6:
    .byte 0x0f, 0x88
    .long a_1052c0 - . - 4
a_1051fc:
    xor esi, esi
a_1051fe:
    mov rcx, r14
a_105201:
    mov edx, 2
a_105206:
    mov edi, eax
a_105208:
    call a_105c09
a_10520d:
    test rax, rax
a_105210:
    mov r15, rax
a_105213:
    .byte 0x0f, 0x84
    .long a_1052a5 - . - 4
a_105219:
    xor edx, edx
a_10521b:
    xor esi, esi
a_10521d:
    mov rcx, r14
a_105220:
    mov edi, r13d
a_105223:
    call a_105c09
a_105228:
    mov edi, r15d
a_10522b:
    mov dword ptr [rsp + 0xc], r15d
a_105230:
    call a_113e99
a_105235:
    test rax, rax
a_105238:
    mov r12, rax
a_10523b:
    .byte 0x74
    .byte (a_1052a5 - . - 1) & 0xff
a_10523d:
    mov edx, dword ptr [rsp + 0xc]
a_105241:
    mov rcx, r14
a_105244:
    mov rsi, rax
a_105247:
    mov edi, r13d
a_10524a:
    call a_10586a
a_10524f:
    test eax, eax
a_105251:
    .byte 0x78
    .byte (a_1052a8 - . - 1) & 0xff
a_105253:
    mov rsi, r14
a_105256:
    mov edi, r13d
a_105259:
    call a_10597e
a_10525e:
    mov rsi, r15
a_105261:
    mov rdi, r12
a_105264:
    call a_104a23
a_105269:
    test eax, eax
a_10526b:
    .byte 0x74
    .byte (a_105285 - . - 1) & 0xff
a_10526d:
    dec eax
a_10526f:
    mov eax, 2
a_105274:
    .byte 0x75
    .byte (a_105293 - . - 1) & 0xff
a_105276:
    xor edx, edx
a_105278:
    mov rsi, r12
a_10527b:
    mov rdi, rbp
a_10527e:
    call a_1050a9
a_105283:
    .byte 0xeb
    .byte (a_105293 - . - 1) & 0xff
a_105285:
    mov rdx, r15
a_105288:
    mov rsi, r12
a_10528b:
    mov rdi, rbp
a_10528e:
    call a_104fc3
a_105293:
    mov rdi, r12
a_105296:
    mov dword ptr [rsp + 0xc], eax
a_10529a:
    call a_113eb1
a_10529f:
    mov eax, dword ptr [rsp + 0xc]
a_1052a3:
    .byte 0xeb
    .byte (a_1052c5 - . - 1) & 0xff
a_1052a5:
    xor r12d, r12d
a_1052a8:
    mov rsi, r14
a_1052ab:
    mov edi, r13d
a_1052ae:
    call a_10597e
a_1052b3:
    test r12, r12
a_1052b6:
    .byte 0x74
    .byte (a_1052c0 - . - 1) & 0xff
a_1052b8:
    mov rdi, r12
a_1052bb:
    call a_113eb1
a_1052c0:
    mov eax, 1
a_1052c5:
    add rsp, 0x10
a_1052c9:
    pop rbp
a_1052ca:
    pop r12
a_1052cc:
    pop r13
a_1052ce:
    pop r14
a_1052d0:
    pop r15
a_1052d2:
    ret
