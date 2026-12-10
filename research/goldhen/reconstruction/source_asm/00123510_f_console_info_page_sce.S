/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_123510, "ax"
    .globl f_console_info_page_sce
f_console_info_page_sce:
a_123510:
    endbr64
a_123514:
    push r15
a_123516:
    mov edi, 0x18
a_12351b:
    push r14
a_12351d:
    push r13
a_12351f:
    push r12
a_123521:
    push rax
a_123522:
    call a_11c085
a_123527:
    lea r15, [rip + d_188326]
a_12352e:
    lea r14, [rip + d_188336]
a_123535:
    mov rdi, rax
a_123538:
    mov r12, rax
a_12353b:
    call a_11f5f0
a_123540:
    mov rsi, qword ptr [rip + d_18a9c8]
a_123547:
    lea rax, [rip + d_188298]
a_12354e:
    xor r9d, r9d
a_123551:
    lea r8, [rip + d_188256]
a_123558:
    lea rcx, [rip + d_18826f]
a_12355f:
    push rdx
a_123560:
    mov rdi, r12
a_123563:
    lea rdx, [rip + d_18827b]
a_12356a:
    push 1
a_12356c:
    push rax
a_12356d:
    push 0
a_12356f:
    mov qword ptr [rip + d_18aab8], r12
a_123576:
    call a_11f562
a_12357b:
    add rsp, 0x20
a_12357f:
    mov edi, 0x40
a_123584:
    call a_11c085
a_123589:
    mov rdi, rax
a_12358c:
    mov r12, rax
a_12358f:
    call a_118ea8
a_123594:
    mov edi, 0x40
a_123599:
    mov qword ptr [rip + d_18aba0], r12
a_1235a0:
    call a_11c085
a_1235a5:
    mov rdi, rax
a_1235a8:
    mov r12, rax
a_1235ab:
    call a_118ea8
a_1235b0:
    mov edi, 0x40
a_1235b5:
    mov qword ptr [rip + d_18ab98], r12
a_1235bc:
    call a_11c085
a_1235c1:
    mov rdi, rax
a_1235c4:
    mov r12, rax
a_1235c7:
    call a_118ea8
a_1235cc:
    mov edi, 0x40
a_1235d1:
    mov qword ptr [rip + d_18ab90], r12
a_1235d8:
    call a_11c085
a_1235dd:
    mov rdi, rax
a_1235e0:
    mov r12, rax
a_1235e3:
    call a_118ea8
a_1235e8:
    mov edi, 0x40
a_1235ed:
    mov qword ptr [rip + d_18ab88], r12
a_1235f4:
    call a_11c085
a_1235f9:
    mov r12, rax
a_1235fc:
    mov rdi, rax
a_1235ff:
    call a_118ea8
a_123604:
    mov qword ptr [rip + d_18ab80], r12
a_12360b:
    call qword ptr [rip + d_18a7d8]
a_123611:
    mov edi, 0x40
a_123616:
    mov r13d, eax
a_123619:
    call a_11c085
a_12361e:
    xor esi, esi
a_123620:
    test r13d, r13d
a_123623:
    setne sil
a_123627:
    mov rdi, rax
a_12362a:
    mov r12, rax
a_12362d:
    lea r13, [rip + d_1882db]
a_123634:
    call a_118ef4
a_123639:
    mov edi, 0x40
a_12363e:
    mov qword ptr [rip + d_18ab78], r12
a_123645:
    call a_11c085
a_12364a:
    mov rdi, rax
a_12364d:
    mov r12, rax
a_123650:
    call a_118ea8
a_123655:
    mov edi, 0x40
a_12365a:
    mov qword ptr [rip + d_18ab70], r12
a_123661:
    call a_11c085
a_123666:
    mov rdi, rax
a_123669:
    mov r12, rax
a_12366c:
    call a_118ea8
a_123671:
    mov edi, 0x40
a_123676:
    mov qword ptr [rip + d_18ab68], r12
a_12367d:
    call a_11c085
a_123682:
    mov esi, 1
a_123687:
    mov rdi, rax
a_12368a:
    mov r12, rax
a_12368d:
    call a_118ef4
a_123692:
    mov edi, 0x40
a_123697:
    mov qword ptr [rip + d_18ab60], r12
a_12369e:
    call a_11c085
a_1236a3:
    mov rdi, rax
a_1236a6:
    mov r12, rax
a_1236a9:
    call a_118ea8
a_1236ae:
    mov edi, 0x40
a_1236b3:
    mov qword ptr [rip + d_18ab58], r12
a_1236ba:
    call a_11c085
a_1236bf:
    mov rdi, rax
a_1236c2:
    mov r12, rax
a_1236c5:
    call a_118ea8
a_1236ca:
    mov edi, 0x40
a_1236cf:
    mov qword ptr [rip + d_18ab50], r12
a_1236d6:
    call a_11c085
a_1236db:
    mov rdi, rax
a_1236de:
    mov r12, rax
a_1236e1:
    call a_118ea8
a_1236e6:
    mov edi, 0x40
a_1236eb:
    mov qword ptr [rip + d_18ab48], r12
a_1236f2:
    call a_11c085
a_1236f7:
    mov rdi, rax
a_1236fa:
    mov r12, rax
a_1236fd:
    call a_118ea8
a_123702:
    mov edi, 0x40
a_123707:
    mov qword ptr [rip + d_18ab40], r12
a_12370e:
    call a_11c085
a_123713:
    mov rdi, rax
a_123716:
    mov r12, rax
a_123719:
    call a_118ea8
a_12371e:
    mov edi, 0x40
a_123723:
    mov qword ptr [rip + d_18ab38], r12
a_12372a:
    call a_11c085
a_12372f:
    mov esi, 1
a_123734:
    mov rdi, rax
a_123737:
    mov r12, rax
a_12373a:
    call a_118ef4
a_12373f:
    mov edi, 0x40
a_123744:
    mov qword ptr [rip + d_18ab30], r12
a_12374b:
    call a_11c085
a_123750:
    mov rdi, rax
a_123753:
    mov r12, rax
a_123756:
    call a_118ea8
a_12375b:
    mov edi, 0x40
a_123760:
    mov qword ptr [rip + d_18ab28], r12
a_123767:
    call a_11c085
a_12376c:
    mov rdi, rax
a_12376f:
    mov r12, rax
a_123772:
    call a_118ea8
a_123777:
    mov edi, 0x40
a_12377c:
    mov qword ptr [rip + d_18ab20], r12
a_123783:
    call a_11c085
a_123788:
    mov rdi, rax
a_12378b:
    mov r12, rax
a_12378e:
    call a_118ea8
a_123793:
    mov edi, 0x40
a_123798:
    mov qword ptr [rip + d_18ab18], r12
a_12379f:
    call a_11c085
a_1237a4:
    mov esi, 1
a_1237a9:
    mov rdi, rax
a_1237ac:
    mov r12, rax
a_1237af:
    call a_118ef4
a_1237b4:
    mov edi, 0x40
a_1237b9:
    mov qword ptr [rip + d_18ab10], r12
a_1237c0:
    call a_11c085
a_1237c5:
    mov esi, 1
a_1237ca:
    mov rdi, rax
a_1237cd:
    mov r12, rax
a_1237d0:
    call a_118ef4
a_1237d5:
    mov edi, 0x40
a_1237da:
    mov qword ptr [rip + d_18ab08], r12
a_1237e1:
    call a_11c085
a_1237e6:
    mov esi, 1
a_1237eb:
    mov rdi, rax
a_1237ee:
    mov r12, rax
a_1237f1:
    call a_118ef4
a_1237f6:
    mov edi, 0x40
a_1237fb:
    mov qword ptr [rip + d_18ab00], r12
a_123802:
    call a_11c085
a_123807:
    mov esi, 1
a_12380c:
    mov rdi, rax
a_12380f:
    mov r12, rax
a_123812:
    call a_118ef4
a_123817:
    mov edi, 0x40
a_12381c:
    mov qword ptr [rip + d_18aaf8], r12
a_123823:
    call a_11c085
a_123828:
    mov esi, 1
a_12382d:
    mov rdi, rax
a_123830:
    mov r12, rax
a_123833:
    call a_118ef4
a_123838:
    mov edi, 0x40
a_12383d:
    mov qword ptr [rip + d_18aaf0], r12
a_123844:
    call a_11c085
a_123849:
    mov rdi, rax
a_12384c:
    mov r12, rax
a_12384f:
    call a_118ea8
a_123854:
    mov edi, 0x40
a_123859:
    mov qword ptr [rip + d_18aae8], r12
a_123860:
    call a_11c085
a_123865:
    mov rdi, rax
a_123868:
    mov r12, rax
a_12386b:
    call a_118ea8
a_123870:
    mov edi, 0x40
a_123875:
    mov qword ptr [rip + d_18aae0], r12
a_12387c:
    call a_11c085
a_123881:
    mov rdi, rax
a_123884:
    mov r12, rax
a_123887:
    call a_118ea8
a_12388c:
    mov edi, 0x40
a_123891:
    mov qword ptr [rip + d_18aad0], r12
a_123898:
    call a_11c085
a_12389d:
    mov rdi, rax
a_1238a0:
    mov r12, rax
a_1238a3:
    call a_118ea8
a_1238a8:
    mov edi, 0x40
a_1238ad:
    mov qword ptr [rip + d_18aac8], r12
a_1238b4:
    call a_11c085
a_1238b9:
    mov rdi, rax
a_1238bc:
    mov r12, rax
a_1238bf:
    call a_118ea8
a_1238c4:
    mov rsi, qword ptr [rip + d_18a9a0]
a_1238cb:
    lea rax, [rip + d_122f22]
a_1238d2:
    mov rdi, qword ptr [rip + d_18aba0]
a_1238d9:
    push rcx
a_1238da:
    mov r9d, 1
a_1238e0:
    push rax
a_1238e1:
    lea r8, [rip + d_18829a]
a_1238e8:
    lea rcx, [rip + d_1882b4]
a_1238ef:
    lea rdx, [rip + d_1882bd]
a_1238f6:
    mov qword ptr [rip + d_18aac0], r12
a_1238fd:
    lea r12, [rip + d_1882ef]
a_123904:
    call a_118dec
a_123909:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123910:
    mov rcx, r13
a_123913:
    mov rdi, qword ptr [rip + d_18ab98]
a_12391a:
    mov rdx, r12
a_12391d:
    lea rax, [rip + 0x17a8]
a_123924:
    mov r9d, 2
a_12392a:
    lea r8, [rip + d_1882cf]
a_123931:
    mov qword ptr [rsp], rax
a_123935:
    call a_118dec
a_12393a:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123941:
    mov rcx, r13
a_123944:
    mov rdi, qword ptr [rip + d_18ab90]
a_12394b:
    mov rdx, r12
a_12394e:
    lea rax, [rip + d_124578]
a_123955:
    mov r9d, 2
a_12395b:
    lea r8, [rip + d_188315]
a_123962:
    mov qword ptr [rsp], rax
a_123966:
    call a_118dec
a_12396b:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123972:
    mov rcx, r15
a_123975:
    mov rdi, qword ptr [rip + d_18ab88]
a_12397c:
    mov rdx, r14
a_12397f:
    lea rax, [rip + d_12431e]
a_123986:
    mov r9d, 2
a_12398c:
    lea r8, [rip + d_188315]
a_123993:
    mov qword ptr [rsp], rax
a_123997:
    call a_118dec
a_12399c:
    mov rsi, qword ptr [rip + d_18a9c0]
a_1239a3:
    mov rcx, r15
a_1239a6:
    mov rdi, qword ptr [rip + d_18ab80]
a_1239ad:
    mov rdx, r14
a_1239b0:
    lea rax, [rip + d_1254b6]
a_1239b7:
    mov r9d, 2
a_1239bd:
    lea r8, [rip + d_1882cf]
a_1239c4:
    mov qword ptr [rsp], rax
a_1239c8:
    lea r14, [rip + d_18819f]
a_1239cf:
    call a_118dec
a_1239d4:
    mov rsi, qword ptr [rip + d_18a9c0]
a_1239db:
    mov rcx, r13
a_1239de:
    mov rdi, qword ptr [rip + d_18ab78]
a_1239e5:
    mov rdx, r12
a_1239e8:
    lea rax, [rip + 0x7b5]
a_1239ef:
    mov r9d, 2
a_1239f5:
    lea r8, [rip + d_18835f]
a_1239fc:
    mov qword ptr [rsp], rax
a_123a00:
    lea r13, [rip + d_188226]
a_123a07:
    call a_118dec
a_123a0c:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123a13:
    lea rax, [rip - 0xd26]
a_123a1a:
    mov rdi, qword ptr [rip + d_18ab70]
a_123a21:
    mov r9d, 1
a_123a27:
    lea r8, [rip + d_188367]
a_123a2e:
    lea rcx, [rip + d_188374]
a_123a35:
    lea rdx, [rip + d_18837e]
a_123a3c:
    mov qword ptr [rsp], rax
a_123a40:
    lea r12, [rip + d_1854b3]
a_123a47:
    call a_118dec
a_123a4c:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123a53:
    mov rcx, r13
a_123a56:
    mov rdi, qword ptr [rip + d_18ab68]
a_123a5d:
    mov rdx, r12
a_123a60:
    lea rax, [rip - 0x845]
a_123a67:
    mov r9d, 1
a_123a6d:
    lea r8, [rip + d_188399]
a_123a74:
    mov qword ptr [rsp], rax
a_123a78:
    lea r15, [rip + d_1876b9]
a_123a7f:
    call a_118dec
a_123a84:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123a8b:
    xor r9d, r9d
a_123a8e:
    mov rdi, qword ptr [rip + d_18ab60]
a_123a95:
    mov rcx, r13
a_123a98:
    mov rdx, r12
a_123a9b:
    lea rax, [rip + 0xd9a]
a_123aa2:
    lea r8, [rip + d_1883ac]
a_123aa9:
    mov qword ptr [rsp], rax
a_123aad:
    lea r12, [rip + d_185585]
a_123ab4:
    call a_118dec
a_123ab9:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123ac0:
    lea rax, [rip + d_122fd8]
a_123ac7:
    mov rdi, qword ptr [rip + d_18ab58]
a_123ace:
    mov r9d, 4
a_123ad4:
    lea r8, [rip + d_1883b2]
a_123adb:
    lea rcx, [rip + d_1883bc]
a_123ae2:
    lea rdx, [rip + d_1883c4]
a_123ae9:
    mov qword ptr [rsp], rax
a_123aed:
    lea r13, [rip + d_1883ef]
a_123af4:
    call a_118dec
a_123af9:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123b00:
    mov rcx, r13
a_123b03:
    mov rdi, qword ptr [rip + d_18ab50]
a_123b0a:
    mov rdx, r12
a_123b0d:
    lea rax, [rip + d_124bde]
a_123b14:
    mov r9d, 2
a_123b1a:
    lea r8, [rip + d_1883e0]
a_123b21:
    mov qword ptr [rsp], rax
a_123b25:
    call a_118dec
a_123b2a:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123b31:
    mov rcx, r13
a_123b34:
    mov rdi, qword ptr [rip + d_18ab48]
a_123b3b:
    mov rdx, r12
a_123b3e:
    lea rax, [rip + d_124c68]
a_123b45:
    mov r9d, 2
a_123b4b:
    lea r8, [rip + d_188402]
a_123b52:
    mov qword ptr [rsp], rax
a_123b56:
    call a_118dec
a_123b5b:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123b62:
    mov rcx, r13
a_123b65:
    mov rdi, qword ptr [rip + d_18ab40]
a_123b6c:
    mov rdx, r12
a_123b6f:
    lea rax, [rip + d_124d0a]
a_123b76:
    mov r9d, 2
a_123b7c:
    lea r8, [rip + d_18840f]
a_123b83:
    mov qword ptr [rsp], rax
a_123b87:
    call a_118dec
a_123b8c:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123b93:
    mov rcx, r13
a_123b96:
    mov rdi, qword ptr [rip + d_18ab38]
a_123b9d:
    mov rdx, r12
a_123ba0:
    lea rax, [rip + d_124d7e]
a_123ba7:
    mov r9d, 2
a_123bad:
    lea r8, [rip + d_18841c]
a_123bb4:
    mov qword ptr [rsp], rax
a_123bb8:
    lea r13, [rip + d_1881a9]
a_123bbf:
    call a_118dec
a_123bc4:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123bcb:
    xor r9d, r9d
a_123bce:
    mov rdi, qword ptr [rip + d_18ab30]
a_123bd5:
    lea rax, [rip + 0xe22]
a_123bdc:
    lea r8, [rip + d_18842c]
a_123be3:
    lea rcx, [rip + d_18843e]
a_123bea:
    lea rdx, [rip + d_188452]
a_123bf1:
    mov qword ptr [rsp], rax
a_123bf5:
    call a_118dec
a_123bfa:
    mov rdx, qword ptr [rip + d_18a960]
a_123c01:
    xor r9d, r9d
a_123c04:
    mov rsi, qword ptr [rip + d_18a9b0]
a_123c0b:
    lea rax, [rip + d_123048]
a_123c12:
    mov rdi, qword ptr [rip + d_18ab28]
a_123c19:
    lea r8, [rip + d_188462]
a_123c20:
    lea rcx, [rip + d_188446]
a_123c27:
    mov qword ptr [rsp], rax
a_123c2b:
    call a_118dec
a_123c30:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123c37:
    mov rcx, r14
a_123c3a:
    mov rdi, qword ptr [rip + d_18ab20]
a_123c41:
    mov rdx, r13
a_123c44:
    lea rax, [rip + d_1234c8]
a_123c4b:
    mov r9d, 2
a_123c51:
    lea r8, [rip + d_1881de]
a_123c58:
    mov qword ptr [rsp], rax
a_123c5c:
    call a_118dec
a_123c61:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123c68:
    mov rcx, r14
a_123c6b:
    mov rdi, qword ptr [rip + d_18ab18]
a_123c72:
    mov rdx, r13
a_123c75:
    lea rax, [rip + d_123088]
a_123c7c:
    xor r9d, r9d
a_123c7f:
    lea r8, [rip + d_188469]
a_123c86:
    mov qword ptr [rsp], rax
a_123c8a:
    lea r14, [rip + d_188482]
a_123c91:
    call a_118dec
a_123c96:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123c9d:
    mov rcx, r14
a_123ca0:
    mov rdi, qword ptr [rip + d_18ab10]
a_123ca7:
    mov rdx, r13
a_123caa:
    lea rax, [rip + 0x18b9]
a_123cb1:
    mov r9d, 1
a_123cb7:
    lea r8, [rip + d_188473]
a_123cbe:
    mov qword ptr [rsp], rax
a_123cc2:
    call a_118dec
a_123cc7:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123cce:
    mov rdx, r15
a_123cd1:
    mov rdi, qword ptr [rip + d_18ab08]
a_123cd8:
    lea rax, [rip + 0x1119]
a_123cdf:
    mov r9d, 2
a_123ce5:
    lea r8, [rip + d_18848e]
a_123cec:
    lea rcx, [rip + d_188499]
a_123cf3:
    mov qword ptr [rsp], rax
a_123cf7:
    call a_118dec
a_123cfc:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123d03:
    lea rax, [rip + d_122e2a]
a_123d0a:
    mov rdi, qword ptr [rip + d_18ab00]
a_123d11:
    xor r9d, r9d
a_123d14:
    lea r8, [rip + d_1884aa]
a_123d1b:
    lea rcx, [rip + d_1884b9]
a_123d22:
    lea rdx, [rip + d_1859a2]
a_123d29:
    mov qword ptr [rsp], rax
a_123d2d:
    call a_118dec
a_123d32:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123d39:
    mov rcx, r14
a_123d3c:
    mov rdi, qword ptr [rip + d_18aaf8]
a_123d43:
    mov rdx, r13
a_123d46:
    lea rax, [rip + d_124492]
a_123d4d:
    mov r9d, 2
a_123d53:
    lea r8, [rip + d_18835f]
a_123d5a:
    mov qword ptr [rsp], rax
a_123d5e:
    call a_118dec
a_123d63:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123d6a:
    mov rcx, r14
a_123d6d:
    mov rdi, qword ptr [rip + d_18aaf0]
a_123d74:
    mov rdx, r13
a_123d77:
    lea rax, [rip + d_122ece]
a_123d7e:
    mov r9d, 1
a_123d84:
    lea r8, [rip + d_1884c5]
a_123d8b:
    mov qword ptr [rsp], rax
a_123d8f:
    call a_118dec
a_123d94:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123d9b:
    mov rdx, r12
a_123d9e:
    mov rdi, qword ptr [rip + d_18aae8]
a_123da5:
    lea rax, [rip - 0xfea]
a_123dac:
    mov r9d, 4
a_123db2:
    lea r8, [rip + d_1884d2]
a_123db9:
    lea rcx, [rip + d_187027]
a_123dc0:
    mov qword ptr [rsp], rax
a_123dc4:
    call a_118dec
a_123dc9:
    mov rsi, qword ptr [rip + d_18a9c0]
a_123dd0:
    mov r9d, 1
a_123dd6:
    mov rdi, qword ptr [rip + d_18aae0]
a_123ddd:
    lea r8, [rip + d_1884d7]
a_123de4:
    lea rcx, [rip + d_1884e1]
a_123deb:
    mov rdx, r15
a_123dee:
    lea rax, [rip + d_12441c]
a_123df5:
    mov qword ptr [rsp], rax
a_123df9:
    call a_118dec
a_123dfe:
    mov rsi, qword ptr [rip + d_18a848]
a_123e05:
    lea rdx, [rip + d_122cbe]
a_123e0c:
    mov rdi, qword ptr [rip + d_18aad0]
a_123e13:
    call a_118dd0
a_123e18:
    mov rsi, qword ptr [rip + d_18a838]
a_123e1f:
    lea rdx, [rip + d_122cd0]
a_123e26:
    mov rdi, qword ptr [rip + d_18aac8]
a_123e2d:
    call a_118dd0
a_123e32:
    mov rsi, qword ptr [rip + d_18a840]
a_123e39:
    lea rdx, [rip + d_122ce2]
a_123e40:
    mov rdi, qword ptr [rip + d_18aac0]
a_123e47:
    call a_118dd0
a_123e4c:
    call a_121624
a_123e51:
    call a_11dc64
a_123e56:
    call a_126286
a_123e5b:
    call a_125f50
a_123e60:
    call a_1142f6
a_123e65:
    mov byte ptr [rip + d_18aad9], 1
a_123e6c:
    add rsp, 0x18
a_123e70:
    pop r12
a_123e72:
    pop r13
a_123e74:
    pop r14
a_123e76:
    pop r15
a_123e78:
    ret
