/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bf4b, "ax"
    .globl f_sub_12bf4b
f_sub_12bf4b:
    .globl a_12bf4b
a_12bf4b:
    xor eax, eax
a_12bf4d:
    test rdi, rdi
a_12bf50:
    .byte 0x0f, 0x84
    .long a_12c030 - . - 4
a_12bf56:
    push rbp
a_12bf57:
    push rbx
a_12bf58:
    push rcx
a_12bf59:
    cmp qword ptr [rdi + 0x68], 0
a_12bf5e:
    mov rbx, rdi
a_12bf61:
    .byte 0x75
    .byte (a_12bf69 - . - 1) & 0xff
a_12bf63:
    cmp dword ptr [rdi + 0x14], 0
a_12bf67:
    .byte 0x74
    .byte (a_12bf72 - . - 1) & 0xff
a_12bf69:
    mov dword ptr [rbx + 0x1c], 0x18
a_12bf70:
    .byte 0xeb
    .byte (a_12bfeb - . - 1) & 0xff
a_12bf72:
    cmp qword ptr [rdi + 0x28], 0
a_12bf77:
    mov ebp, esi
a_12bf79:
    .byte 0x75
    .byte (a_12bf86 - . - 1) & 0xff
a_12bf7b:
    lea rax, [rip - 0x1ad4]
a_12bf82:
    mov qword ptr [rdi + 0x28], rax
a_12bf86:
    cmp qword ptr [rbx + 0x30], 0
a_12bf8b:
    .byte 0x75
    .byte (a_12bf98 - . - 1) & 0xff
a_12bf8d:
    lea rax, [rip + d_12a4bf]
a_12bf94:
    mov qword ptr [rbx + 0x30], rax
a_12bf98:
    cmp qword ptr [rbx + 0x38], 0
a_12bf9d:
    .byte 0x75
    .byte (a_12bfaa - . - 1) & 0xff
a_12bf9f:
    lea rax, [rip + d_12a4cc]
a_12bfa6:
    mov qword ptr [rbx + 0x38], rax
a_12bfaa:
    mov rdi, qword ptr [rbx + 0x40]
a_12bfae:
    mov qword ptr [rbx], 0
a_12bfb5:
    mov qword ptr [rbx + 8], 0
a_12bfbd:
    mov dword ptr [rbx + 0x10], 0
a_12bfc4:
    mov edx, 0x98
a_12bfc9:
    mov dword ptr [rbx + 0x1c], 0
a_12bfd0:
    mov esi, 1
a_12bfd5:
    call qword ptr [rbx + 0x28]
a_12bfd8:
    test rax, rax
a_12bfdb:
    mov qword ptr [rbx + 0x68], rax
a_12bfdf:
    mov rdi, rax
a_12bfe2:
    .byte 0x75
    .byte (a_12bfef - . - 1) & 0xff
a_12bfe4:
    mov dword ptr [rbx + 0x1c], 0x10
a_12bfeb:
    xor eax, eax
a_12bfed:
    .byte 0xeb
    .byte (a_12c02c - . - 1) & 0xff
a_12bfef:
    mov edx, 0x98
a_12bff4:
    xor esi, esi
a_12bff6:
    call qword ptr [rip + d_18a650]
a_12bffc:
    mov rax, qword ptr [rbx + 0x68]
a_12c000:
    mov dword ptr [rax + 0x18], 1
a_12c007:
    mov dword ptr [rax + 0x38], 4
a_12c00e:
    mov dword ptr [rax + 0x58], 4
a_12c015:
    mov dword ptr [rax + 0x60], ebp
a_12c018:
    mov qword ptr [rax + 0x64], 0
a_12c020:
    mov eax, 1
a_12c025:
    mov dword ptr [rbx + 0x14], 1
a_12c02c:
    pop rdx
a_12c02d:
    pop rbx
a_12c02e:
    pop rbp
a_12c02f:
    ret
a_12c030:
    ret
