/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13409e, "ax"
    .globl f_sub_13409e
f_sub_13409e:
a_13409e:
    endbr64
a_1340a2:
    push r15
a_1340a4:
    push r14
a_1340a6:
    push r13
a_1340a8:
    push r12
a_1340aa:
    push rbp
a_1340ab:
    push rbx
a_1340ac:
    sub rsp, 0x118
a_1340b3:
    mov rbp, rdi
a_1340b6:
    mov r12d, dword ptr [rsp + 0x150]
a_1340be:
    lea r13, [rsp + 0x28]
a_1340c3:
    mov rdi, r13
a_1340c6:
    mov rbx, qword ptr [rsp + 0x158]
a_1340ce:
    mov qword ptr [rsp + 8], rdx
a_1340d3:
    mov qword ptr [rsp + 0x10], rcx
a_1340d8:
    mov r14, rsi
a_1340db:
    mov dword ptr [rsp + 0x1c], r9d
a_1340e0:
    mov r15, r8
a_1340e3:
    call a_1309e2
a_1340e8:
    test r12d, r12d
a_1340eb:
    .byte 0x79
    .byte (a_1340f3 - . - 1) & 0xff
a_1340ed:
    mov r12d, 6
a_1340f3:
    test rbp, rbp
a_1340f6:
    .byte 0x74
    .byte (a_134125 - . - 1) & 0xff
a_1340f8:
    test r14, r14
a_1340fb:
    .byte 0x74
    .byte (a_134125 - . - 1) & 0xff
a_1340fd:
    cmp qword ptr [rsp + 0x10], 0
a_134103:
    .byte 0x74
    .byte (a_13410d - . - 1) & 0xff
a_134105:
    cmp qword ptr [rsp + 8], 0
a_13410b:
    .byte 0x74
    .byte (a_134125 - . - 1) & 0xff
a_13410d:
    cmp word ptr [rsp + 0x1c], 0
a_134113:
    .byte 0x74
    .byte (a_13411a - . - 1) & 0xff
a_134115:
    test r15, r15
a_134118:
    .byte 0x74
    .byte (a_134125 - . - 1) & 0xff
a_13411a:
    mov eax, r12d
a_13411d:
    and eax, 0xf
a_134120:
    cmp eax, 0xa
a_134123:
    .byte 0x76
    .byte (a_134138 - . - 1) & 0xff
a_134125:
    test rbx, rbx
a_134128:
    .byte 0x74
    .byte (a_134130 - . - 1) & 0xff
a_13412a:
    mov dword ptr [rbx], 0x18
a_134130:
    xor r8d, r8d
a_134133:
    .byte 0xe9
    .long a_134287 - . - 4
a_134138:
    cmp byte ptr [r14], 0x2f
a_13413c:
    .byte 0x74
    .byte (a_134158 - . - 1) & 0xff
a_13413e:
    lea rsi, [rsp + 0x98]
a_134146:
    mov rdi, rbp
a_134149:
    call a_11c054
a_13414e:
    test eax, eax
a_134150:
    mov dword ptr [rsp + 0x18], eax
a_134154:
    .byte 0x75
    .byte (a_134165 - . - 1) & 0xff
a_134156:
    .byte 0xeb
    .byte (a_134186 - . - 1) & 0xff
a_134158:
    test rbx, rbx
a_13415b:
    .byte 0x74
    .byte (a_134130 - . - 1) & 0xff
a_13415d:
    mov dword ptr [rbx], 0x19
a_134163:
    .byte 0xeb
    .byte (a_134130 - . - 1) & 0xff
a_134165:
    xor edx, edx
a_134167:
    mov ecx, r12d
a_13416a:
    mov rsi, rbp
a_13416d:
    mov rdi, r13
a_134170:
    call a_133f7a
a_134175:
    mov dword ptr [rsp + 0x18], 1
a_13417d:
    test eax, eax
a_13417f:
    mov r8d, eax
a_134182:
    .byte 0x75
    .byte (a_1341ee - . - 1) & 0xff
a_134184:
    .byte 0xeb
    .byte (a_1341a3 - . - 1) & 0xff
a_134186:
    mov edx, r12d
a_134189:
    xor r8d, r8d
a_13418c:
    or dh, 8
a_13418f:
    xor ecx, ecx
a_134191:
    mov rsi, rbp
a_134194:
    mov rdi, r13
a_134197:
    call a_130b22
a_13419c:
    test eax, eax
a_13419e:
    mov r8d, eax
a_1341a1:
    .byte 0x75
    .byte (a_1341b3 - . - 1) & 0xff
a_1341a3:
    test rbx, rbx
a_1341a6:
    .byte 0x74
    .byte (a_134130 - . - 1) & 0xff
a_1341a8:
    mov eax, dword ptr [rsp + 0x44]
a_1341ac:
    mov dword ptr [rbx], eax
a_1341ae:
    .byte 0xe9
    .long a_134287 - . - 4
a_1341b3:
    mov edx, r12d
a_1341b6:
    mov rsi, rbp
a_1341b9:
    mov rdi, r13
a_1341bc:
    call a_131b76
a_1341c1:
    test eax, eax
a_1341c3:
    mov r8d, eax
a_1341c6:
    .byte 0x75
    .byte (a_1341ee - . - 1) & 0xff
a_1341c8:
    test rbx, rbx
a_1341cb:
    .byte 0x74
    .byte (a_1341d3 - . - 1) & 0xff
a_1341cd:
    mov eax, dword ptr [rsp + 0x44]
a_1341d1:
    mov dword ptr [rbx], eax
a_1341d3:
    lea rdi, [rsp + 0x28]
a_1341d8:
    xor esi, esi
a_1341da:
    mov dword ptr [rsp + 0x18], r8d
a_1341df:
    call a_12b92b
a_1341e4:
    mov r8d, dword ptr [rsp + 0x18]
a_1341e9:
    .byte 0xe9
    .long a_134287 - . - 4
a_1341ee:
    push rax
a_1341ef:
    push 0
a_1341f1:
    push 0
a_1341f3:
    push r12
a_1341f5:
    movzx r9d, word ptr [rsp + 0x3c]
a_1341fb:
    mov r8, r15
a_1341fe:
    mov rcx, qword ptr [rsp + 0x30]
a_134203:
    mov rsi, r14
a_134206:
    mov rdx, qword ptr [rsp + 0x28]
a_13420b:
    mov rdi, r13
a_13420e:
    call a_13263a
a_134213:
    mov r15d, dword ptr [rsp + 0x64]
a_134218:
    mov rdi, r13
a_13421b:
    add rsp, 0x20
a_13421f:
    mov r14d, eax
a_134222:
    call a_133c98
a_134227:
    test eax, eax
a_134229:
    mov r12d, eax
a_13422c:
    .byte 0x75
    .byte (a_13423a - . - 1) & 0xff
a_13422e:
    test r15d, r15d
a_134231:
    .byte 0x75
    .byte (a_13423d - . - 1) & 0xff
a_134233:
    mov r15d, dword ptr [rsp + 0x44]
a_134238:
    .byte 0xeb
    .byte (a_13423d - . - 1) & 0xff
a_13423a:
    mov r12d, r14d
a_13423d:
    lea rdi, [rsp + 0x28]
a_134242:
    mov esi, r12d
a_134245:
    call a_12bbc5
a_13424a:
    test eax, eax
a_13424c:
    mov r8d, eax
a_13424f:
    .byte 0x75
    .byte (a_13425d - . - 1) & 0xff
a_134251:
    test r15d, r15d
a_134254:
    .byte 0x75
    .byte (a_134260 - . - 1) & 0xff
a_134256:
    mov r15d, dword ptr [rsp + 0x44]
a_13425b:
    .byte 0xeb
    .byte (a_134260 - . - 1) & 0xff
a_13425d:
    mov r8d, r12d
a_134260:
    test r8d, r8d
a_134263:
    .byte 0x75
    .byte (a_13427f - . - 1) & 0xff
a_134265:
    test byte ptr [rsp + 0x18], 1
a_13426a:
    .byte 0x74
    .byte (a_13427f - . - 1) & 0xff
a_13426c:
    mov dword ptr [rsp + 0x18], r8d
a_134271:
    mov rdi, rbp
a_134274:
    call qword ptr [rip + d_18a520]
a_13427a:
    mov r8d, dword ptr [rsp + 0x18]
a_13427f:
    test rbx, rbx
a_134282:
    .byte 0x74
    .byte (a_134287 - . - 1) & 0xff
a_134284:
    mov dword ptr [rbx], r15d
a_134287:
    add rsp, 0x118
a_13428e:
    mov eax, r8d
a_134291:
    pop rbx
a_134292:
    pop rbp
a_134293:
    pop r12
a_134295:
    pop r13
a_134297:
    pop r14
a_134299:
    pop r15
a_13429b:
    ret
