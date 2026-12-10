/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1142f6, "ax"
    .globl f_cheat_gold_hen_update_cheats
f_cheat_gold_hen_update_cheats:
    .globl a_1142f6
a_1142f6:
    endbr64
a_1142fa:
    lea rdi, [rip + d_184d53]
a_114301:
    xor eax, eax
a_114303:
    push rcx
a_114304:
    call a_127a03
a_114309:
    lea rdi, [rip + d_184d7d]
a_114310:
    xor eax, eax
a_114312:
    call a_127a03
a_114317:
    lea rdi, [rip + d_184d97]
a_11431e:
    xor eax, eax
a_114320:
    call a_127a03
a_114325:
    lea rdi, [rip + d_184f0b]
a_11432c:
    xor eax, eax
a_11432e:
    call a_127a03
a_114333:
    lea rdi, [rip + d_184f2a]
a_11433a:
    xor eax, eax
a_11433c:
    call a_127a03
a_114341:
    lea rdi, [rip + d_184f48]
a_114348:
    xor eax, eax
a_11434a:
    call a_127a03
a_11434f:
    lea rdi, [rip + d_184f66]
a_114356:
    xor eax, eax
a_114358:
    call a_127a03
a_11435d:
    mov qword ptr [rip + d_189d48], 0
a_114368:
    lea rax, [rip + d_189d48]
a_11436f:
    mov qword ptr [rip + d_189d50], 0
a_11437a:
    lea rdx, [rax + 0x500]
a_114381:
    mov qword ptr [rip + d_189d58], 0
a_11438c:
    mov qword ptr [rip + d_189d60], 0
a_114397:
    mov dword ptr [rip + d_189d68], 0xffffffff
a_1143a1:
    mov qword ptr [rip + d_189d70], 0
a_1143ac:
    mov dword ptr [rip + d_189d80], 0
a_1143b6:
    mov qword ptr [rip + d_189d88], 0
a_1143c1:
    mov qword ptr [rip + d_189d90], 0
a_1143cc:
    mov dword ptr [rip + d_189d98], 0
a_1143d6:
    mov qword ptr [rip + d_189d78], 0
a_1143e1:
    mov dword ptr [rax + 0x58], 0
a_1143e8:
    add rax, 0xa0
a_1143ee:
    mov qword ptr [rax + 0x40], 0
a_1143f6:
    mov qword ptr [rax + 0x48], 0
a_1143fe:
    cmp rax, rdx
a_114401:
    .byte 0x75
    .byte (a_1143e1 - . - 1) & 0xff
a_114403:
    cmp qword ptr [rip + d_189d28], 0
a_11440b:
    mov word ptr [rip + d_18a2a0], 0
a_114414:
    mov byte ptr [rip + d_18a2a2], 0
a_11441b:
    mov qword ptr [rip + d_189d38], 0
a_114426:
    mov qword ptr [rip + d_189d30], 0
a_114431:
    .byte 0x75
    .byte (a_11444e - . - 1) & 0xff
a_114433:
    xor r8d, r8d
a_114436:
    xor ecx, ecx
a_114438:
    lea rdx, [rip + d_1173f8]
a_11443f:
    xor esi, esi
a_114441:
    lea rdi, [rip + d_189d28]
a_114448:
    call qword ptr [rip + d_18a7b8]
a_11444e:
    mov al, 1
a_114450:
    pop rdx
a_114451:
    ret
