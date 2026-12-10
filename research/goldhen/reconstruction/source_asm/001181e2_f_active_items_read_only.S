/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1181e2, "ax"
    .globl f_active_items_read_only
f_active_items_read_only:
    .globl a_1181e2
a_1181e2:
    endbr64
a_1181e6:
    test rdi, rdi
a_1181e9:
    .byte 0x0f, 0x84
    .long a_1183b3 - . - 4
a_1181ef:
    push r15
a_1181f1:
    push r14
a_1181f3:
    push r13
a_1181f5:
    push r12
a_1181f7:
    push rbp
a_1181f8:
    push rbx
a_1181f9:
    sub rsp, 0x18
a_1181fd:
    lea rsi, [rip + d_1852c9]
a_118204:
    call a_1380ed
a_118209:
    xor ebp, ebp
a_11820b:
    lea r13, [rip + d_185470]
a_118212:
    test rax, rax
a_118215:
    mov rbx, rax
a_118218:
    .byte 0x0f, 0x84
    .long a_1183a4 - . - 4
a_11821e:
    mov rsi, r13
a_118221:
    mov rdi, rbx
a_118224:
    call a_1383dc
a_118229:
    cmp ebp, eax
a_11822b:
    .byte 0x0f, 0x8d
    .long a_1183a4 - . - 4
a_118231:
    mov rdi, qword ptr [rip + d_18a9a0]
a_118238:
    lea rdx, [rip + d_1852d5]
a_11823f:
    lea rsi, [rip + d_1852ea]
a_118246:
    call a_11e562
a_11824b:
    mov rdi, qword ptr [rip + d_18a9a0]
a_118252:
    mov r8d, ebp
a_118255:
    lea rcx, [rip + d_185309]
a_11825c:
    mov rdx, rbx
a_11825f:
    mov rsi, rax
a_118262:
    call a_138434
a_118267:
    lea rsi, [rip + d_185312]
a_11826e:
    mov rdi, rax
a_118271:
    call a_1380ed
a_118276:
    lea rsi, [rip + d_185321]
a_11827d:
    mov rdi, rax
a_118280:
    call a_13850a
a_118285:
    lea rsi, [rip + d_18532d]
a_11828c:
    mov rdi, rax
a_11828f:
    mov r14, rax
a_118292:
    call a_13850a
a_118297:
    test rax, rax
a_11829a:
    mov r12, rax
a_11829d:
    .byte 0x0f, 0x84
    .long a_11839d - . - 4
a_1182a3:
    mov rdi, r14
a_1182a6:
    lea rsi, [rip + d_18533c]
a_1182ad:
    call a_13850a
a_1182b2:
    lea rsi, [rip + d_18534d]
a_1182b9:
    mov rdi, rax
a_1182bc:
    call a_13850a
a_1182c1:
    lea rsi, [rip + d_187d69]
a_1182c8:
    mov rdi, rax
a_1182cb:
    mov r14, rax
a_1182ce:
    call a_138095
a_1182d3:
    lea rsi, [rip + d_18535b]
a_1182da:
    mov rdi, r14
a_1182dd:
    mov r15, rax
a_1182e0:
    call a_138251
a_1182e5:
    test al, al
a_1182e7:
    .byte 0x0f, 0x85
    .long a_1183a4 - . - 4
a_1182ed:
    mov rsi, qword ptr [rip + d_18a958]
a_1182f4:
    lea r14, [rip + d_18884a]
a_1182fb:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118302:
    mov rdx, r14
a_118305:
    call a_11e562
a_11830a:
    mov rdi, r15
a_11830d:
    mov qword ptr [rsp + 8], rax
a_118312:
    call qword ptr [rip + d_18a3f8]
a_118318:
    lea rsi, [rip + d_185364]
a_11831f:
    lea rdi, [rip + d_184fc0]
a_118326:
    mov rdx, rax
a_118329:
    xor eax, eax
a_11832b:
    call a_11e5a2
a_118330:
    mov rsi, qword ptr [rsp + 8]
a_118335:
    mov ecx, 1
a_11833a:
    mov rdi, qword ptr [rip + d_18a9c0]
a_118341:
    lea rdx, [rip + d_185371]
a_118348:
    mov r15, rax
a_11834b:
    call a_11e7be
a_118350:
    test rax, rax
a_118353:
    .byte 0x74
    .byte (a_11839d - . - 1) & 0xff
a_118355:
    mov rdi, r12
a_118358:
    mov rsi, r15
a_11835b:
    call rax
a_11835d:
    test rax, rax
a_118360:
    mov r12, rax
a_118363:
    .byte 0x74
    .byte (a_11839d - . - 1) & 0xff
a_118365:
    mov rsi, qword ptr [rip + d_18a958]
a_11836c:
    mov rdx, r14
a_11836f:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118376:
    call a_11e562
a_11837b:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118382:
    xor ecx, ecx
a_118384:
    mov rsi, rax
a_118387:
    lea rdx, [rip + d_185382]
a_11838e:
    call a_11e7be
a_118393:
    test rax, rax
a_118396:
    .byte 0x74
    .byte (a_11839d - . - 1) & 0xff
a_118398:
    mov rdi, r12
a_11839b:
    call rax
a_11839d:
    inc ebp
a_11839f:
    .byte 0xe9
    .long a_11821e - . - 4
a_1183a4:
    add rsp, 0x18
a_1183a8:
    pop rbx
a_1183a9:
    pop rbp
a_1183aa:
    pop r12
a_1183ac:
    pop r13
a_1183ae:
    pop r14
a_1183b0:
    pop r15
a_1183b2:
    ret
a_1183b3:
    ret
