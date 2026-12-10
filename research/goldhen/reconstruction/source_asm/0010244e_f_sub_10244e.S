/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10244e, "ax"
    .globl f_sub_10244e
f_sub_10244e:
    .globl a_10244e
a_10244e:
    endbr64
a_102452:
    push rax
a_102453:
    mov rax, cr0
a_102456:
    and rax, 0xfffffffffffeffff
a_10245c:
    mov cr0, rax
a_10245f:
    mov rsi, qword ptr [rip + 0x9a2fa]
a_102466:
    mov edx, 2
a_10246b:
    mov edi, 0xb
a_102470:
    mov dword ptr [rip + 0x9a1b6], 1
a_10247a:
    call a_102410
a_10247f:
    mov edx, 8
a_102484:
    lea rsi, [rip - 0xd26]
a_10248b:
    mov edi, 0xc5
a_102490:
    call a_102410
a_102495:
    mov edx, 8
a_10249a:
    lea rsi, [rip + d_10182c]
a_1024a1:
    mov edi, 0xc6
a_1024a6:
    call a_102410
a_1024ab:
    mov edx, 8
a_1024b0:
    lea rsi, [rip + d_101ea9]
a_1024b7:
    mov edi, 0xc7
a_1024bc:
    call a_102410
a_1024c1:
    mov edx, 8
a_1024c6:
    lea rsi, [rip + d_101956]
a_1024cd:
    mov edi, 0xc8
a_1024d2:
    call a_102410
a_1024d7:
    mov edx, 8
a_1024dc:
    lea rsi, [rip + d_1021f7]
a_1024e3:
    mov edi, 0xc9
a_1024e8:
    call a_102410
a_1024ed:
    mov edx, 8
a_1024f2:
    lea rsi, [rip + d_102375]
a_1024f9:
    mov edi, 0x1f4
a_1024fe:
    call a_102410
a_102503:
    mov rax, cr0
a_102506:
    or rax, 0x10000
a_10250c:
    mov cr0, rax
a_10250f:
    xor eax, eax
a_102511:
    pop rdx
a_102512:
    ret
