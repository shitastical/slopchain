/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1216c0, "ax"
    .globl f_sysinfo_gold_hen_config_ini_patches
f_sysinfo_gold_hen_config_ini_patches:
    .globl a_1216c0
a_1216c0:
    endbr64
a_1216c4:
    push r15
a_1216c6:
    push r14
a_1216c8:
    push r13
a_1216ca:
    push r12
a_1216cc:
    push rbp
a_1216cd:
    push rbx
a_1216ce:
    push rcx
a_1216cf:
    lea rbx, [rip + d_187d1b]
a_1216d6:
    call a_117b89
a_1216db:
    mov rsi, rbx
a_1216de:
    lea r15, [rip + d_187da5]
a_1216e5:
    mov rdi, rax
a_1216e8:
    mov rbp, rax
a_1216eb:
    call a_117c39
a_1216f0:
    lea r13, [rip + d_187d43]
a_1216f7:
    lea rsi, [rip + d_187d39]
a_1216fe:
    test al, al
a_121700:
    .byte 0x0f, 0x85
    .long a_121a78 - . - 4
a_121706:
    lea r12, [rip + d_187306]
a_12170d:
    mov rdx, r15
a_121710:
    mov rcx, r12
a_121713:
    mov rdi, rbp
a_121716:
    call a_118046
a_12171b:
    mov rcx, r12
a_12171e:
    mov rdx, r15
a_121721:
    mov rsi, r13
a_121724:
    mov rdi, rbp
a_121727:
    call a_118046
a_12172c:
    lea r13, [rip + d_1851e9]
a_121733:
    mov rcx, r12
a_121736:
    mov rdi, rbp
a_121739:
    lea rdx, [rip + d_187d4d]
a_121740:
    lea rsi, [rip + d_187d59]
a_121747:
    lea r14, [rip + d_187cc8]
a_12174e:
    call a_118046
a_121753:
    mov rcx, r12
a_121756:
    mov rsi, r13
a_121759:
    mov rdi, rbp
a_12175c:
    lea rdx, [rip + d_187d64]
a_121763:
    call a_118046
a_121768:
    mov rcx, r14
a_12176b:
    mov rsi, r13
a_12176e:
    mov rdi, rbp
a_121771:
    lea rdx, [rip + d_187d71]
a_121778:
    call a_118046
a_12177d:
    mov rcx, r14
a_121780:
    mov rsi, r13
a_121783:
    mov rdi, rbp
a_121786:
    lea rdx, [rip + d_187d7e]
a_12178d:
    call a_118046
a_121792:
    mov rcx, r14
a_121795:
    mov rsi, r13
a_121798:
    mov rdi, rbp
a_12179b:
    lea rdx, [rip + d_187d89]
a_1217a2:
    call a_118046
a_1217a7:
    lea r9, [rip + d_187f37]
a_1217ae:
    mov rcx, r12
a_1217b1:
    mov rdx, r9
a_1217b4:
    mov rsi, r13
a_1217b7:
    mov rdi, rbp
a_1217ba:
    call a_118046
a_1217bf:
    lea r8, [rip + d_187f52]
a_1217c6:
    mov rcx, r14
a_1217c9:
    mov rdx, r8
a_1217cc:
    mov rsi, r13
a_1217cf:
    mov rdi, rbp
a_1217d2:
    lea r13, [rip + d_187dad]
a_1217d9:
    call a_118046
a_1217de:
    mov rcx, r12
a_1217e1:
    mov rsi, r13
a_1217e4:
    mov rdi, rbp
a_1217e7:
    lea rdx, [rip + d_187da1]
a_1217ee:
    call a_118046
a_1217f3:
    mov rcx, r12
a_1217f6:
    mov rsi, r13
a_1217f9:
    mov rdi, rbp
a_1217fc:
    lea rdx, [rip + d_187db9]
a_121803:
    call a_118046
a_121808:
    mov rcx, r12
a_12180b:
    mov rsi, r13
a_12180e:
    mov rdi, rbp
a_121811:
    lea rdx, [rip + d_187dc5]
a_121818:
    call a_118046
a_12181d:
    mov rcx, r14
a_121820:
    mov rsi, r13
a_121823:
    mov rdi, rbp
a_121826:
    lea rdx, [rip + d_187dd6]
a_12182d:
    call a_118046
a_121832:
    mov rcx, r14
a_121835:
    mov rsi, r13
a_121838:
    mov rdi, rbp
a_12183b:
    lea rdx, [rip + d_187df1]
a_121842:
    call a_118046
a_121847:
    mov rcx, r14
a_12184a:
    mov rsi, r13
a_12184d:
    mov rdi, rbp
a_121850:
    lea rdx, [rip + d_187e0d]
a_121857:
    call a_118046
a_12185c:
    mov rcx, r14
a_12185f:
    mov rsi, r13
a_121862:
    mov rdi, rbp
a_121865:
    lea rdx, [rip + d_187e28]
a_12186c:
    call a_118046
a_121871:
    mov rcx, r14
a_121874:
    mov rsi, r13
a_121877:
    mov rdi, rbp
a_12187a:
    lea rdx, [rip + d_187e47]
a_121881:
    call a_118046
a_121886:
    mov rcx, r14
a_121889:
    mov rsi, r13
a_12188c:
    mov rdi, rbp
a_12188f:
    lea rdx, [rip + d_187e61]
a_121896:
    call a_118046
a_12189b:
    mov rcx, r14
a_12189e:
    mov rsi, r13
a_1218a1:
    mov rdi, rbp
a_1218a4:
    lea rdx, [rip + d_187e7b]
a_1218ab:
    call a_118046
a_1218b0:
    mov rcx, r14
a_1218b3:
    mov rsi, r13
a_1218b6:
    mov rdi, rbp
a_1218b9:
    lea rdx, [rip + d_187e99]
a_1218c0:
    call a_118046
a_1218c5:
    mov rcx, r12
a_1218c8:
    mov rsi, r13
a_1218cb:
    mov rdi, rbp
a_1218ce:
    lea rdx, [rip + d_187eb5]
a_1218d5:
    call a_118046
a_1218da:
    mov rcx, r12
a_1218dd:
    mov rsi, r13
a_1218e0:
    mov rdi, rbp
a_1218e3:
    lea rdx, [rip + d_187ec5]
a_1218ea:
    call a_118046
a_1218ef:
    mov rcx, r12
a_1218f2:
    mov rsi, r13
a_1218f5:
    mov rdi, rbp
a_1218f8:
    lea rdx, [rip + d_187ed3]
a_1218ff:
    call a_118046
a_121904:
    mov rcx, r14
a_121907:
    mov rsi, r13
a_12190a:
    mov rdi, rbp
a_12190d:
    lea r13, [rip + d_187f0c]
a_121914:
    lea rdx, [rip + d_187ee5]
a_12191b:
    call a_118046
a_121920:
    mov rcx, r12
a_121923:
    mov rsi, r13
a_121926:
    mov rdi, rbp
a_121929:
    lea rdx, [rip + d_187ef7]
a_121930:
    call a_118046
a_121935:
    mov rcx, r12
a_121938:
    mov rsi, r13
a_12193b:
    mov rdi, rbp
a_12193e:
    lea rdx, [rip + d_187f19]
a_121945:
    call a_118046
a_12194a:
    mov rcx, r12
a_12194d:
    mov rsi, r13
a_121950:
    mov rdi, rbp
a_121953:
    lea rdx, [rip + d_187f2c]
a_12195a:
    call a_118046
a_12195f:
    mov rcx, r14
a_121962:
    mov rsi, r13
a_121965:
    mov rdi, rbp
a_121968:
    lea rdx, [rip + d_187f47]
a_12196f:
    call a_118046
a_121974:
    mov rcx, r12
a_121977:
    mov rsi, r13
a_12197a:
    mov rdi, rbp
a_12197d:
    lea rdx, [rip + d_187f65]
a_121984:
    call a_118046
a_121989:
    lea r9, [rip + d_187f37]
a_121990:
    mov rcx, r12
a_121993:
    mov rdx, r9
a_121996:
    mov rsi, r13
a_121999:
    mov rdi, rbp
a_12199c:
    call a_118046
a_1219a1:
    lea r8, [rip + d_187f52]
a_1219a8:
    mov rcx, r12
a_1219ab:
    mov rdx, r8
a_1219ae:
    mov rsi, r13
a_1219b1:
    mov rdi, rbp
a_1219b4:
    lea r13, [rip + d_187fb7]
a_1219bb:
    call a_118046
a_1219c0:
    mov rcx, r12
a_1219c3:
    mov rdx, r15
a_1219c6:
    mov rsi, r13
a_1219c9:
    mov rdi, rbp
a_1219cc:
    call a_118046
a_1219d1:
    mov rcx, r12
a_1219d4:
    mov rsi, r13
a_1219d7:
    mov rdi, rbp
a_1219da:
    lea rdx, [rip + d_187f40]
a_1219e1:
    call a_118046
a_1219e6:
    mov rcx, r12
a_1219e9:
    mov rsi, r13
a_1219ec:
    mov rdi, rbp
a_1219ef:
    lea rdx, [rip + d_187f75]
a_1219f6:
    call a_118046
a_1219fb:
    mov rcx, r12
a_1219fe:
    mov rsi, r13
a_121a01:
    mov rdi, rbp
a_121a04:
    lea rdx, [rip + d_187f8c]
a_121a0b:
    call a_118046
a_121a10:
    mov rcx, r12
a_121a13:
    mov rsi, r13
a_121a16:
    mov rdi, rbp
a_121a19:
    lea rdx, [rip + d_187f99]
a_121a20:
    call a_118046
a_121a25:
    mov rcx, r12
a_121a28:
    mov rsi, r13
a_121a2b:
    mov rdi, rbp
a_121a2e:
    lea rdx, [rip + d_187fa6]
a_121a35:
    call a_118046
a_121a3a:
    mov rcx, r12
a_121a3d:
    mov rdx, r15
a_121a40:
    mov rdi, rbp
a_121a43:
    lea rsi, [rip + d_187fb3]
a_121a4a:
    call a_118046
a_121a4f:
    mov rdi, rbp
a_121a52:
    mov rcx, r12
a_121a55:
    lea rdx, [rip + d_187f1e]
a_121a5c:
    lea rsi, [rip + d_187fc5]
a_121a63:
    call a_118046
a_121a68:
    mov rsi, rbx
a_121a6b:
    mov rdi, rbp
a_121a6e:
    call a_117f4c
a_121a73:
    .byte 0xe9
    .long a_121ee5 - . - 4
a_121a78:
    lea rcx, [rip + d_18aa48]
a_121a7f:
    mov rdx, r15
a_121a82:
    mov rdi, rbp
a_121a85:
    lea r12, [rip + d_1851e9]
a_121a8c:
    call a_11815a
a_121a91:
    mov rsi, r13
a_121a94:
    lea rcx, [rip + d_18aa49]
a_121a9b:
    mov rdx, r15
a_121a9e:
    mov rdi, rbp
a_121aa1:
    call a_11815a
a_121aa6:
    lea rcx, [rip + d_18aa4a]
a_121aad:
    lea rdx, [rip + d_187d4d]
a_121ab4:
    lea rsi, [rip + d_187d59]
a_121abb:
    mov rdi, rbp
a_121abe:
    call a_11815a
a_121ac3:
    mov rsi, r12
a_121ac6:
    lea rcx, [rip + d_18aa4c]
a_121acd:
    lea rdx, [rip + d_187d64]
a_121ad4:
    mov rdi, rbp
a_121ad7:
    call a_118137
a_121adc:
    mov rsi, r12
a_121adf:
    lea rcx, [rip + d_18aa50]
a_121ae6:
    lea rdx, [rip + d_187d71]
a_121aed:
    mov rdi, rbp
a_121af0:
    call a_11815a
a_121af5:
    mov rsi, r12
a_121af8:
    lea rcx, [rip + d_18aa54]
a_121aff:
    lea rdx, [rip + d_187d7e]
a_121b06:
    mov rdi, rbp
a_121b09:
    call a_118137
a_121b0e:
    lea r14, [rip + d_187f37]
a_121b15:
    mov rsi, r12
a_121b18:
    lea rcx, [rip + d_18aa58]
a_121b1f:
    lea rdx, [rip + d_187d89]
a_121b26:
    mov rdi, rbp
a_121b29:
    lea r13, [rip + d_187f52]
a_121b30:
    call a_11815a
a_121b35:
    mov rsi, r12
a_121b38:
    lea rcx, [rip + d_18aa5c]
a_121b3f:
    mov rdx, r14
a_121b42:
    mov rdi, rbp
a_121b45:
    call a_118137
a_121b4a:
    mov rsi, r12
a_121b4d:
    lea rcx, [rip + d_18aa60]
a_121b54:
    mov rdx, r13
a_121b57:
    mov rdi, rbp
a_121b5a:
    call a_118137
a_121b5f:
    mov rsi, r12
a_121b62:
    lea rcx, [rip + d_18aa64]
a_121b69:
    lea r12, [rip + d_187dad]
a_121b70:
    lea rdx, [rip + d_187fcb]
a_121b77:
    mov rdi, rbp
a_121b7a:
    call a_11815a
a_121b7f:
    mov rsi, r12
a_121b82:
    lea rcx, [rip + d_18aa65]
a_121b89:
    lea rdx, [rip + d_187da1]
a_121b90:
    mov rdi, rbp
a_121b93:
    call a_11815a
a_121b98:
    mov rsi, r12
a_121b9b:
    lea rcx, [rip + d_18aa66]
a_121ba2:
    lea rdx, [rip + d_187db9]
a_121ba9:
    mov rdi, rbp
a_121bac:
    call a_11815a
a_121bb1:
    mov rsi, r12
a_121bb4:
    lea rcx, [rip + d_18aa67]
a_121bbb:
    lea rdx, [rip + d_187dc5]
a_121bc2:
    mov rdi, rbp
a_121bc5:
    call a_11815a
a_121bca:
    mov rsi, r12
a_121bcd:
    lea rcx, [rip + d_18aa68]
a_121bd4:
    lea rdx, [rip + d_187dd6]
a_121bdb:
    mov rdi, rbp
a_121bde:
    call a_11815a
a_121be3:
    mov rsi, r12
a_121be6:
    lea rcx, [rip + d_18aa69]
a_121bed:
    lea rdx, [rip + d_187df1]
a_121bf4:
    mov rdi, rbp
a_121bf7:
    call a_11815a
a_121bfc:
    mov rsi, r12
a_121bff:
    lea rcx, [rip + d_18aa6a]
a_121c06:
    lea rdx, [rip + d_187e0d]
a_121c0d:
    mov rdi, rbp
a_121c10:
    call a_11815a
a_121c15:
    mov rsi, r12
a_121c18:
    lea rcx, [rip + d_18aa6b]
a_121c1f:
    lea rdx, [rip + d_187e28]
a_121c26:
    mov rdi, rbp
a_121c29:
    call a_11815a
a_121c2e:
    mov rsi, r12
a_121c31:
    lea rcx, [rip + d_18aa6c]
a_121c38:
    lea rdx, [rip + d_187e47]
a_121c3f:
    mov rdi, rbp
a_121c42:
    call a_11815a
a_121c47:
    mov rsi, r12
a_121c4a:
    lea rcx, [rip + d_18aa6d]
a_121c51:
    lea rdx, [rip + d_187e61]
a_121c58:
    mov rdi, rbp
a_121c5b:
    call a_11815a
a_121c60:
    mov rsi, r12
a_121c63:
    lea rcx, [rip + d_18aa6e]
a_121c6a:
    lea rdx, [rip + d_187e7b]
a_121c71:
    mov rdi, rbp
a_121c74:
    call a_11815a
a_121c79:
    mov rsi, r12
a_121c7c:
    lea rcx, [rip + d_18aa6f]
a_121c83:
    lea rdx, [rip + d_187e99]
a_121c8a:
    mov rdi, rbp
a_121c8d:
    call a_11815a
a_121c92:
    mov rsi, r12
a_121c95:
    lea rcx, [rip + d_18aa70]
a_121c9c:
    lea rdx, [rip + d_187eb5]
a_121ca3:
    mov rdi, rbp
a_121ca6:
    call a_118137
a_121cab:
    mov rsi, r12
a_121cae:
    lea rcx, [rip + d_18aa74]
a_121cb5:
    lea rdx, [rip + d_187ec5]
a_121cbc:
    mov rdi, rbp
a_121cbf:
    call a_118137
a_121cc4:
    mov rsi, r12
a_121cc7:
    lea rcx, [rip + d_18aa78]
a_121cce:
    lea rdx, [rip + d_187ed3]
a_121cd5:
    mov rdi, rbp
a_121cd8:
    call a_11815a
a_121cdd:
    mov rsi, r12
a_121ce0:
    lea rcx, [rip + d_18aa7c]
a_121ce7:
    lea r12, [rip + d_187f0c]
a_121cee:
    lea rdx, [rip + d_187ee5]
a_121cf5:
    mov rdi, rbp
a_121cf8:
    call a_118137
a_121cfd:
    mov rsi, r12
a_121d00:
    lea rcx, [rip + d_18aa80]
a_121d07:
    lea rdx, [rip + d_187ef7]
a_121d0e:
    mov rdi, rbp
a_121d11:
    call a_11815a
a_121d16:
    mov rsi, r12
a_121d19:
    lea rcx, [rip + d_18aa81]
a_121d20:
    lea rdx, [rip + d_187f19]
a_121d27:
    mov rdi, rbp
a_121d2a:
    call a_11815a
a_121d2f:
    mov rsi, r12
a_121d32:
    lea rcx, [rip + d_18aa84]
a_121d39:
    lea rdx, [rip + d_187f2c]
a_121d40:
    mov rdi, rbp
a_121d43:
    call a_118137
a_121d48:
    mov rsi, r12
a_121d4b:
    lea rcx, [rip + d_18aa88]
a_121d52:
    lea rdx, [rip + d_187f47]
a_121d59:
    mov rdi, rbp
a_121d5c:
    call a_118137
a_121d61:
    mov rsi, r12
a_121d64:
    lea rcx, [rip + d_18aa8c]
a_121d6b:
    lea rdx, [rip + d_187f65]
a_121d72:
    mov rdi, rbp
a_121d75:
    call a_11815a
a_121d7a:
    mov rsi, r12
a_121d7d:
    lea rcx, [rip + d_18aa90]
a_121d84:
    mov rdx, r14
a_121d87:
    mov rdi, rbp
a_121d8a:
    call a_118137
a_121d8f:
    mov rsi, r12
a_121d92:
    lea rcx, [rip + d_18aa94]
a_121d99:
    lea r12, [rip + d_187fb7]
a_121da0:
    mov rdx, r13
a_121da3:
    mov rdi, rbp
a_121da6:
    call a_118137
a_121dab:
    mov rsi, r12
a_121dae:
    lea rcx, [rip + d_18aa98]
a_121db5:
    mov rdx, r15
a_121db8:
    mov rdi, rbp
a_121dbb:
    call a_118137
a_121dc0:
    mov rsi, r12
a_121dc3:
    lea rcx, [rip + d_18aaa0]
a_121dca:
    lea rdx, [rip + d_187fdd]
a_121dd1:
    mov rdi, rbp
a_121dd4:
    call a_118137
a_121dd9:
    mov rsi, r12
a_121ddc:
    lea rcx, [rip + d_18aa9c]
a_121de3:
    lea rdx, [rip + d_187f75]
a_121dea:
    mov rdi, rbp
a_121ded:
    call a_11815a
a_121df2:
    mov rsi, r12
a_121df5:
    lea rcx, [rip + d_18aa9d]
a_121dfc:
    lea rdx, [rip + d_187f8c]
a_121e03:
    mov rdi, rbp
a_121e06:
    call a_11815a
a_121e0b:
    mov rsi, r12
a_121e0e:
    lea rcx, [rip + d_18aa9e]
a_121e15:
    lea rdx, [rip + d_187f99]
a_121e1c:
    mov rdi, rbp
a_121e1f:
    call a_11815a
a_121e24:
    mov rsi, r12
a_121e27:
    lea rcx, [rip + d_18aaa4]
a_121e2e:
    lea rdx, [rip + d_187fa6]
a_121e35:
    mov rdi, rbp
a_121e38:
    call a_11815a
a_121e3d:
    lea rcx, [rip + d_18aaa5]
a_121e44:
    mov rdx, r15
a_121e47:
    lea rsi, [rip + d_187fb3]
a_121e4e:
    mov rdi, rbp
a_121e51:
    call a_11815a
a_121e56:
    lea r12, [rip + d_187ff9]
a_121e5d:
    lea rcx, [rip + d_18aaa6]
a_121e64:
    lea rdx, [rip + d_187f1e]
a_121e6b:
    lea rsi, [rip + d_187fc5]
a_121e72:
    mov rdi, rbp
a_121e75:
    call a_11815a
a_121e7a:
    mov rsi, r12
a_121e7d:
    lea rcx, [rip + d_18aaa7]
a_121e84:
    lea rdx, [rip + d_187fe8]
a_121e8b:
    mov rdi, rbp
a_121e8e:
    call a_11815a
a_121e93:
    mov rsi, r12
a_121e96:
    lea rcx, [rip + d_18aaa8]
a_121e9d:
    lea rdx, [rip + d_187fff]
a_121ea4:
    mov rdi, rbp
a_121ea7:
    lea r12, [rip + d_188025]
a_121eae:
    call a_11815a
a_121eb3:
    lea rcx, [rip + d_18aaa9]
a_121eba:
    lea rdx, [rip + d_188011]
a_121ec1:
    mov rsi, r12
a_121ec4:
    mov rdi, rbp
a_121ec7:
    call a_11815a
a_121ecc:
    lea rcx, [rip + d_18aaac]
a_121ed3:
    lea rdx, [rip + d_18802f]
a_121eda:
    mov rsi, r12
a_121edd:
    mov rdi, rbp
a_121ee0:
    call a_118137
a_121ee5:
    mov rdi, rbp
a_121ee8:
    call a_117bb9
a_121eed:
    pop rdx
a_121eee:
    mov al, 1
a_121ef0:
    pop rbx
a_121ef1:
    pop rbp
a_121ef2:
    pop r12
a_121ef4:
    pop r13
a_121ef6:
    pop r14
a_121ef8:
    pop r15
a_121efa:
    ret
