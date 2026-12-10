/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_112fe9, "ax"
    .globl f_sub_112fe9
f_sub_112fe9:
    .globl a_112fe9
a_112fe9:
    endbr64
a_112fed:
    movabs rdx, 0x205470000001c0
a_112ff7:
    movabs rcx, 0x29d5f00029d330
a_113001:
    movabs rsi, 0x201cc00029d4f0
a_11300b:
    mov qword ptr [rdi], rdx
a_11300e:
    mov qword ptr [rdi + 8], rcx
a_113012:
    movabs rdx, 0x47cb80000c1720
a_11301c:
    mov qword ptr [rdi + 0x10], rsi
a_113020:
    movabs rcx, 0x3f1980001889d0
a_11302a:
    movabs rsi, 0x1ec43000062120
a_113034:
    mov rax, rdi
a_113037:
    mov qword ptr [rdi + 0x18], rdx
a_11303b:
    movabs rdx, 0x191d3000331df0
a_113045:
    mov qword ptr [rdi + 0x20], rcx
a_113049:
    movabs rcx, 0x191d8000192370
a_113053:
    mov qword ptr [rdi + 0x28], rsi
a_113057:
    movabs rdi, 0x42bd000042bb40
a_113061:
    movabs rsi, 0x196b7000194830
a_11306b:
    mov qword ptr [rax + 0x30], rdi
a_11306f:
    mov qword ptr [rax + 0x38], rdx
a_113073:
    movabs rdi, 0x192f3000194df0
a_11307d:
    mov qword ptr [rax + 0x40], rcx
a_113081:
    movabs rdx, 0x191c5000191be0
a_11308b:
    mov qword ptr [rax + 0x48], rsi
a_11308f:
    movabs rcx, 0x2bdda000479620
a_113099:
    movabs rsi, 0x285720002bde60
a_1130a3:
    mov qword ptr [rax + 0x50], rdi
a_1130a7:
    mov qword ptr [rax + 0x58], rdx
a_1130ab:
    movabs rdi, 0x20236000248480
a_1130b5:
    mov qword ptr [rax + 0x60], rcx
a_1130b9:
    movabs rdx, 0x1360b000201dc0
a_1130c3:
    mov qword ptr [rax + 0x68], rsi
a_1130c7:
    movabs rcx, 0x205770000b1850
a_1130d1:
    movabs rsi, 0x463060002056b0
a_1130db:
    mov qword ptr [rax + 0x70], rdi
a_1130df:
    mov qword ptr [rax + 0x78], rdx
a_1130e3:
    movabs rdi, 0x61f6d00021b230
a_1130ed:
    mov qword ptr [rax + 0x80], rcx
a_1130f4:
    movabs rdx, 0x3681a00005f060
a_1130fe:
    mov qword ptr [rax + 0x88], rsi
a_113105:
    movabs rcx, 0x619df0003683d0
a_11310f:
    movabs rsi, 0x6199c00061a130
a_113119:
    mov qword ptr [rax + 0x90], rdi
a_113120:
    mov qword ptr [rax + 0x98], rdx
a_113127:
    movabs rdi, 0x61f3f000613c30
a_113131:
    mov qword ptr [rax + 0xa0], rcx
a_113138:
    movabs rdx, 0x635d200063b1b0
a_113142:
    mov qword ptr [rax + 0xa8], rsi
a_113149:
    movabs rcx, 0x633fa00063a970
a_113153:
    movabs rsi, 0x32640006276e0
a_11315d:
    mov qword ptr [rax + 0xb0], rdi
a_113164:
    mov qword ptr [rax + 0xb8], rdx
a_11316b:
    movabs rdi, 0x455ba000454e30
a_113175:
    mov qword ptr [rax + 0xc0], rcx
a_11317c:
    movabs rdx, 0x45568000455a90
a_113186:
    mov qword ptr [rax + 0xc8], rsi
a_11318d:
    movabs rcx, 0x21458800014e430
a_113197:
    movabs rsi, 0x62fec000331850
a_1131a1:
    mov qword ptr [rax + 0xd0], rdi
a_1131a8:
    mov qword ptr [rax + 0xd8], rdx
a_1131af:
    movabs rdi, 0x1a4ecb001a50be0
a_1131b9:
    mov qword ptr [rax + 0xe0], rcx
a_1131c0:
    movabs rdx, 0x11137d002147830
a_1131ca:
    mov qword ptr [rax + 0xe8], rsi
a_1131d1:
    movabs rcx, 0x221d2a0021a6c30
a_1131db:
    movabs rsi, 0x263aec0010f92f0
a_1131e5:
    mov qword ptr [rax + 0xf0], rdi
a_1131ec:
    mov qword ptr [rax + 0xf8], rdx
a_1131f3:
    movabs rdi, 0x21baf4c01542948
a_1131fd:
    mov qword ptr [rax + 0x100], rcx
a_113204:
    movabs rdx, 0x263a6d000015a6d
a_11320e:
    mov qword ptr [rax + 0x108], rsi
a_113215:
    movabs rcx, 0x2648b7802658650
a_11321f:
    movabs rsi, 0x264c00002648b88
a_113229:
    mov qword ptr [rax + 0x110], rdi
a_113230:
    mov qword ptr [rax + 0x118], rdx
a_113237:
    mov qword ptr [rax + 0x120], rcx
a_11323e:
    mov qword ptr [rax + 0x128], rsi
a_113245:
    mov dword ptr [rax + 0x130], 0x264c808
a_11324f:
    ret
