/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10021f, "ax"
    .globl f_sub_10021f
f_sub_10021f:
    .globl a_10021f
a_10021f:
    endbr64
a_100223:
    push rbp
a_100224:
    mov edx, 4
a_100229:
    push rbx
a_10022a:
    mov rbp, rsi
a_10022d:
    mov rbx, rdi
a_100230:
    lea rsi, [rip + d_113ee0]
a_100237:
    push rcx
a_100238:
    call qword ptr [rip + 0x9c722]
a_10023e:
    test eax, eax
a_100240:
    .byte 0x0f, 0x85
    .long a_1002d2 - . - 4
a_100246:
    mov r8d, eax
a_100249:
    mov rax, qword ptr [rbx + 0x20]
a_10024d:
    test rax, rax
a_100250:
    .byte 0x74
    .byte (a_100265 - . - 1) & 0xff
a_100252:
    add rax, rbx
a_100255:
    mov rdx, rax
a_100258:
    .byte 0x74
    .byte (a_100265 - . - 1) & 0xff
a_10025a:
    movzx r9d, word ptr [rbx + 0x38]
a_10025f:
    xor esi, esi
a_100261:
    xor eax, eax
a_100263:
    .byte 0xeb
    .byte (a_100270 - . - 1) & 0xff
a_100265:
    movzx r9d, word ptr [rbx + 0x3c]
a_10026a:
    xor esi, esi
a_10026c:
    xor eax, eax
a_10026e:
    .byte 0xeb
    .byte (a_1002c2 - . - 1) & 0xff
a_100270:
    cmp r9d, esi
a_100273:
    .byte 0x7e
    .byte (a_1002c7 - . - 1) & 0xff
a_100275:
    movzx ecx, word ptr [rbx + 0x36]
a_100279:
    imul ecx, esi
a_10027c:
    movsxd rcx, ecx
a_10027f:
    mov rdi, qword ptr [rdx + rcx + 0x18]
a_100284:
    add rdi, qword ptr [rdx + rcx + 0x28]
a_100289:
    cmp rax, rdi
a_10028c:
    cmovb rax, rdi
a_100290:
    inc esi
a_100292:
    .byte 0xeb
    .byte (a_100270 - . - 1) & 0xff
a_100294:
    mov rdx, qword ptr [rbx + 0x28]
a_100298:
    test rdx, rdx
a_10029b:
    .byte 0x74
    .byte (a_1002da - . - 1) & 0xff
a_10029d:
    mov rcx, rdx
a_1002a0:
    add rcx, rbx
a_1002a3:
    .byte 0x74
    .byte (a_1002da - . - 1) & 0xff
a_1002a5:
    movzx edx, word ptr [rbx + 0x3a]
a_1002a9:
    imul edx, esi
a_1002ac:
    movsxd rdx, edx
a_1002af:
    mov rdi, qword ptr [rcx + rdx + 0x10]
a_1002b4:
    add rdi, qword ptr [rcx + rdx + 0x20]
a_1002b9:
    cmp rax, rdi
a_1002bc:
    cmovb rax, rdi
a_1002c0:
    inc esi
a_1002c2:
    cmp r9d, esi
a_1002c5:
    .byte 0x7f
    .byte (a_100294 - . - 1) & 0xff
a_1002c7:
    test rbp, rbp
a_1002ca:
    .byte 0x74
    .byte (a_1002e4 - . - 1) & 0xff
a_1002cc:
    mov qword ptr [rbp], rax
a_1002d0:
    .byte 0xeb
    .byte (a_1002e4 - . - 1) & 0xff
a_1002d2:
    mov r8d, 1
a_1002d8:
    .byte 0xeb
    .byte (a_1002e4 - . - 1) & 0xff
a_1002da:
    mov rax, qword ptr [0x10]
a_1002e2:
    ud2
a_1002e4:
    pop rdx
a_1002e5:
    mov eax, r8d
a_1002e8:
    pop rbx
a_1002e9:
    pop rbp
a_1002ea:
    ret
