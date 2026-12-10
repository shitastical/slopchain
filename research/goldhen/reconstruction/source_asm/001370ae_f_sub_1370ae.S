/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1370ae, "ax"
    .globl f_sub_1370ae
f_sub_1370ae:
a_1370ae:
    endbr64
a_1370b2:
    push r13
a_1370b4:
    push r12
a_1370b6:
    push rbp
a_1370b7:
    push rbx
a_1370b8:
    lea r11, [rsp - 0x10000]
a_1370c0:
    sub rsp, 0x1000
a_1370c7:
    or dword ptr [rsp], 0
a_1370cb:
    cmp rsp, r11
a_1370ce:
    .byte 0x75
    .byte (a_1370c0 - . - 1) & 0xff
a_1370d0:
    sub rsp, 0x88
a_1370d7:
    or r12d, 0xffffffff
a_1370db:
    test rdi, rdi
a_1370de:
    .byte 0x0f, 0x84
    .long a_13722d - . - 4
a_1370e4:
    lea r12, [rsp + 8]
a_1370e9:
    mov rbp, rsi
a_1370ec:
    lea r13, [rsp + 0x80]
a_1370f4:
    xor esi, esi
a_1370f6:
    mov edx, 0x10000
a_1370fb:
    mov rbx, rdi
a_1370fe:
    mov rdi, r13
a_137101:
    call qword ptr [rip + d_18a650]
a_137107:
    xor esi, esi
a_137109:
    mov rdi, r12
a_13710c:
    mov edx, 0x78
a_137111:
    call qword ptr [rip + d_18a650]
a_137117:
    mov rsi, r12
a_13711a:
    mov rdi, rbp
a_13711d:
    call a_11c054
a_137122:
    test eax, eax
a_137124:
    mov r12d, eax
a_137127:
    .byte 0x0f, 0x85
    .long a_13721f - . - 4
a_13712d:
    mov edx, dword ptr [rsp + 0x10]
a_137131:
    mov ecx, edx
a_137133:
    mov eax, edx
a_137135:
    and cx, 0xf000
a_13713a:
    and ax, 0xfff
a_13713e:
    cmp cx, 0x4000
a_137143:
    .byte 0x75
    .byte (a_13714a - . - 1) & 0xff
a_137145:
    or ah, 0x40
a_137148:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_13714a:
    cmp cx, 0x8000
a_13714f:
    .byte 0x74
    .byte (a_13715a - . - 1) & 0xff
a_137151:
    cmp cx, 0xa000
a_137156:
    .byte 0x74
    .byte (a_137169 - . - 1) & 0xff
a_137158:
    .byte 0xeb
    .byte (a_137160 - . - 1) & 0xff
a_13715a:
    or ax, 0x8000
a_13715e:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_137160:
    cmp cx, 0x6000
a_137165:
    .byte 0x74
    .byte (a_137178 - . - 1) & 0xff
a_137167:
    .byte 0xeb
    .byte (a_13716f - . - 1) & 0xff
a_137169:
    or ax, 0xa000
a_13716d:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_13716f:
    cmp cx, 0x2000
a_137174:
    .byte 0x74
    .byte (a_137186 - . - 1) & 0xff
a_137176:
    .byte 0xeb
    .byte (a_13717d - . - 1) & 0xff
a_137178:
    or ah, 0x60
a_13717b:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_13717d:
    cmp cx, 0x1000
a_137182:
    .byte 0x74
    .byte (a_137198 - . - 1) & 0xff
a_137184:
    .byte 0xeb
    .byte (a_13718b - . - 1) & 0xff
a_137186:
    or ah, 0x20
a_137189:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_13718b:
    cmp cx, 0xc000
a_137190:
    .byte 0x75
    .byte (a_13719b - . - 1) & 0xff
a_137192:
    or ax, 0xc000
a_137196:
    .byte 0xeb
    .byte (a_13719b - . - 1) & 0xff
a_137198:
    or ah, 0x10
a_13719b:
    shr dx, 7
a_13719f:
    shl eax, 0x10
a_1371a2:
    xor edx, 1
a_1371a5:
    mov rdi, rbp
a_1371a8:
    and edx, 1
a_1371ab:
    lea rsi, [rip + d_188e87]
a_1371b2:
    or edx, eax
a_1371b4:
    mov eax, edx
a_1371b6:
    or eax, 0x10
a_1371b9:
    cmp cx, 0x4000
a_1371be:
    cmove edx, eax
a_1371c1:
    mov rax, qword ptr [rsp + 0x30]
a_1371c6:
    mov dword ptr [rbx + 0x4e068], edx
a_1371cc:
    mov qword ptr [rbx + 0x4e070], rax
a_1371d3:
    call qword ptr [rip + d_18a580]
a_1371d9:
    test rax, rax
a_1371dc:
    mov rbp, rax
a_1371df:
    .byte 0x74
    .byte (a_137227 - . - 1) & 0xff
a_1371e1:
    mov edx, 0x10000
a_1371e6:
    mov rcx, rbp
a_1371e9:
    mov esi, 1
a_1371ee:
    mov rdi, r13
a_1371f1:
    call qword ptr [rip + d_18a570]
a_1371f7:
    test rax, rax
a_1371fa:
    mov rdx, rax
a_1371fd:
    .byte 0x74
    .byte (a_137214 - . - 1) & 0xff
a_1371ff:
    mov rsi, r13
a_137202:
    mov rdi, rbx
a_137205:
    call a_13700c
a_13720a:
    test eax, eax
a_13720c:
    .byte 0x79
    .byte (a_1371e1 - . - 1) & 0xff
a_13720e:
    mov r12d, 0xfffffff8
a_137214:
    mov rdi, rbp
a_137217:
    call qword ptr [rip + d_18a568]
a_13721d:
    .byte 0xeb
    .byte (a_13722d - . - 1) & 0xff
a_13721f:
    mov r12d, 0xfffffffd
a_137225:
    .byte 0xeb
    .byte (a_13722d - . - 1) & 0xff
a_137227:
    mov r12d, 0xfffffff0
a_13722d:
    add rsp, 0x10088
a_137234:
    mov eax, r12d
a_137237:
    pop rbx
a_137238:
    pop rbp
a_137239:
    pop r12
a_13723b:
    pop r13
a_13723d:
    ret
