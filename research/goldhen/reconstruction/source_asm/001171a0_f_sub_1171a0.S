/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1171a0, "ax"
    .globl f_sub_1171a0
f_sub_1171a0:
    .globl a_1171a0
a_1171a0:
    endbr64
a_1171a4:
    push r15
a_1171a6:
    push r14
a_1171a8:
    push r13
a_1171aa:
    push r12
a_1171ac:
    push rbp
a_1171ad:
    push rbx
a_1171ae:
    sub rsp, 0x18
a_1171b2:
    mov r13, qword ptr [rsp + 0x50]
a_1171b7:
    mov rbp, qword ptr [rsp + 0x58]
a_1171bc:
    mov r15, qword ptr [rsp + 0x60]
a_1171c1:
    mov r14, qword ptr [rsp + 0x68]
a_1171c6:
    test r13, r13
a_1171c9:
    sete al
a_1171cc:
    test rbp, rbp
a_1171cf:
    sete dl
a_1171d2:
    or eax, edx
a_1171d4:
    test r15, r15
a_1171d7:
    sete dl
a_1171da:
    or al, dl
a_1171dc:
    .byte 0x75
    .byte (a_1171e3 - . - 1) & 0xff
a_1171de:
    test r14, r14
a_1171e1:
    .byte 0x75
    .byte (a_1171eb - . - 1) & 0xff
a_1171e3:
    xor r12d, r12d
a_1171e6:
    .byte 0xe9
    .long a_1173aa - . - 4
a_1171eb:
    cmp dword ptr [rip + d_189d68], -1
a_1171f2:
    mov ebx, edi
a_1171f4:
    mov r12, qword ptr [rip + d_189d38]
a_1171fb:
    .byte 0x75
    .byte (a_117228 - . - 1) & 0xff
a_1171fd:
    call a_1148b4
a_117202:
    mov rdi, qword ptr [rip + d_189d48]
a_117209:
    test rdi, rdi
a_11720c:
    .byte 0x0f, 0x84
    .long a_1172c4 - . - 4
a_117212:
    call qword ptr [rip + d_18a690]
a_117218:
    mov qword ptr [rip + d_189d48], 0
a_117223:
    .byte 0xe9
    .long a_1172c4 - . - 4
a_117228:
    call a_114452
a_11722d:
    movsxd rdi, dword ptr [rip + d_189d68]
a_117234:
    xor r8d, r8d
a_117237:
    lea rdx, [rsp + 0xf]
a_11723c:
    mov ecx, 1
a_117241:
    mov rsi, r12
a_117244:
    call a_11b1bb
a_117249:
    test eax, eax
a_11724b:
    .byte 0x75
    .byte (a_1171fd - . - 1) & 0xff
a_11724d:
    mov rdi, qword ptr [rip + d_189d48]
a_117254:
    test rdi, rdi
a_117257:
    .byte 0x74
    .byte (a_1171fd - . - 1) & 0xff
a_117259:
    cmp qword ptr [rip + d_189d50], 0
a_117261:
    .byte 0x74
    .byte (a_1171fd - . - 1) & 0xff
a_117263:
    cmp qword ptr [rip + d_189d78], 0
a_11726b:
    .byte 0x74
    .byte (a_1171fd - . - 1) & 0xff
a_11726d:
    cmp qword ptr [rip + d_189d70], 0
a_117275:
    .byte 0x74
    .byte (a_1171fd - . - 1) & 0xff
a_117277:
    mov rsi, r13
a_11727a:
    call qword ptr [rip + d_18a638]
a_117280:
    test eax, eax
a_117282:
    .byte 0x0f, 0x85
    .long a_1171fd - . - 4
a_117288:
    mov rdi, qword ptr [rip + d_189d50]
a_11728f:
    mov rsi, rbp
a_117292:
    call qword ptr [rip + d_18a638]
a_117298:
    test eax, eax
a_11729a:
    .byte 0x0f, 0x85
    .long a_1171fd - . - 4
a_1172a0:
    mov rsi, qword ptr [rip + d_189d70]
a_1172a7:
    mov r12b, 1
a_1172aa:
    mov rdi, qword ptr [rip + d_189d78]
a_1172b1:
    call qword ptr [rip + d_18a638]
a_1172b7:
    test eax, eax
a_1172b9:
    .byte 0x0f, 0x85
    .long a_1171fd - . - 4
a_1172bf:
    .byte 0xe9
    .long a_1173aa - . - 4
a_1172c4:
    mov rdi, qword ptr [rip + d_189d50]
a_1172cb:
    test rdi, rdi
a_1172ce:
    .byte 0x74
    .byte (a_1172e1 - . - 1) & 0xff
a_1172d0:
    call qword ptr [rip + d_18a690]
a_1172d6:
    mov qword ptr [rip + d_189d50], 0
a_1172e1:
    mov rdi, qword ptr [rip + d_189d58]
a_1172e8:
    test rdi, rdi
a_1172eb:
    .byte 0x74
    .byte (a_1172fe - . - 1) & 0xff
a_1172ed:
    call qword ptr [rip + d_18a690]
a_1172f3:
    mov qword ptr [rip + d_189d58], 0
a_1172fe:
    mov rdi, qword ptr [rip + d_189d60]
a_117305:
    test rdi, rdi
a_117308:
    .byte 0x74
    .byte (a_11731b - . - 1) & 0xff
a_11730a:
    call qword ptr [rip + d_18a690]
a_117310:
    mov qword ptr [rip + d_189d60], 0
a_11731b:
    mov rdi, r13
a_11731e:
    call qword ptr [rip + d_18a5e8]
a_117324:
    mov rdi, rbp
a_117327:
    mov qword ptr [rip + d_189d48], rax
a_11732e:
    call qword ptr [rip + d_18a5e8]
a_117334:
    mov rdi, r15
a_117337:
    mov qword ptr [rip + d_189d50], rax
a_11733e:
    call qword ptr [rip + d_18a5e8]
a_117344:
    mov rdi, r14
a_117347:
    mov qword ptr [rip + d_189d58], rax
a_11734e:
    call qword ptr [rip + d_18a5e8]
a_117354:
    mov qword ptr [rip + d_189d60], rax
a_11735b:
    call a_115052
a_117360:
    test eax, eax
a_117362:
    .byte 0x0f, 0x84
    .long a_1171e3 - . - 4
a_117368:
    movzx edi, bl
a_11736b:
    call a_116ec2
a_117370:
    test al, al
a_117372:
    mov r12d, eax
a_117375:
    .byte 0x74
    .byte (a_11738d - . - 1) & 0xff
a_117377:
    mov rdi, qword ptr [rip + d_189d78]
a_11737e:
    call qword ptr [rip + d_18a5e8]
a_117384:
    mov qword ptr [rip + d_189d70], rax
a_11738b:
    .byte 0xeb
    .byte (a_1173aa - . - 1) & 0xff
a_11738d:
    movzx eax, byte ptr [rip + d_18a2a0]
a_117394:
    lea rdx, [rip + d_189d48]
a_11739b:
    imul rax, rax, 0xa0
a_1173a2:
    mov dword ptr [rdx + rax + 0x58], 0
a_1173aa:
    add rsp, 0x18
a_1173ae:
    mov eax, r12d
a_1173b1:
    pop rbx
a_1173b2:
    pop rbp
a_1173b3:
    pop r12
a_1173b5:
    pop r13
a_1173b7:
    pop r14
a_1173b9:
    pop r15
a_1173bb:
    ret
