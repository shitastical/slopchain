/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c304, "ax"
    .globl f_sub_18c304
f_sub_18c304:
    .globl a_18c304
a_18c304:
    endbr64
a_18c308:
    test ecx, ecx
a_18c30a:
    mov r9, rdi
a_18c30d:
    .byte 0x7e
    .byte (a_18c35e - . - 1) & 0xff
a_18c30f:
    add rdx, 0x270
a_18c316:
    xor eax, eax
a_18c318:
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18c31c:
    cmp esi, eax
a_18c31e:
    .byte 0x74
    .byte (a_18c354 - . - 1) & 0xff
a_18c320:
    mov rdi, qword ptr [rdx - 0x250]
a_18c327:
    test rdi, rdi
a_18c32a:
    .byte 0x74
    .byte (a_18c354 - . - 1) & 0xff
a_18c32c:
    mov r8, qword ptr [r9 + 8]
a_18c330:
    prefetcht0 byte ptr [rdx]
a_18c333:
    mov r10, qword ptr [rdx - 0x268]
a_18c33a:
    cmp r8, r10
a_18c33d:
    .byte 0x72
    .byte (a_18c354 - . - 1) & 0xff
a_18c33f:
    add r8, qword ptr [r9 + 0x20]
a_18c343:
    add rdi, r10
a_18c346:
    cmp r8, rdi
a_18c349:
    .byte 0x76
    .byte (a_18c364 - . - 1) & 0xff
a_18c34b:
    .byte 0x66, 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_18c354:
    inc eax
a_18c356:
    add rdx, 0x38
a_18c35a:
    cmp ecx, eax
a_18c35c:
    .byte 0x75
    .byte (a_18c31c - . - 1) & 0xff
a_18c35e:
    xor eax, eax
a_18c360:
    ret
    .byte 0x0f, 0x1f, 0x00
a_18c364:
    mov eax, 1
a_18c369:
    ret
