/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100863, "ax"
    .globl f_sub_100863
f_sub_100863:
a_100863:
    endbr64
a_100867:
    push r13
a_100869:
    push r12
a_10086b:
    push rbp
a_10086c:
    mov rbp, rdi
a_10086f:
    push rbx
a_100870:
    push rcx
a_100871:
    mov rdi, qword ptr [rdi + 8]
a_100875:
    xor ebx, ebx
a_100877:
    call a_100384
a_10087c:
    test rax, rax
a_10087f:
    .byte 0x74
    .byte (a_100885 - . - 1) & 0xff
a_100881:
    mov rbx, qword ptr [rax + 0x10]
a_100885:
    mov rdi, rbp
a_100888:
    call qword ptr [rip + 0x9bfaa]
a_10088e:
    test eax, eax
a_100890:
    mov r12d, eax
a_100893:
    .byte 0x75
    .byte (a_10089b - . - 1) & 0xff
a_100895:
    cmp dword ptr [rbp + 4], 0
a_100899:
    .byte 0x74
    .byte (a_1008e9 - . - 1) & 0xff
a_10089b:
    test rbx, rbx
a_10089e:
    .byte 0x74
    .byte (a_1008e9 - . - 1) & 0xff
a_1008a0:
    cmp word ptr [rbx + 0x50], 2
a_1008a5:
    .byte 0x75
    .byte (a_1008e9 - . - 1) & 0xff
a_1008a7:
    lea r13, [rbx + 0x260]
a_1008ae:
    mov rdi, r13
a_1008b1:
    call a_1007f0
a_1008b6:
    test eax, eax
a_1008b8:
    .byte 0x75
    .byte (a_1008e9 - . - 1) & 0xff
a_1008ba:
    mov edx, 0xa0
a_1008bf:
    mov rsi, r13
a_1008c2:
    mov rdi, rbx
a_1008c5:
    xor r12d, r12d
a_1008c8:
    call qword ptr [rip + 0x9c0a2]
a_1008ce:
    lea rdi, [rbx + 0xa0]
a_1008d5:
    mov edx, 0x360
a_1008da:
    xor esi, esi
a_1008dc:
    call qword ptr [rip + 0x9c086]
a_1008e2:
    mov dword ptr [rbp + 4], 0
a_1008e9:
    pop rdx
a_1008ea:
    mov eax, r12d
a_1008ed:
    pop rbx
a_1008ee:
    pop rbp
a_1008ef:
    pop r12
a_1008f1:
    pop r13
a_1008f3:
    ret
