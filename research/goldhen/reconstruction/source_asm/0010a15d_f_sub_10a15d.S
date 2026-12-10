/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10a15d, "ax"
    .globl f_sub_10a15d
f_sub_10a15d:
    .globl a_10a15d
a_10a15d:
    endbr64
a_10a161:
    movabs rdx, 0x2e0440000001c0
a_10a16b:
    movabs rcx, 0x97e000009520
a_10a175:
    movabs rsi, 0x2bd4e0000096e0
a_10a17f:
    mov qword ptr [rdi], rdx
a_10a182:
    mov qword ptr [rdi + 8], rcx
a_10a186:
    movabs rdx, 0x394300001fa1a0
a_10a190:
    mov qword ptr [rdi + 0x10], rsi
a_10a194:
    movabs rcx, 0x36ab9000465a40
a_10a19e:
    movabs rsi, 0x4c6c000140290
a_10a1a8:
    mov rax, rdi
a_10a1ab:
    mov qword ptr [rdi + 0x18], rdx
a_10a1af:
    movabs rdx, 0x2f7110003a1dd0
a_10a1b9:
    mov qword ptr [rdi + 0x20], rcx
a_10a1bd:
    movabs rcx, 0x2f7160002f7750
a_10a1c7:
    mov qword ptr [rdi + 0x28], rsi
a_10a1cb:
    movabs rdi, 0xa3a00000a3840
a_10a1d5:
    movabs rsi, 0x2fbf70002f9c10
a_10a1df:
    mov qword ptr [rax + 0x30], rdi
a_10a1e3:
    mov qword ptr [rax + 0x38], rdx
a_10a1e7:
    movabs rdi, 0x2f8310002fa1d0
a_10a1f1:
    mov qword ptr [rax + 0x40], rcx
a_10a1f5:
    movabs rdx, 0x2f7030002f6fc0
a_10a1ff:
    mov qword ptr [rax + 0x48], rsi
a_10a203:
    movabs rcx, 0x1e004000366000
a_10a20d:
    movabs rsi, 0x224170001e0100
a_10a217:
    mov qword ptr [rax + 0x50], rdi
a_10a21b:
    mov qword ptr [rax + 0x58], rdx
a_10a21f:
    movabs rdi, 0x2bdb800021ccb0
a_10a229:
    mov qword ptr [rax + 0x60], rcx
a_10a22d:
    movabs rdx, 0x3c6370002bd5e0
a_10a237:
    mov qword ptr [rax + 0x68], rsi
a_10a23b:
    movabs rcx, 0x2e0740003a82b0
a_10a245:
    movabs rsi, 0xf0060002e0680
a_10a24f:
    mov qword ptr [rax + 0x70], rdi
a_10a253:
    mov qword ptr [rax + 0x78], rdx
a_10a257:
    movabs rdi, 0x626770001f8da0
a_10a261:
    mov qword ptr [rax + 0x80], rcx
a_10a268:
    movabs rdx, 0x340e900021bc60
a_10a272:
    mov qword ptr [rax + 0x88], rsi
a_10a279:
    movabs rcx, 0x62b0c0003410c0
a_10a283:
    movabs rsi, 0x62ac900062b400
a_10a28d:
    mov qword ptr [rax + 0x90], rdi
a_10a294:
    mov qword ptr [rax + 0x98], rdx
a_10a29b:
    movabs rdi, 0x6247d00061c030
a_10a2a5:
    mov qword ptr [rax + 0xa0], rcx
a_10a2ac:
    movabs rdx, 0x63f9b00063d0a0
a_10a2b6:
    mov qword ptr [rax + 0xa8], rsi
a_10a2bd:
    movabs rcx, 0x63dc300063c860
a_10a2c7:
    movabs rsi, 0x3b2de00062f9f0
a_10a2d1:
    mov qword ptr [rax + 0xb0], rdi
a_10a2d8:
    mov qword ptr [rax + 0xb8], rdx
a_10a2df:
    movabs rdi, 0x1d4640001d38d0
a_10a2e9:
    mov qword ptr [rax + 0xc0], rcx
a_10a2f0:
    movabs rdx, 0x1d4120001d4530
a_10a2fa:
    mov qword ptr [rax + 0xc8], rsi
a_10a301:
    movabs rcx, 0x22d1f300046f9f0
a_10a30b:
    movabs rsi, 0x638340001da040
a_10a315:
    mov qword ptr [rax + 0xd0], rdi
a_10a31c:
    mov qword ptr [rax + 0xd8], rdx
a_10a323:
    movabs rdi, 0x1520d0001a47f40
a_10a32d:
    mov qword ptr [rax + 0xe0], rcx
a_10a334:
    movabs rdx, 0x111fa18022d1d50
a_10a33e:
    mov qword ptr [rax + 0xe8], rsi
a_10a345:
    movabs rcx, 0x1b2853802136e90
a_10a34f:
    movabs rsi, 0x26542c001102b70
a_10a359:
    mov qword ptr [rax + 0xf0], rdi
a_10a360:
    mov qword ptr [rax + 0xf8], rdx
a_10a367:
    movabs rdi, 0x21d278c0153d6c8
a_10a371:
    mov qword ptr [rax + 0x100], rcx
a_10a378:
    movabs rdx, 0x2647350000361cd
a_10a382:
    mov qword ptr [rax + 0x108], rsi
a_10a389:
    movabs rcx, 0x26680400265c080
a_10a393:
    movabs rsi, 0x266c00002668050
a_10a39d:
    mov qword ptr [rax + 0x110], rdi
a_10a3a4:
    mov qword ptr [rax + 0x118], rdx
a_10a3ab:
    mov qword ptr [rax + 0x120], rcx
a_10a3b2:
    mov qword ptr [rax + 0x128], rsi
a_10a3b9:
    mov dword ptr [rax + 0x130], 0x266c808
a_10a3c3:
    ret
