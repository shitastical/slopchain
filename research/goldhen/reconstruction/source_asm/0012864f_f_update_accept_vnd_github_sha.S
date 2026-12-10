/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12864f, "ax"
    .globl f_update_accept_vnd_github_sha
f_update_accept_vnd_github_sha:
    .globl a_12864f
a_12864f:
    endbr64
a_128653:
    push r14
a_128655:
    push r13
a_128657:
    push r12
a_128659:
    push rbp
a_12865a:
    sub rsp, 0x488
a_128661:
    mov r14, rsi
a_128664:
    lea rsi, [rip + d_188dfc]
a_12866b:
    or r12d, 0xffffffff
a_12866f:
    call a_128378
a_128674:
    test rax, rax
a_128677:
    .byte 0x0f, 0x84
    .long a_128765 - . - 4
a_12867d:
    mov rbp, rax
a_128680:
    lea rsi, [rip + d_185797]
a_128687:
    mov rdi, r14
a_12868a:
    call qword ptr [rip + d_18a580]
a_128690:
    test rax, rax
a_128693:
    mov r13, rax
a_128696:
    .byte 0x74
    .byte (a_1286e7 - . - 1) & 0xff
a_128698:
    mov r12, rsp
a_12869b:
    mov rdi, rax
a_12869e:
    mov rdx, r12
a_1286a1:
    xor eax, eax
a_1286a3:
    lea rsi, [rip + d_188e27]
a_1286aa:
    call qword ptr [rip + d_18a550]
a_1286b0:
    dec eax
a_1286b2:
    .byte 0x75
    .byte (a_1286de - . - 1) & 0xff
a_1286b4:
    mov rdi, r12
a_1286b7:
    mov rsi, rbp
a_1286ba:
    call qword ptr [rip + d_18a638]
a_1286c0:
    test eax, eax
a_1286c2:
    mov r12d, eax
a_1286c5:
    .byte 0x75
    .byte (a_1286de - . - 1) & 0xff
a_1286c7:
    mov rdi, r13
a_1286ca:
    call qword ptr [rip + d_18a568]
a_1286d0:
    mov rdi, rbp
a_1286d3:
    call qword ptr [rip + d_18a3c8]
a_1286d9:
    .byte 0xe9
    .long a_128765 - . - 4
a_1286de:
    mov rdi, r13
a_1286e1:
    call qword ptr [rip + d_18a568]
a_1286e7:
    lea r12, [rsp + 0x80]
a_1286ef:
    mov edx, 0x400
a_1286f4:
    mov rsi, r14
a_1286f7:
    mov rdi, r12
a_1286fa:
    call qword ptr [rip + d_18a618]
a_128700:
    mov esi, 0x2f
a_128705:
    mov rdi, r12
a_128708:
    call qword ptr [rip + d_18a5e0]
a_12870e:
    test rax, rax
a_128711:
    .byte 0x74
    .byte (a_128720 - . - 1) & 0xff
a_128713:
    mov byte ptr [rax], 0
a_128716:
    mov rdi, r12
a_128719:
    xor eax, eax
a_12871b:
    call a_127a03
a_128720:
    lea rsi, [rip + d_186312]
a_128727:
    mov rdi, r14
a_12872a:
    call qword ptr [rip + d_18a580]
a_128730:
    test rax, rax
a_128733:
    mov r12, rax
a_128736:
    .byte 0x74
    .byte (a_128756 - . - 1) & 0xff
a_128738:
    mov rdi, rax
a_12873b:
    mov rdx, rbp
a_12873e:
    lea rsi, [rip + d_1852c0]
a_128745:
    xor eax, eax
a_128747:
    call qword ptr [rip + d_18a678]
a_12874d:
    mov rdi, r12
a_128750:
    call qword ptr [rip + d_18a568]
a_128756:
    mov rdi, rbp
a_128759:
    mov r12d, 1
a_12875f:
    call qword ptr [rip + d_18a3c8]
a_128765:
    add rsp, 0x488
a_12876c:
    mov eax, r12d
a_12876f:
    pop rbp
a_128770:
    pop r12
a_128772:
    pop r13
a_128774:
    pop r14
a_128776:
    ret
