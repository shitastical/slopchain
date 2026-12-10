/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_109135, "ax"
    .globl f_sub_109135
f_sub_109135:
    .globl a_109135
a_109135:
    endbr64
a_109139:
    push r12
a_10913b:
    push rbx
a_10913c:
    sub rsp, 0x1d8
a_109143:
    movabs rax, 0x4e95ce004e8508
a_10914d:
    mov qword ptr [rsp + 0xe8], rax
a_109155:
    movabs rax, 0x64e8f00069d550
a_10915f:
    mov qword ptr [rsp + 0xf0], rax
a_109167:
    movabs rax, 0x1b77180064e920
a_109171:
    mov qword ptr [rsp + 0xf8], rax
a_109179:
    mov eax, 0x90c3c031
a_10917e:
    mov qword ptr [rsp + 0x110], rax
a_109186:
    movabs rax, 0x1b76b3001b76a3
a_109190:
    mov qword ptr [rsp + 0x118], rax
a_109198:
    movabs rax, 0x2fbeac001b76d3
a_1091a2:
    mov qword ptr [rsp + 0x120], rax
a_1091aa:
    movabs rax, 0x3b2b20003b2b00
a_1091b4:
    mov qword ptr [rsp + 0x128], rax
a_1091bc:
    movabs rax, 0x2bd5e7001fc361
a_1091c6:
    mov qword ptr [rsp + 0x130], rax
a_1091ce:
    movabs rax, 0x2bd4f2002bd5f3
a_1091d8:
    mov qword ptr [rsp + 0x138], rax
a_1091e0:
    movabs rax, 0x2bda93002bd4fe
a_1091ea:
    mov qword ptr [rsp + 0x140], rax
a_1091f2:
    movabs rax, 0x641e9e00641d4c
a_1091fc:
    mov qword ptr [rsp + 0x10], rax
a_109201:
    movabs rax, 0x64331900642636
a_10920b:
    mov qword ptr [rsp + 0x18], rax
a_109210:
    movabs rax, 0x6409880063fd4d
a_10921a:
    mov qword ptr [rsp + 0x20], rax
a_10921f:
    movabs rax, 0x62bfad006245a5
a_109229:
    mov qword ptr [rsp + 0x28], rax
a_10922e:
    movabs rax, 0x64d06e0064c2a0
a_109238:
    mov qword ptr [rsp + 0x30], rax
a_10923d:
    movabs rax, 0x6a2b4a006a2919
a_109247:
    mov qword ptr [rsp + 0x38], rax
a_10924c:
    movabs rax, 0x76b37000477a14
a_109256:
    mov qword ptr [rsp + 0x158], rax
a_10925e:
    movabs rax, 0x30f66003b2a90
a_109268:
    mov qword ptr [rsp + 0x160], rax
a_109270:
    movabs rax, 0x47497e00474975
a_10927a:
    mov qword ptr [rsp + 0x168], rax
a_109282:
    movabs rax, 0x6380a500474987
a_10928c:
    mov r12, rdi
a_10928f:
    mov qword ptr [rsp + 0x170], rax
a_109297:
    lea rdi, [rsp + 0x58]
a_10929c:
    movabs rax, 0x627d70006380bb
a_1092a6:
    mov edx, 5
a_1092ab:
    lea rsi, [rip + d_19a9e2]
a_1092b2:
    mov qword ptr [rsp + 0x178], rax
a_1092ba:
    lea rbx, [rsp + 8]
a_1092bf:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_1092cb:
    mov dword ptr [rsp + 0x108], 0x3bd620
a_1092d6:
    mov dword ptr [rsp + 0x148], 0x2bda9f
a_1092e1:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_1092ed:
    mov qword ptr [rsp + 0x150], 0x48cdc0
a_1092f9:
    mov dword ptr [rsp + 0x180], 0x627c50
a_109304:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10930c:
    mov qword ptr [rsp + 0x48], 0x18b110
a_109315:
    mov qword ptr [rsp + 0x50], 0xec6f92
a_10931e:
    mov byte ptr [rsp + 0x68], 5
a_109323:
    call a_105fe7
a_109328:
    movabs rax, 0xed1f0000ed1d5
a_109332:
    lea rdi, [rsp + 0xa0]
a_10933a:
    mov qword ptr [rsp + 0x70], rax
a_10933f:
    movabs rax, 0x870e440016e004
a_109349:
    mov qword ptr [rsp + 0x78], rax
a_10934e:
    movabs rax, 0xa228b4008c1142
a_109358:
    mov qword ptr [rsp + 0x80], rax
a_109360:
    movabs rax, 0x24c72c0016e032
a_10936a:
    mov qword ptr [rsp + 0x88], rax
a_109372:
    movabs rax, 0xa228e200870e72
a_10937c:
    mov qword ptr [rsp + 0x90], rax
a_109384:
    lea rsi, [rip + d_19a9e8]
a_10938b:
    movabs rax, 0x3dc64f00321990
a_109395:
    mov edx, 8
a_10939a:
    mov qword ptr [rsp + 0x98], rax
a_1093a2:
    mov byte ptr [rsp + 0xb0], 8
a_1093aa:
    call a_105fe7
a_1093af:
    movabs rax, 0x612b6d00a0be01
a_1093b9:
    mov dword ptr [rsp + 0xb4], 0xfce619
a_1093c4:
    mov qword ptr [rsp + 0xb8], rax
a_1093cc:
    movabs rax, 0xd22160074ab39
a_1093d6:
    mov qword ptr [rsp + 0xc0], rax
a_1093de:
    movabs rax, 0x3c8ae000dad2f0
a_1093e8:
    mov qword ptr [rsp + 0xc8], rax
a_1093f0:
    movabs rax, 0x8212c0003cbd90
a_1093fa:
    mov qword ptr [rsp + 0xd0], rax
a_109402:
    movabs rax, 0x3c8b47001373f0
a_10940c:
    mov qword ptr [rsp + 0xe0], rax
a_109414:
    movabs rax, 0x8e4300008e430
a_10941e:
    mov qword ptr [rsp + 0x190], rax
a_109426:
    movabs rax, 0x134a00008e830
a_109430:
    mov qword ptr [rsp + 0x198], rax
a_109438:
    movabs rax, 0x1401000013580
a_109442:
    mov qword ptr [rsp + 0x1a0], rax
a_10944a:
    movabs rax, 0xd380000134c0
a_109454:
    mov qword ptr [rsp + 0x1a8], rax
a_10945c:
    movabs rax, 0x138e000014030
a_109466:
    mov qword ptr [rsp + 0x1b0], rax
a_10946e:
    movabs rax, 0x1445000010230
a_109478:
    mov qword ptr [rsp + 0x1b8], rax
a_109480:
    movabs rax, 0x22a8000013980
a_10948a:
    mov qword ptr [rsp + 0x1c0], rax
a_109492:
    mov rdi, r12
a_109495:
    mov qword ptr [rsp + 0xd8], 0x6edf30
a_1094a1:
    mov rsi, rbx
a_1094a4:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_1094af:
    mov ecx, 0x72
a_1094b4:
    mov rax, r12
a_1094b7:
    .byte 0xf3, 0xa5
a_1094b9:
    add rsp, 0x1d8
a_1094c0:
    pop rbx
a_1094c1:
    pop r12
a_1094c3:
    ret
