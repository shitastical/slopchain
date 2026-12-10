/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128018, "ax"
    .globl f_sub_128018
f_sub_128018:
a_128018:
    endbr64
a_12801c:
    push rbx
a_12801d:
    mov rbx, rdi
a_128020:
    call qword ptr [rip + d_18a628]
a_128026:
    vxorps xmm0, xmm0, xmm0
a_12802a:
    vmovsd xmm2, qword ptr [rip + d_188e40]
a_128032:
    xor ecx, ecx
a_128034:
    mov edi, eax
a_128036:
    xor esi, esi
a_128038:
    dec eax
a_12803a:
    cmp edi, ecx
a_12803c:
    .byte 0x7e
    .byte (a_128069 - . - 1) & 0xff
a_12803e:
    movsx edx, byte ptr [rbx + rcx]
a_128042:
    cmp dl, 0x2e
a_128045:
    .byte 0x75
    .byte (a_12804d - . - 1) & 0xff
a_128047:
    mov esi, eax
a_128049:
    sub esi, ecx
a_12804b:
    .byte 0xeb
    .byte (a_128064 - . - 1) & 0xff
a_12804d:
    vcvtss2sd xmm0, xmm0, xmm0
a_128051:
    vmulsd xmm0, xmm0, xmm2
a_128055:
    sub edx, 0x30
a_128058:
    vcvtsi2sd xmm1, xmm1, edx
a_12805c:
    vaddsd xmm1, xmm1, xmm0
a_128060:
    vcvtsd2ss xmm0, xmm1, xmm1
a_128064:
    inc rcx
a_128067:
    .byte 0xeb
    .byte (a_12803a - . - 1) & 0xff
a_128069:
    vmovss xmm1, dword ptr [rip + d_1856f8]
a_128071:
    sub esi, 1
a_128074:
    .byte 0x72
    .byte (a_12807c - . - 1) & 0xff
a_128076:
    vdivss xmm0, xmm0, xmm1
a_12807a:
    .byte 0xeb
    .byte (a_128071 - . - 1) & 0xff
a_12807c:
    pop rbx
a_12807d:
    ret
