/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_111fbb, "ax"
    .globl f_sub_111fbb
f_sub_111fbb:
    .globl a_111fbb
a_111fbb:
    endbr64
a_111fbf:
    push r12
a_111fc1:
    push rbx
a_111fc2:
    sub rsp, 0x1d8
a_111fc9:
    movabs rax, 0x4e802f004e6d48
a_111fd3:
    mov qword ptr [rsp + 0xe8], rax
a_111fdb:
    movabs rax, 0x64e3f000686580
a_111fe5:
    mov qword ptr [rsp + 0xf0], rax
a_111fed:
    movabs rax, 0x23b34f0064e420
a_111ff7:
    mov qword ptr [rsp + 0xf8], rax
a_111fff:
    mov eax, 0x90c3c031
a_112004:
    mov qword ptr [rsp + 0x110], rax
a_11200c:
    movabs rax, 0x23b0e30023b0d3
a_112016:
    mov qword ptr [rsp + 0x118], rax
a_11201e:
    movabs rax, 0x80b8b0023b103
a_112028:
    mov qword ptr [rsp + 0x120], rax
a_112030:
    movabs rax, 0x8bcb00008bc90
a_11203a:
    mov qword ptr [rsp + 0x128], rax
a_112042:
    movabs rax, 0x27137700168001
a_11204c:
    mov qword ptr [rsp + 0x130], rax
a_112054:
    movabs rax, 0x27128200271383
a_11205e:
    mov qword ptr [rsp + 0x138], rax
a_112066:
    movabs rax, 0x2718230027128e
a_112070:
    mov qword ptr [rsp + 0x140], rax
a_112078:
    movabs rax, 0x64284e006426fc
a_112082:
    mov qword ptr [rsp + 0x10], rax
a_112087:
    movabs rax, 0x643cc900642fe6
a_112091:
    mov qword ptr [rsp + 0x18], rax
a_112096:
    movabs rax, 0x640f28006402ed
a_1120a0:
    mov qword ptr [rsp + 0x20], rax
a_1120a5:
    movabs rax, 0x61e80d006229d5
a_1120af:
    mov qword ptr [rsp + 0x28], rax
a_1120b4:
    movabs rax, 0x64cdfe0064c030
a_1120be:
    mov qword ptr [rsp + 0x30], rax
a_1120c3:
    movabs rax, 0x6c20ea006c1eb9
a_1120cd:
    mov qword ptr [rsp + 0x38], rax
a_1120d2:
    movabs rax, 0x765df00005f824
a_1120dc:
    mov qword ptr [rsp + 0x158], rax
a_1120e4:
    movabs rax, 0x3a99060008bc20
a_1120ee:
    mov qword ptr [rsp + 0x160], rax
a_1120f6:
    movabs rax, 0x5c72a0005c721
a_112100:
    mov qword ptr [rsp + 0x168], rax
a_112108:
    movabs rax, 0x6371550005c733
a_112112:
    mov r12, rdi
a_112115:
    mov qword ptr [rsp + 0x170], rax
a_11211d:
    lea rdi, [rsp + 0x58]
a_112122:
    movabs rax, 0x624cf00063716b
a_11212c:
    mov edx, 5
a_112131:
    lea rsi, [rip + d_19ab3b]
a_112138:
    mov qword ptr [rsp + 0x178], rax
a_112140:
    lea rbx, [rsp + 8]
a_112145:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_112151:
    mov dword ptr [rsp + 0x108], 0x221810
a_11215c:
    mov dword ptr [rsp + 0x148], 0x27182f
a_112167:
    mov qword ptr [rsp + 0x188], 0x255ae0
a_112173:
    mov qword ptr [rsp + 0x150], 0x48b800
a_11217f:
    mov dword ptr [rsp + 0x180], 0x624bd0
a_11218a:
    mov dword ptr [rsp + 0x6c], 0x8380
a_112192:
    mov qword ptr [rsp + 0x48], 0x188c10
a_11219b:
    mov qword ptr [rsp + 0x50], 0xee5651
a_1121a4:
    mov byte ptr [rsp + 0x68], 5
a_1121a9:
    call a_105fe7
a_1121ae:
    movabs rax, 0x1003b60010039b
a_1121b8:
    lea rdi, [rsp + 0xa0]
a_1121c0:
    mov qword ptr [rsp + 0x70], rax
a_1121c5:
    movabs rax, 0x8647740016f014
a_1121cf:
    mov qword ptr [rsp + 0x78], rax
a_1121d4:
    movabs rax, 0xa2a274008b2262
a_1121de:
    mov qword ptr [rsp + 0x80], rax
a_1121e6:
    movabs rax, 0x24a4eb0016f042
a_1121f0:
    mov qword ptr [rsp + 0x88], rax
a_1121f8:
    movabs rax, 0xa2a2a2008647a2
a_112202:
    mov qword ptr [rsp + 0x90], rax
a_11220a:
    lea rsi, [rip + d_19ab41]
a_112211:
    movabs rax, 0x3da06f00321f2b
a_11221b:
    mov edx, 8
a_112220:
    mov qword ptr [rsp + 0x98], rax
a_112228:
    mov byte ptr [rsp + 0xb0], 8
a_112230:
    call a_105fe7
a_112235:
    movabs rax, 0x61a69d00a13121
a_11223f:
    mov dword ptr [rsp + 0xb4], 0xfd5bf1
a_11224a:
    mov qword ptr [rsp + 0xb8], rax
a_112252:
    movabs rax, 0xd195600745839
a_11225c:
    mov qword ptr [rsp + 0xc0], rax
a_112264:
    movabs rax, 0x3c83b000db3200
a_11226e:
    mov qword ptr [rsp + 0xc8], rax
a_112276:
    movabs rax, 0x813560003caab0
a_112280:
    mov qword ptr [rsp + 0xd0], rax
a_112288:
    movabs rax, 0x139310006f2460
a_112292:
    mov qword ptr [rsp + 0xd8], rax
a_11229a:
    movabs rax, 0x3c841700139400
a_1122a4:
    mov qword ptr [rsp + 0xe0], rax
a_1122ac:
    movabs rax, 0x8e4300008e430
a_1122b6:
    mov qword ptr [rsp + 0x190], rax
a_1122be:
    movabs rax, 0x136600008e830
a_1122c8:
    mov qword ptr [rsp + 0x198], rax
a_1122d0:
    movabs rax, 0x14190000087f0
a_1122da:
    mov qword ptr [rsp + 0x1a0], rax
a_1122e2:
    movabs rax, 0x1a58000013680
a_1122ec:
    mov qword ptr [rsp + 0x1a8], rax
a_1122f4:
    movabs rax, 0x13aa0000141b0
a_1122fe:
    mov qword ptr [rsp + 0x1b0], rax
a_112306:
    movabs rax, 0x145d0000204c0
a_112310:
    mov qword ptr [rsp + 0x1b8], rax
a_112318:
    movabs rax, 0x1be1000013b40
a_112322:
    mov qword ptr [rsp + 0x1c0], rax
a_11232a:
    mov rdi, r12
a_11232d:
    mov dword ptr [rsp + 0x1c8], 0x14670
a_112338:
    mov rsi, rbx
a_11233b:
    mov ecx, 0x72
a_112340:
    mov rax, r12
a_112343:
    .byte 0xf3, 0xa5
a_112345:
    add rsp, 0x1d8
a_11234c:
    pop rbx
a_11234d:
    pop r12
a_11234f:
    ret
