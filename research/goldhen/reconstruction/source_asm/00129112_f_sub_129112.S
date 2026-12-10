/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129112, "ax"
    .globl f_sub_129112
f_sub_129112:
    .globl a_129112
a_129112:
    push r13
a_129114:
    push r12
a_129116:
    lea r13, [rip + d_183aa8]
a_12911d:
    push rbp
a_12911e:
    mov rbp, rdi
a_129121:
    push rbx
a_129122:
    mov rbx, rdi
a_129125:
    push rcx
a_129126:
    mov al, byte ptr [rbx]
a_129128:
    test al, al
a_12912a:
    .byte 0x74
    .byte (a_12915b - . - 1) & 0xff
a_12912c:
    cmp al, 0x22
a_12912e:
    lea r8, [rbx + 1]
a_129132:
    .byte 0x75
    .byte (a_12913a - . - 1) & 0xff
a_129134:
    mov byte ptr [rbp], 0
a_129138:
    .byte 0xeb
    .byte (a_12919a - . - 1) & 0xff
a_12913a:
    cmp al, 0x5c
a_12913c:
    .byte 0x75
    .byte (a_12918f - . - 1) & 0xff
a_12913e:
    mov cl, byte ptr [rbx + 1]
a_129141:
    xor eax, eax
a_129143:
    cmp cl, 0x75
a_129146:
    .byte 0x75
    .byte (a_12917a - . - 1) & 0xff
a_129148:
    xor r12d, r12d
a_12914b:
    movzx edi, byte ptr [rbx + r12 + 2]
a_129151:
    call qword ptr [rip + d_18a4d8]
a_129157:
    test eax, eax
a_129159:
    .byte 0x75
    .byte (a_129160 - . - 1) & 0xff
a_12915b:
    xor r8d, r8d
a_12915e:
    .byte 0xeb
    .byte (a_12919a - . - 1) & 0xff
a_129160:
    inc r12
a_129163:
    cmp r12, 4
a_129167:
    .byte 0x75
    .byte (a_12914b - . - 1) & 0xff
a_129169:
    add rbx, 5
a_12916d:
    mov al, 0x3f
a_12916f:
    .byte 0xeb
    .byte (a_12918f - . - 1) & 0xff
a_129171:
    inc rax
a_129174:
    cmp rax, 8
a_129178:
    .byte 0x74
    .byte (a_12915b - . - 1) & 0xff
a_12917a:
    cmp cl, byte ptr [r13 + rax*2]
a_12917f:
    .byte 0x75
    .byte (a_129171 - . - 1) & 0xff
a_129181:
    mov eax, eax
a_129183:
    mov al, byte ptr [r13 + rax*2 + 1]
a_129188:
    test al, al
a_12918a:
    .byte 0x74
    .byte (a_12915b - . - 1) & 0xff
a_12918c:
    mov rbx, r8
a_12918f:
    mov byte ptr [rbp], al
a_129192:
    inc rbx
a_129195:
    inc rbp
a_129198:
    .byte 0xeb
    .byte (a_129126 - . - 1) & 0xff
a_12919a:
    pop rdx
a_12919b:
    mov rax, r8
a_12919e:
    pop rbx
a_12919f:
    pop rbp
a_1291a0:
    pop r12
a_1291a2:
    pop r13
a_1291a4:
    ret
