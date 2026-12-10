/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103078, "ax"
    .globl f_remoteplay_sce_remote_play_patches
f_remoteplay_sce_remote_play_patches:
    .globl a_103078
a_103078:
    endbr64
a_10307c:
    push r13
a_10307e:
    push r12
a_103080:
    push rbp
a_103081:
    push rbx
a_103082:
    sub rsp, 0x1f8
a_103089:
    xor eax, eax
a_10308b:
    call a_113620
a_103090:
    lea rdi, [rsp + 0x28]
a_103095:
    movzx esi, ax
a_103098:
    call a_105ffe
a_10309d:
    lea rdi, [rip + d_19ade0]
a_1030a4:
    mov qword ptr [rsp + 0x10], 0
a_1030ad:
    call a_103965
a_1030b2:
    test rax, rax
a_1030b5:
    .byte 0x75
    .byte (a_1030c2 - . - 1) & 0xff
a_1030b7:
    mov r12d, 1
a_1030bd:
    .byte 0xe9
    .long a_10318f - . - 4
a_1030c2:
    lea rdx, [rsp + 0x18]
a_1030c7:
    lea rsi, [rsp + 0x10]
a_1030cc:
    mov rdi, rax
a_1030cf:
    mov rbp, rax
a_1030d2:
    call a_1039ef
a_1030d7:
    xor r12d, r12d
a_1030da:
    lea r13, [rip + d_19ad9f]
a_1030e1:
    test eax, eax
a_1030e3:
    .byte 0x75
    .byte (a_1030b7 - . - 1) & 0xff
a_1030e5:
    cmp qword ptr [rsp + 0x18], r12
a_1030ea:
    mov rdi, qword ptr [rsp + 0x10]
a_1030ef:
    .byte 0x76
    .byte (a_1030b7 - . - 1) & 0xff
a_1030f1:
    imul rbx, r12, 0x3a
a_1030f5:
    mov edx, 0xa
a_1030fa:
    mov rsi, r13
a_1030fd:
    add rdi, rbx
a_103100:
    call qword ptr [rip + 0x9985a]
a_103106:
    test eax, eax
a_103108:
    .byte 0x75
    .byte (a_103121 - . - 1) & 0xff
a_10310a:
    add rbx, qword ptr [rsp + 0x10]
a_10310f:
    cmp word ptr [rbx + 0x38], 5
a_103114:
    .byte 0x75
    .byte (a_103121 - . - 1) & 0xff
a_103116:
    mov rbx, qword ptr [rbx + 0x20]
a_10311a:
    test rbx, rbx
a_10311d:
    .byte 0x75
    .byte (a_103126 - . - 1) & 0xff
a_10311f:
    .byte 0xeb
    .byte (a_1030b7 - . - 1) & 0xff
a_103121:
    inc r12
a_103124:
    .byte 0xeb
    .byte (a_1030e5 - . - 1) & 0xff
a_103126:
    mov esi, dword ptr [rsp + 0x90]
a_10312d:
    lea r8, [rsp + 0x20]
a_103132:
    lea rcx, [rip + d_19adee]
a_103139:
    mov edx, 1
a_10313e:
    mov rdi, rbp
a_103141:
    mov qword ptr [rsp + 8], r8
a_103146:
    add rsi, rbx
a_103149:
    call a_103d36
a_10314e:
    test eax, eax
a_103150:
    mov r12d, eax
a_103153:
    .byte 0x75
    .byte (a_10318f - . - 1) & 0xff
a_103155:
    mov eax, dword ptr [rsp + 0x94]
a_10315c:
    lea rcx, [rip + d_19adf0]
a_103163:
    mov r8, qword ptr [rsp + 8]
a_103168:
    mov edx, 2
a_10316d:
    mov rdi, rbp
a_103170:
    lea rsi, [rbx + rax]
a_103174:
    call a_103d36
a_103179:
    test eax, eax
a_10317b:
    mov r12d, eax
a_10317e:
    .byte 0x75
    .byte (a_10318f - . - 1) & 0xff
a_103180:
    lea rdi, [rip + d_19adf3]
a_103187:
    xor eax, eax
a_103189:
    call qword ptr [rip + 0x99801]
a_10318f:
    mov rdi, qword ptr [rsp + 0x10]
a_103194:
    test rdi, rdi
a_103197:
    .byte 0x74
    .byte (a_10319e - . - 1) & 0xff
a_103199:
    call a_113eb1
a_10319e:
    add rsp, 0x1f8
a_1031a5:
    mov eax, r12d
a_1031a8:
    pop rbx
a_1031a9:
    pop rbp
a_1031aa:
    pop r12
a_1031ac:
    pop r13
a_1031ae:
    ret
