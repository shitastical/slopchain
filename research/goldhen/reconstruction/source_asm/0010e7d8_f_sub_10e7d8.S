/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10e7d8, "ax"
    .globl f_sub_10e7d8
f_sub_10e7d8:
    .globl a_10e7d8
a_10e7d8:
    endbr64
a_10e7dc:
    push r12
a_10e7de:
    push rbx
a_10e7df:
    sub rsp, 0x1d8
a_10e7e6:
    movabs rax, 0x50059c004ff322
a_10e7f0:
    mov qword ptr [rsp + 0xe8], rax
a_10e7f8:
    movabs rax, 0x668140006dd9a0
a_10e802:
    mov qword ptr [rsp + 0xf0], rax
a_10e80a:
    movabs rax, 0x4523c400668170
a_10e814:
    mov qword ptr [rsp + 0xf8], rax
a_10e81c:
    movabs rax, 0x8b4890000001c8e9
a_10e826:
    mov qword ptr [rsp + 0x100], rax
a_10e82e:
    mov eax, 0x90c3c031
a_10e833:
    mov qword ptr [rsp + 0x110], rax
a_10e83b:
    movabs rax, 0x45235300452343
a_10e845:
    mov qword ptr [rsp + 0x118], rax
a_10e84d:
    movabs rax, 0x3014c800452373
a_10e857:
    mov qword ptr [rsp + 0x120], rax
a_10e85f:
    movabs rax, 0x364d6000364d40
a_10e869:
    mov qword ptr [rsp + 0x128], rax
a_10e871:
    movabs rax, 0x28fa47000dced1
a_10e87b:
    mov qword ptr [rsp + 0x130], rax
a_10e883:
    movabs rax, 0x28f9520028fa53
a_10e88d:
    mov qword ptr [rsp + 0x138], rax
a_10e895:
    movabs rax, 0x28fef30028f95e
a_10e89f:
    mov qword ptr [rsp + 0x140], rax
a_10e8a7:
    movabs rax, 0x65a66e0065a51c
a_10e8b1:
    mov qword ptr [rsp + 0x10], rax
a_10e8b6:
    movabs rax, 0x65bae90065ae06
a_10e8c0:
    mov qword ptr [rsp + 0x18], rax
a_10e8c5:
    movabs rax, 0x658d48006580fd
a_10e8cf:
    mov qword ptr [rsp + 0x20], rax
a_10e8d4:
    movabs rax, 0x644cfd0063e485
a_10e8de:
    mov qword ptr [rsp + 0x28], rax
a_10e8e3:
    movabs rax, 0x66759e006667d0
a_10e8ed:
    mov qword ptr [rsp + 0x30], rax
a_10e8f2:
    movabs rax, 0x6d9988006d9757
a_10e8fc:
    mov qword ptr [rsp + 0x38], rax
a_10e901:
    movabs rax, 0x77f9a000218af4
a_10e90b:
    mov qword ptr [rsp + 0x158], rax
a_10e913:
    movabs rax, 0x31a8f600364cd0
a_10e91d:
    mov qword ptr [rsp + 0x160], rax
a_10e925:
    movabs rax, 0x21597a00215971
a_10e92f:
    mov qword ptr [rsp + 0x168], rax
a_10e937:
    movabs rax, 0x651b5500215983
a_10e941:
    mov r12, rdi
a_10e944:
    mov qword ptr [rsp + 0x170], rax
a_10e94c:
    lea rdi, [rsp + 0x58]
a_10e951:
    movabs rax, 0x6378a000651b6b
a_10e95b:
    mov edx, 5
a_10e960:
    lea rsi, [rip + d_19aab4]
a_10e967:
    mov qword ptr [rsp + 0x178], rax
a_10e96f:
    lea rbx, [rsp + 8]
a_10e974:
    mov dword ptr [rsp + 0x108], 0x29a30
a_10e97f:
    mov dword ptr [rsp + 0x148], 0x28feff
a_10e98a:
    mov qword ptr [rsp + 0x188], 0x156140
a_10e996:
    mov qword ptr [rsp + 0x150], 0x4a6c70
a_10e9a2:
    mov dword ptr [rsp + 0x180], 0x637780
a_10e9ad:
    mov dword ptr [rsp + 0x6c], 0x8300
a_10e9b5:
    mov qword ptr [rsp + 0x48], 0x18e120
a_10e9be:
    mov qword ptr [rsp + 0x50], 0xec66e1
a_10e9c7:
    mov byte ptr [rsp + 0x68], 5
a_10e9cc:
    call a_105fe7
a_10e9d1:
    movabs rax, 0x10a1550010a13a
a_10e9db:
    lea rdi, [rsp + 0xa0]
a_10e9e3:
    mov qword ptr [rsp + 0x70], rax
a_10e9e8:
    movabs rax, 0x7fbf0000168a90
a_10e9f2:
    mov qword ptr [rsp + 0x78], rax
a_10e9f7:
    movabs rax, 0x9d31500084af42
a_10ea01:
    mov qword ptr [rsp + 0x80], rax
a_10ea09:
    movabs rax, 0x23ce4800168aba
a_10ea13:
    mov qword ptr [rsp + 0x88], rax
a_10ea1b:
    movabs rax, 0x9d317a007fbf2a
a_10ea25:
    mov qword ptr [rsp + 0x90], rax
a_10ea2d:
    lea rsi, [rip + d_19aaba]
a_10ea34:
    movabs rax, 0x3c244f00316bc3
a_10ea3e:
    mov edx, 8
a_10ea43:
    mov qword ptr [rsp + 0x98], rax
a_10ea4b:
    mov byte ptr [rsp + 0xb0], 8
a_10ea53:
    call a_105fe7
a_10ea58:
    movabs rax, 0x5bcf2d009bc141
a_10ea62:
    mov dword ptr [rsp + 0xb4], 0xf66811
a_10ea6d:
    mov qword ptr [rsp + 0xb8], rax
a_10ea75:
    movabs rax, 0xcd6b6006e7d29
a_10ea7f:
    mov qword ptr [rsp + 0xc0], rax
a_10ea87:
    movabs rax, 0x3b0ae000d57e60
a_10ea91:
    mov qword ptr [rsp + 0xc8], rax
a_10ea99:
    movabs rax, 0x7adfb0003b3200
a_10eaa3:
    mov qword ptr [rsp + 0xd0], rax
a_10eaab:
    movabs rax, 0x132f9d006951f0
a_10eab5:
    mov qword ptr [rsp + 0xd8], rax
a_10eabd:
    movabs rax, 0x3b0b4700133080
a_10eac7:
    mov qword ptr [rsp + 0xe0], rax
a_10eacf:
    movabs rax, 0x8d4200008d420
a_10ead9:
    mov qword ptr [rsp + 0x190], rax
a_10eae1:
    movabs rax, 0x136300008d830
a_10eaeb:
    mov qword ptr [rsp + 0x198], rax
a_10eaf3:
    movabs rax, 0x141600001fa70
a_10eafd:
    mov qword ptr [rsp + 0x1a0], rax
a_10eb05:
    movabs rax, 0x1038000013650
a_10eb0f:
    mov qword ptr [rsp + 0x1a8], rax
a_10eb17:
    movabs rax, 0x13a7000014180
a_10eb21:
    mov qword ptr [rsp + 0x1b0], rax
a_10eb29:
    movabs rax, 0x145a000009f10
a_10eb33:
    mov qword ptr [rsp + 0x1b8], rax
a_10eb3b:
    movabs rax, 0xe96000013b10
a_10eb45:
    mov qword ptr [rsp + 0x1c0], rax
a_10eb4d:
    mov rdi, r12
a_10eb50:
    mov dword ptr [rsp + 0x1c8], 0x14640
a_10eb5b:
    mov rsi, rbx
a_10eb5e:
    mov ecx, 0x72
a_10eb63:
    mov rax, r12
a_10eb66:
    .byte 0xf3, 0xa5
a_10eb68:
    add rsp, 0x1d8
a_10eb6f:
    pop rbx
a_10eb70:
    pop r12
a_10eb72:
    ret
