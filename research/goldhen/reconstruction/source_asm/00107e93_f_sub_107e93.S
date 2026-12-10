/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_107e93, "ax"
    .globl f_sub_107e93
f_sub_107e93:
    .globl a_107e93
a_107e93:
    endbr64
a_107e97:
    push r12
a_107e99:
    push rbx
a_107e9a:
    sub rsp, 0x1d8
a_107ea1:
    movabs rax, 0x4e7e6e004e6da8
a_107eab:
    mov qword ptr [rsp + 0xe8], rax
a_107eb3:
    movabs rax, 0x64e930006c4c00
a_107ebd:
    mov qword ptr [rsp + 0xf0], rax
a_107ec5:
    movabs rax, 0x2130880064e960
a_107ecf:
    mov qword ptr [rsp + 0xf8], rax
a_107ed7:
    mov eax, 0x90c3c031
a_107edc:
    mov qword ptr [rsp + 0x110], rax
a_107ee4:
    movabs rax, 0x21302300213013
a_107eee:
    mov qword ptr [rsp + 0x118], rax
a_107ef6:
    movabs rax, 0x47b2ec00213043
a_107f00:
    mov qword ptr [rsp + 0x120], rax
a_107f08:
    movabs rax, 0x1f4500001f44e0
a_107f12:
    mov qword ptr [rsp + 0x128], rax
a_107f1a:
    movabs rax, 0xd75b70019e151
a_107f24:
    mov qword ptr [rsp + 0x130], rax
a_107f2c:
    movabs rax, 0xd74c2000d75c3
a_107f36:
    mov qword ptr [rsp + 0x138], rax
a_107f3e:
    movabs rax, 0xd7a63000d74ce
a_107f48:
    mov qword ptr [rsp + 0x140], rax
a_107f50:
    movabs rax, 0x6412ce0064117c
a_107f5a:
    mov qword ptr [rsp + 0x10], rax
a_107f5f:
    movabs rax, 0x64274900641a66
a_107f69:
    mov qword ptr [rsp + 0x18], rax
a_107f6e:
    movabs rax, 0x63ef380063e2fd
a_107f78:
    mov qword ptr [rsp + 0x20], rax
a_107f7d:
    movabs rax, 0x62682d006229b5
a_107f87:
    mov qword ptr [rsp + 0x28], rax
a_107f8c:
    movabs rax, 0x64c64e0064b880
a_107f96:
    mov qword ptr [rsp + 0x30], rax
a_107f9b:
    movabs rax, 0x6b5c2a006b59f9
a_107fa5:
    mov qword ptr [rsp + 0x38], rax
a_107faa:
    movabs rax, 0x7673d000345e04
a_107fb4:
    mov qword ptr [rsp + 0x158], rax
a_107fbc:
    movabs rax, 0xdaa46001f4470
a_107fc6:
    mov qword ptr [rsp + 0x160], rax
a_107fce:
    movabs rax, 0x342d0a00342d01
a_107fd8:
    mov qword ptr [rsp + 0x168], rax
a_107fe0:
    movabs rax, 0x63768500342d13
a_107fea:
    mov r12, rdi
a_107fed:
    mov qword ptr [rsp + 0x170], rax
a_107ff5:
    lea rdi, [rsp + 0x58]
a_107ffa:
    movabs rax, 0x6282700063769b
a_108004:
    mov edx, 5
a_108009:
    lea rsi, [rip + d_19a9b5]
a_108010:
    mov qword ptr [rsp + 0x178], rax
a_108018:
    lea rbx, [rsp + 8]
a_10801d:
    mov qword ptr [rsp + 0x100], 0x13ae9
a_108029:
    mov dword ptr [rsp + 0x108], 0x2dab60
a_108034:
    mov dword ptr [rsp + 0x148], 0xd7a6f
a_10803f:
    mov qword ptr [rsp + 0x188], 0x230350
a_10804b:
    mov qword ptr [rsp + 0x150], 0x48d2a0
a_108057:
    mov dword ptr [rsp + 0x180], 0x628150
a_108062:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10806a:
    mov qword ptr [rsp + 0x48], 0x188cb0
a_108073:
    mov qword ptr [rsp + 0x50], 0xec7b12
a_10807c:
    mov byte ptr [rsp + 0x68], 5
a_108081:
    call a_105fe7
a_108086:
    movabs rax, 0xeca10000ec9f5
a_108090:
    lea rdi, [rsp + 0xa0]
a_108098:
    mov qword ptr [rsp + 0x70], rax
a_10809d:
    movabs rax, 0x85bab40016b664
a_1080a7:
    mov qword ptr [rsp + 0x78], rax
a_1080ac:
    movabs rax, 0xa0ca84008abce2
a_1080b6:
    mov qword ptr [rsp + 0x80], rax
a_1080be:
    movabs rax, 0x249b0c0016b692
a_1080c8:
    mov qword ptr [rsp + 0x88], rax
a_1080d0:
    movabs rax, 0xa0cab20085bae2
a_1080da:
    mov qword ptr [rsp + 0x90], rax
a_1080e2:
    lea rsi, [rip + d_19a9bb]
a_1080e9:
    movabs rax, 0x3d544f0031e890
a_1080f3:
    mov edx, 8
a_1080f8:
    mov qword ptr [rsp + 0x98], rax
a_108100:
    mov byte ptr [rsp + 0xb0], 8
a_108108:
    call a_105fe7
a_10810d:
    movabs rax, 0x606b7d009f5fd1
a_108117:
    mov dword ptr [rsp + 0xb4], 0xfb5d99
a_108122:
    mov qword ptr [rsp + 0xb8], rax
a_10812a:
    movabs rax, 0xcf8760073a629
a_108134:
    mov qword ptr [rsp + 0xc0], rax
a_10813c:
    movabs rax, 0x80c5a0003c4ba0
a_108146:
    mov qword ptr [rsp + 0xd0], rax
a_10814e:
    movabs rax, 0x3c195700134a50
a_108158:
    mov qword ptr [rsp + 0xe0], rax
a_108160:
    movabs rax, 0x8e4300008e430
a_10816a:
    mov qword ptr [rsp + 0x190], rax
a_108172:
    movabs rax, 0x134000008e830
a_10817c:
    mov qword ptr [rsp + 0x198], rax
a_108184:
    movabs rax, 0x13f7000017d80
a_10818e:
    mov qword ptr [rsp + 0x1a0], rax
a_108196:
    movabs rax, 0x1066000013420
a_1081a0:
    mov qword ptr [rsp + 0x1a8], rax
a_1081a8:
    movabs rax, 0x1384000013f90
a_1081b2:
    mov qword ptr [rsp + 0x1b0], rax
a_1081ba:
    movabs rax, 0x143b00001be60
a_1081c4:
    mov qword ptr [rsp + 0x1b8], rax
a_1081cc:
    movabs rax, 0x29950000138e0
a_1081d6:
    mov qword ptr [rsp + 0x1c0], rax
a_1081de:
    mov rdi, r12
a_1081e1:
    mov qword ptr [rsp + 0xc8], 0xd962d0
a_1081ed:
    mov rsi, rbx
a_1081f0:
    mov qword ptr [rsp + 0xd8], 0x6df170
a_1081fc:
    mov ecx, 0x72
a_108201:
    mov dword ptr [rsp + 0x1c8], 0x14450
a_10820c:
    mov rax, r12
a_10820f:
    .byte 0xf3, 0xa5
a_108211:
    add rsp, 0x1d8
a_108218:
    pop rbx
a_108219:
    pop r12
a_10821b:
    ret
