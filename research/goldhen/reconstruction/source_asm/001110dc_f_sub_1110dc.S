/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1110dc, "ax"
    .globl f_sub_1110dc
f_sub_1110dc:
    .globl a_1110dc
a_1110dc:
    endbr64
a_1110e0:
    movabs rdx, 0xb7a30000001c0
a_1110ea:
    movabs rcx, 0x301de000301b20
a_1110f4:
    movabs rsi, 0x2714b000301ce0
a_1110fe:
    mov qword ptr [rdi], rdx
a_111101:
    mov qword ptr [rdi + 8], rcx
a_111105:
    movabs rdx, 0x271e20001496c0
a_11110f:
    mov qword ptr [rdi + 0x10], rsi
a_111113:
    movabs rcx, 0x30f4500037be70
a_11111d:
    movabs rsi, 0x1ed67000453ea0
a_111127:
    mov rax, rdi
a_11112a:
    mov qword ptr [rdi + 0x18], rdx
a_11112e:
    movabs rdx, 0x7bb800029a380
a_111138:
    mov qword ptr [rdi + 0x20], rcx
a_11113c:
    movabs rcx, 0x7bbd00007c1c0
a_111146:
    mov qword ptr [rdi + 0x28], rsi
a_11114a:
    movabs rdi, 0x43e7d00043e610
a_111154:
    movabs rsi, 0x809c00007e680
a_11115e:
    mov qword ptr [rax + 0x30], rdi
a_111162:
    mov qword ptr [rax + 0x38], rdx
a_111166:
    movabs rdi, 0x7cd800007ec40
a_111170:
    mov qword ptr [rax + 0x40], rcx
a_111174:
    movabs rdx, 0x7baa00007ba30
a_11117e:
    mov qword ptr [rax + 0x48], rsi
a_111182:
    movabs rcx, 0x2196d00041eb00
a_11118c:
    movabs rsi, 0xf837000219790
a_111196:
    mov qword ptr [rax + 0x50], rdi
a_11119a:
    mov qword ptr [rax + 0x58], rdx
a_11119e:
    movabs rdi, 0x271b5000487ab0
a_1111a8:
    mov qword ptr [rax + 0x60], rcx
a_1111ac:
    movabs rdx, 0x124750002715b0
a_1111b6:
    mov qword ptr [rax + 0x68], rsi
a_1111ba:
    movabs rcx, 0xb7d300041e380
a_1111c4:
    movabs rsi, 0x3a1b30000b7c70
a_1111ce:
    mov qword ptr [rax + 0x70], rdi
a_1111d2:
    mov qword ptr [rax + 0x78], rdx
a_1111d6:
    movabs rdi, 0x6252d000445060
a_1111e0:
    mov qword ptr [rax + 0x80], rcx
a_1111e7:
    movabs rdx, 0x1ff2d0004628b0
a_1111f1:
    mov qword ptr [rax + 0x88], rsi
a_1111f8:
    movabs rcx, 0x61f690001ff500
a_111202:
    movabs rsi, 0x61f2600061f9d0
a_11120c:
    mov qword ptr [rax + 0x90], rdi
a_111213:
    mov qword ptr [rax + 0x98], rdx
a_11121a:
    movabs rdi, 0x6249700061ced0
a_111224:
    mov qword ptr [rax + 0xa0], rcx
a_11122b:
    movabs rdx, 0x641c60006441e0
a_111235:
    mov qword ptr [rax + 0xa8], rsi
a_11123c:
    movabs rcx, 0x63fee0006439a0
a_111246:
    movabs rsi, 0x8bcd000630c40
a_111250:
    mov qword ptr [rax + 0xb0], rdi
a_111257:
    mov qword ptr [rax + 0xb8], rdx
a_11125e:
    movabs rdi, 0x97750000969e0
a_111268:
    mov qword ptr [rax + 0xc0], rcx
a_11126f:
    movabs rdx, 0x9723000097640
a_111279:
    mov qword ptr [rax + 0xc8], rsi
a_111280:
    movabs rcx, 0x21f1128002d6eb0
a_11128a:
    movabs rsi, 0x6391600016cf90
a_111294:
    mov qword ptr [rax + 0xd0], rdi
a_11129b:
    mov qword ptr [rax + 0xd8], rdx
a_1112a2:
    movabs rdi, 0x15621e00152bf60
a_1112ac:
    mov qword ptr [rax + 0xe0], rcx
a_1112b3:
    movabs rdx, 0x111f87002268d48
a_1112bd:
    mov qword ptr [rax + 0xe8], rsi
a_1112c4:
    movabs rcx, 0x1b946e0021eff20
a_1112ce:
    movabs rsi, 0x26541c001100310
a_1112d8:
    mov qword ptr [rax + 0xf0], rdi
a_1112df:
    mov qword ptr [rax + 0xf8], rdx
a_1112e6:
    movabs rdi, 0x1b50bec01579df8
a_1112f0:
    mov qword ptr [rax + 0x100], rcx
a_1112f7:
    movabs rdx, 0x2646ca80004c7ad
a_111301:
    mov qword ptr [rax + 0x108], rsi
a_111308:
    movabs rcx, 0x26482380264db40
a_111312:
    movabs rsi, 0x264c00002648248
a_11131c:
    mov qword ptr [rax + 0x110], rdi
a_111323:
    mov qword ptr [rax + 0x118], rdx
a_11132a:
    mov qword ptr [rax + 0x120], rcx
a_111331:
    mov qword ptr [rax + 0x128], rsi
a_111338:
    mov dword ptr [rax + 0x130], 0x264c808
a_111342:
    ret
