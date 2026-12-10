/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c374, "ax"
    .globl f_sub_18c374
f_sub_18c374:
    .globl a_18c374
a_18c374:
    endbr64
a_18c378:
    push r15
a_18c37a:
    movsxd rax, esi
a_18c37d:
    push r14
a_18c37f:
    push r13
a_18c381:
    push r12
a_18c383:
    push rbp
a_18c384:
    push rbx
a_18c385:
    mov r13, rdi
a_18c388:
    sub rsp, 0x18
a_18c38c:
    lea rdi, [rax + rax*4]
a_18c390:
    mov r12, rax
a_18c393:
    lea rax, [rip + 0x7b3a]
a_18c39a:
    shl rdi, 3
a_18c39e:
    mov qword ptr [rsp + 8], rdx
a_18c3a3:
    call qword ptr [rax]
a_18c3a5:
    test rax, rax
a_18c3a8:
    mov r14, rax
a_18c3ab:
    .byte 0x0f, 0x84
    .long a_18c44f - . - 4
a_18c3b1:
    test r12d, r12d
a_18c3b4:
    .byte 0x0f, 0x8e
    .long a_18c464 - . - 4
a_18c3ba:
    mov rbx, r13
a_18c3bd:
    xor ebp, ebp
a_18c3bf:
    xor r15d, r15d
a_18c3c2:
    .byte 0xeb
    .byte (a_18c3cf - . - 1) & 0xff
a_18c3c4:
    inc ebp
a_18c3c6:
    add rbx, 0x38
a_18c3ca:
    cmp r12d, ebp
a_18c3cd:
    .byte 0x74
    .byte (a_18c447 - . - 1) & 0xff
a_18c3cf:
    cmp qword ptr [rbx + 0x20], 0
a_18c3d4:
    .byte 0x74
    .byte (a_18c3c4 - . - 1) & 0xff
a_18c3d6:
    mov esi, ebp
a_18c3d8:
    mov ecx, r12d
a_18c3db:
    mov rdx, r13
a_18c3de:
    mov rdi, rbx
a_18c3e1:
    call a_18c304
a_18c3e6:
    mov esi, dword ptr [rbx]
a_18c3e8:
    test eax, eax
a_18c3ea:
    .byte 0x74
    .byte (a_18c3f4 - . - 1) & 0xff
a_18c3ec:
    cmp esi, 0x6fffff01
a_18c3f2:
    .byte 0x75
    .byte (a_18c3c4 - . - 1) & 0xff
a_18c3f4:
    mov rdx, qword ptr [rbx + 0x30]
a_18c3f8:
    movsxd rax, r15d
a_18c3fb:
    mov rdi, qword ptr [rbx + 0x20]
a_18c3ff:
    lea rax, [rax + rax*4]
a_18c403:
    lea rax, [r14 + rax*8]
a_18c407:
    prefetcht0 byte ptr [rbx + 0x148]
a_18c40e:
    inc r15d
a_18c411:
    mov dword ptr [rax], ebp
a_18c413:
    lea rcx, [rdi + rdx - 1]
a_18c418:
    neg rdx
a_18c41b:
    and rdx, rcx
a_18c41e:
    mov qword ptr [rax + 0x18], rdi
a_18c422:
    mov qword ptr [rax + 0x10], rdx
a_18c426:
    mov rdx, qword ptr [rbx + 8]
a_18c42a:
    mov qword ptr [rax + 8], rdx
a_18c42e:
    xor edx, edx
a_18c430:
    cmp esi, 0x6fffff01
a_18c436:
    setne dl
a_18c439:
    inc ebp
a_18c43b:
    add rbx, 0x38
a_18c43f:
    cmp r12d, ebp
a_18c442:
    mov dword ptr [rax + 0x20], edx
a_18c445:
    .byte 0x75
    .byte (a_18c3cf - . - 1) & 0xff
a_18c447:
    mov rax, qword ptr [rsp + 8]
a_18c44c:
    mov dword ptr [rax], r15d
a_18c44f:
    add rsp, 0x18
a_18c453:
    mov rax, r14
a_18c456:
    pop rbx
a_18c457:
    pop rbp
a_18c458:
    pop r12
a_18c45a:
    pop r13
a_18c45c:
    pop r14
a_18c45e:
    pop r15
a_18c460:
    ret
    .byte 0x0f, 0x1f, 0x00
a_18c464:
    mov rax, qword ptr [rsp + 8]
a_18c469:
    xor r15d, r15d
a_18c46c:
    mov dword ptr [rax], r15d
a_18c46f:
    .byte 0xeb
    .byte (a_18c44f - . - 1) & 0xff
