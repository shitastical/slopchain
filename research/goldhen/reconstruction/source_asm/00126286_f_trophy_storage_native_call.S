/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126286, "ax"
    .globl f_trophy_storage_native_call
f_trophy_storage_native_call:
    .globl a_126286
a_126286:
    endbr64
a_12628a:
    push r13
a_12628c:
    mov edi, 0x40
a_126291:
    push r12
a_126293:
    push rbp
a_126294:
    call a_11c085
a_126299:
    lea r13, [rip + d_1889bc]
a_1262a0:
    lea r12, [rip + d_1889d4]
a_1262a7:
    mov rdi, rax
a_1262aa:
    mov rbp, rax
a_1262ad:
    call a_118ea8
a_1262b2:
    mov rsi, qword ptr [rip + d_18a9b8]
a_1262b9:
    mov rcx, r13
a_1262bc:
    push rax
a_1262bd:
    lea rax, [rip + d_12624a]
a_1262c4:
    mov rdx, r12
a_1262c7:
    push rax
a_1262c8:
    mov r9d, 3
a_1262ce:
    lea r8, [rip + d_1889ad]
a_1262d5:
    mov rdi, rbp
a_1262d8:
    mov qword ptr [rip + 0xbeab9], rbp
a_1262df:
    call a_118dec
a_1262e4:
    mov edi, 0x40
a_1262e9:
    call a_11c085
a_1262ee:
    mov rdi, rax
a_1262f1:
    mov rbp, rax
a_1262f4:
    call a_118ea8
a_1262f9:
    mov rsi, qword ptr [rip + d_18a9b8]
a_126300:
    mov rcx, r13
a_126303:
    mov rdx, r12
a_126306:
    mov r9d, 3
a_12630c:
    lea r8, [rip + d_1889eb]
a_126313:
    mov rdi, rbp
a_126316:
    lea rax, [rip + d_12620e]
a_12631d:
    mov qword ptr [rsp], rax
a_126321:
    mov qword ptr [rip + 0xbea68], rbp
a_126328:
    call a_118dec
a_12632d:
    mov edi, 0x40
a_126332:
    call a_11c085
a_126337:
    mov rdi, rax
a_12633a:
    mov rbp, rax
a_12633d:
    call a_118ea8
a_126342:
    mov rsi, qword ptr [rip + d_18a9b8]
a_126349:
    mov rcx, r13
a_12634c:
    mov rdx, r12
a_12634f:
    lea rax, [rip + d_1261c2]
a_126356:
    mov rdi, rbp
a_126359:
    mov r9d, 4
a_12635f:
    lea r8, [rip + d_188a03]
a_126366:
    mov qword ptr [rsp], rax
a_12636a:
    mov qword ptr [rip + 0xbea17], rbp
a_126371:
    call a_118dec
a_126376:
    pop rdx
a_126377:
    pop rcx
a_126378:
    pop rbp
a_126379:
    pop r12
a_12637b:
    pop r13
a_12637d:
    ret
