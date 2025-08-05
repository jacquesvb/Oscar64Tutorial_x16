; Compiled with 1.32.263.0
--------------------------------------------------------------------
startup: ; startup
0801 : 0b __ __ INV
0802 : 08 __ __ PHP
0803 : 0a __ __ ASL
0804 : 00 __ __ BRK
0805 : 9e __ __ INV
0806 : 32 __ __ INV
0807 : 30 36 __ BMI $083f ; (startup + 62)
0809 : 31 00 __ AND ($00),y 
080b : 00 __ __ BRK
080c : 00 __ __ BRK
080d : ba __ __ TSX
080e : 8e fe 15 STX $15fe ; (spentry + 0)
0811 : a2 1b __ LDX #$1b
0813 : a0 2d __ LDY #$2d
0815 : a9 00 __ LDA #$00
0817 : 85 39 __ STA IP + 0 
0819 : 86 3a __ STX IP + 1 
081b : e0 1b __ CPX #$1b
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 39 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 39 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 2d __ CPY #$2d
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 aa __ LDA #$aa
083d : 85 43 __ STA SP + 0 
083f : a9 9e __ LDA #$9e
0841 : 85 44 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.s1000 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA $13 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA $16 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
.s1000:
0880 : 38 __ __ SEC
0881 : a5 43 __ LDA SP + 0 
0883 : e9 04 __ SBC #$04
0885 : 85 43 __ STA SP + 0 
0887 : b0 02 __ BCS $088b ; (main.s0 + 0)
0889 : c6 44 __ DEC SP + 1 
.s0:
088b : a9 03 __ LDA #$03
088d : 20 b0 08 JSR $08b0 ; (iocharmap.s0 + 0)
0890 : a9 00 __ LDA #$00
0892 : a0 02 __ LDY #$02
0894 : 91 43 __ STA (SP + 0),y 
0896 : a9 16 __ LDA #$16
0898 : c8 __ __ INY
0899 : 91 43 __ STA (SP + 0),y 
089b : 20 cf 08 JSR $08cf ; (printf.s0 + 0)
089e : a9 00 __ LDA #$00
08a0 : 85 3b __ STA ACCU + 0 
08a2 : 85 3c __ STA ACCU + 1 
.s1001:
08a4 : 18 __ __ CLC
08a5 : a5 43 __ LDA SP + 0 
08a7 : 69 04 __ ADC #$04
08a9 : 85 43 __ STA SP + 0 
08ab : 90 02 __ BCC $08af ; (main.s1001 + 11)
08ad : e6 44 __ INC SP + 1 
08af : 60 __ __ RTS
--------------------------------------------------------------------
iocharmap: ; iocharmap(enum IOCharMap)->void
.s0:
08b0 : 8d ff 15 STA $15ff ; (giocharmap + 0)
08b3 : c9 02 __ CMP #$02
08b5 : d0 0a __ BNE $08c1 ; (iocharmap.s2 + 0)
.s1:
08b7 : a9 8e __ LDA #$8e
08b9 : 85 47 __ STA T0 + 0 
08bb : a5 47 __ LDA T0 + 0 
08bd : 20 d2 ff JSR $ffd2 
.s1001:
08c0 : 60 __ __ RTS
.s2:
08c1 : c9 03 __ CMP #$03
08c3 : d0 fb __ BNE $08c0 ; (iocharmap.s1001 + 0)
.s5:
08c5 : a9 0e __ LDA #$0e
08c7 : 85 47 __ STA T0 + 0 
08c9 : a5 47 __ LDA T0 + 0 
08cb : 20 d2 ff JSR $ffd2 
08ce : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
.s0:
08cf : a9 01 __ LDA #$01
08d1 : 8d ff 9e STA $9eff ; (sstack + 7)
08d4 : a9 ac __ LDA #$ac
08d6 : 8d f9 9e STA $9ef9 ; (sstack + 1)
08d9 : a9 9e __ LDA #$9e
08db : 8d fa 9e STA $9efa ; (sstack + 2)
08de : a0 02 __ LDY #$02
08e0 : b1 43 __ LDA (SP + 0),y 
08e2 : 8d fb 9e STA $9efb ; (sstack + 3)
08e5 : c8 __ __ INY
08e6 : b1 43 __ LDA (SP + 0),y 
08e8 : 8d fc 9e STA $9efc ; (sstack + 4)
08eb : 18 __ __ CLC
08ec : a5 43 __ LDA SP + 0 
08ee : 69 04 __ ADC #$04
08f0 : 8d fd 9e STA $9efd ; (sstack + 5)
08f3 : a5 44 __ LDA SP + 1 
08f5 : 69 00 __ ADC #$00
08f7 : 8d fe 9e STA $9efe ; (sstack + 6)
08fa : 4c fd 08 JMP $08fd ; (sformat.s0 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
.s0:
08fd : ad fb 9e LDA $9efb ; (sstack + 3)
0900 : 85 5f __ STA T3 + 0 
0902 : a9 00 __ LDA #$00
0904 : 85 5d __ STA T2 + 0 
0906 : ad fc 9e LDA $9efc ; (sstack + 4)
0909 : 85 60 __ STA T3 + 1 
090b : ad f9 9e LDA $9ef9 ; (sstack + 1)
090e : 85 61 __ STA T4 + 0 
0910 : ad fa 9e LDA $9efa ; (sstack + 2)
0913 : 85 62 __ STA T4 + 1 
.l1:
0915 : a0 00 __ LDY #$00
0917 : b1 5f __ LDA (T3 + 0),y 
0919 : d0 2c __ BNE $0947 ; (sformat.s2 + 0)
.s3:
091b : a4 5d __ LDY T2 + 0 
091d : 91 61 __ STA (T4 + 0),y 
091f : 98 __ __ TYA
0920 : f0 1e __ BEQ $0940 ; (sformat.s1007 + 0)
.s92:
0922 : ad ff 9e LDA $9eff ; (sstack + 7)
0925 : d0 0e __ BNE $0935 ; (sformat.s94 + 0)
.s95:
0927 : 98 __ __ TYA
0928 : 18 __ __ CLC
0929 : 65 61 __ ADC T4 + 0 
092b : aa __ __ TAX
092c : a5 62 __ LDA T4 + 1 
092e : 69 00 __ ADC #$00
.s1001:
0930 : 86 3b __ STX ACCU + 0 ; (buff + 1)
0932 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0934 : 60 __ __ RTS
.s94:
0935 : a5 61 __ LDA T4 + 0 
0937 : 85 2e __ STA P1 
0939 : a5 62 __ LDA T4 + 1 
093b : 85 2f __ STA P2 
093d : 20 5b 0d JSR $0d5b ; (puts.l1 + 0)
.s1007:
0940 : a5 62 __ LDA T4 + 1 
0942 : a6 61 __ LDX T4 + 0 
0944 : 4c 30 09 JMP $0930 ; (sformat.s1001 + 0)
.s2:
0947 : c9 25 __ CMP #$25
0949 : f0 3e __ BEQ $0989 ; (sformat.s4 + 0)
.s5:
094b : a4 5d __ LDY T2 + 0 
094d : 91 61 __ STA (T4 + 0),y 
094f : e6 5f __ INC T3 + 0 
0951 : d0 02 __ BNE $0955 ; (sformat.s1040 + 0)
.s1039:
0953 : e6 60 __ INC T3 + 1 
.s1040:
0955 : c8 __ __ INY
0956 : 84 5d __ STY T2 + 0 
0958 : 98 __ __ TYA
0959 : c0 28 __ CPY #$28
095b : 90 b8 __ BCC $0915 ; (sformat.l1 + 0)
.s89:
095d : 85 47 __ STA T0 + 0 
095f : a9 00 __ LDA #$00
0961 : 85 5d __ STA T2 + 0 
0963 : ad ff 9e LDA $9eff ; (sstack + 7)
0966 : f0 14 __ BEQ $097c ; (sformat.s91 + 0)
.s90:
0968 : a5 61 __ LDA T4 + 0 
096a : 85 2e __ STA P1 
096c : a5 62 __ LDA T4 + 1 
096e : 85 2f __ STA P2 
0970 : a9 00 __ LDA #$00
0972 : a4 47 __ LDY T0 + 0 
0974 : 91 2e __ STA (P1),y 
0976 : 20 5b 0d JSR $0d5b ; (puts.l1 + 0)
0979 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s91:
097c : 18 __ __ CLC
097d : a5 61 __ LDA T4 + 0 
097f : 65 47 __ ADC T0 + 0 
0981 : 85 61 __ STA T4 + 0 
0983 : 90 90 __ BCC $0915 ; (sformat.l1 + 0)
.s1042:
0985 : e6 62 __ INC T4 + 1 
0987 : b0 8c __ BCS $0915 ; (sformat.l1 + 0)
.s4:
0989 : a5 5d __ LDA T2 + 0 
098b : f0 27 __ BEQ $09b4 ; (sformat.s7 + 0)
.s6:
098d : 84 5d __ STY T2 + 0 
098f : 85 47 __ STA T0 + 0 
0991 : ad ff 9e LDA $9eff ; (sstack + 7)
0994 : f0 13 __ BEQ $09a9 ; (sformat.s9 + 0)
.s8:
0996 : a5 61 __ LDA T4 + 0 
0998 : 85 2e __ STA P1 
099a : a5 62 __ LDA T4 + 1 
099c : 85 2f __ STA P2 
099e : 98 __ __ TYA
099f : a4 47 __ LDY T0 + 0 
09a1 : 91 2e __ STA (P1),y 
09a3 : 20 5b 0d JSR $0d5b ; (puts.l1 + 0)
09a6 : 4c b4 09 JMP $09b4 ; (sformat.s7 + 0)
.s9:
09a9 : 18 __ __ CLC
09aa : a5 61 __ LDA T4 + 0 
09ac : 65 47 __ ADC T0 + 0 
09ae : 85 61 __ STA T4 + 0 
09b0 : 90 02 __ BCC $09b4 ; (sformat.s7 + 0)
.s1037:
09b2 : e6 62 __ INC T4 + 1 
.s7:
09b4 : a9 00 __ LDA #$00
09b6 : 8d e3 9e STA $9ee3 ; (si + 5)
09b9 : 8d e4 9e STA $9ee4 ; (si + 6)
09bc : 8d e5 9e STA $9ee5 ; (si + 7)
09bf : 8d e6 9e STA $9ee6 ; (si + 8)
09c2 : a9 0a __ LDA #$0a
09c4 : 8d e2 9e STA $9ee2 ; (si + 4)
09c7 : a0 01 __ LDY #$01
09c9 : b1 5f __ LDA (T3 + 0),y 
09cb : a2 20 __ LDX #$20
09cd : 8e de 9e STX $9ede ; (si + 0)
09d0 : a2 00 __ LDX #$00
09d2 : 8e df 9e STX $9edf ; (si + 1)
09d5 : ca __ __ DEX
09d6 : 8e e0 9e STX $9ee0 ; (si + 2)
09d9 : aa __ __ TAX
09da : a9 02 __ LDA #$02
09dc : d0 07 __ BNE $09e5 ; (sformat.l10 + 0)
.s392:
09de : a0 00 __ LDY #$00
09e0 : b1 5f __ LDA (T3 + 0),y 
09e2 : aa __ __ TAX
09e3 : a9 01 __ LDA #$01
.l10:
09e5 : 18 __ __ CLC
09e6 : 65 5f __ ADC T3 + 0 
09e8 : 85 5f __ STA T3 + 0 
09ea : 90 02 __ BCC $09ee ; (sformat.s1026 + 0)
.s1025:
09ec : e6 60 __ INC T3 + 1 
.s1026:
09ee : 8a __ __ TXA
09ef : e0 2b __ CPX #$2b
09f1 : d0 07 __ BNE $09fa ; (sformat.s13 + 0)
.s12:
09f3 : a9 01 __ LDA #$01
09f5 : 8d e4 9e STA $9ee4 ; (si + 6)
09f8 : d0 e4 __ BNE $09de ; (sformat.s392 + 0)
.s13:
09fa : c9 30 __ CMP #$30
09fc : d0 06 __ BNE $0a04 ; (sformat.s15 + 0)
.s14:
09fe : 8d de 9e STA $9ede ; (si + 0)
0a01 : 4c de 09 JMP $09de ; (sformat.s392 + 0)
.s15:
0a04 : c9 23 __ CMP #$23
0a06 : d0 07 __ BNE $0a0f ; (sformat.s17 + 0)
.s16:
0a08 : a9 01 __ LDA #$01
0a0a : 8d e6 9e STA $9ee6 ; (si + 8)
0a0d : d0 cf __ BNE $09de ; (sformat.s392 + 0)
.s17:
0a0f : c9 2d __ CMP #$2d
0a11 : d0 07 __ BNE $0a1a ; (sformat.s11 + 0)
.s18:
0a13 : a9 01 __ LDA #$01
0a15 : 8d e5 9e STA $9ee5 ; (si + 7)
0a18 : d0 c4 __ BNE $09de ; (sformat.s392 + 0)
.s11:
0a1a : 85 63 __ STA T5 + 0 
0a1c : c9 30 __ CMP #$30
0a1e : 90 3c __ BCC $0a5c ; (sformat.s20 + 0)
.s21:
0a20 : c9 3a __ CMP #$3a
0a22 : b0 38 __ BCS $0a5c ; (sformat.s20 + 0)
.s19:
0a24 : a9 00 __ LDA #$00
0a26 : 85 5b __ STA T1 + 0 
.l23:
0a28 : a5 5b __ LDA T1 + 0 
0a2a : 0a __ __ ASL
0a2b : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a2d : a9 00 __ LDA #$00
0a2f : 2a __ __ ROL
0a30 : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a32 : 2a __ __ ROL
0a33 : aa __ __ TAX
0a34 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a36 : 65 5b __ ADC T1 + 0 
0a38 : 0a __ __ ASL
0a39 : 18 __ __ CLC
0a3a : 65 63 __ ADC T5 + 0 
0a3c : 38 __ __ SEC
0a3d : e9 30 __ SBC #$30
0a3f : 85 5b __ STA T1 + 0 
0a41 : a0 00 __ LDY #$00
0a43 : b1 5f __ LDA (T3 + 0),y 
0a45 : 85 63 __ STA T5 + 0 
0a47 : e6 5f __ INC T3 + 0 
0a49 : d0 02 __ BNE $0a4d ; (sformat.s1036 + 0)
.s1035:
0a4b : e6 60 __ INC T3 + 1 
.s1036:
0a4d : c9 30 __ CMP #$30
0a4f : 90 04 __ BCC $0a55 ; (sformat.s1023 + 0)
.s25:
0a51 : c9 3a __ CMP #$3a
0a53 : 90 d3 __ BCC $0a28 ; (sformat.l23 + 0)
.s1023:
0a55 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0a57 : a6 5b __ LDX T1 + 0 
0a59 : 8e df 9e STX $9edf ; (si + 1)
.s20:
0a5c : c9 2e __ CMP #$2e
0a5e : d0 3b __ BNE $0a9b ; (sformat.s27 + 0)
.s26:
0a60 : a9 00 __ LDA #$00
0a62 : a6 3c __ LDX ACCU + 1 ; (fmt + 0)
0a64 : 4c 7e 0a JMP $0a7e ; (sformat.l366 + 0)
.s29:
0a67 : a5 47 __ LDA T0 + 0 
0a69 : 0a __ __ ASL
0a6a : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a6c : 98 __ __ TYA
0a6d : 2a __ __ ROL
0a6e : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a70 : 2a __ __ ROL
0a71 : aa __ __ TAX
0a72 : 18 __ __ CLC
0a73 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a75 : 65 47 __ ADC T0 + 0 
0a77 : 0a __ __ ASL
0a78 : 18 __ __ CLC
0a79 : 65 63 __ ADC T5 + 0 
0a7b : 38 __ __ SEC
0a7c : e9 30 __ SBC #$30
.l366:
0a7e : 85 47 __ STA T0 + 0 
0a80 : a0 00 __ LDY #$00
0a82 : b1 5f __ LDA (T3 + 0),y 
0a84 : 85 63 __ STA T5 + 0 
0a86 : e6 5f __ INC T3 + 0 
0a88 : d0 02 __ BNE $0a8c ; (sformat.s1028 + 0)
.s1027:
0a8a : e6 60 __ INC T3 + 1 
.s1028:
0a8c : c9 30 __ CMP #$30
0a8e : 90 04 __ BCC $0a94 ; (sformat.s1021 + 0)
.s31:
0a90 : c9 3a __ CMP #$3a
0a92 : 90 d3 __ BCC $0a67 ; (sformat.s29 + 0)
.s1021:
0a94 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0a96 : a6 47 __ LDX T0 + 0 
0a98 : 8e e0 9e STX $9ee0 ; (si + 2)
.s27:
0a9b : c9 64 __ CMP #$64
0a9d : f0 0c __ BEQ $0aab ; (sformat.s32 + 0)
.s36:
0a9f : c9 44 __ CMP #$44
0aa1 : f0 08 __ BEQ $0aab ; (sformat.s32 + 0)
.s35:
0aa3 : c9 69 __ CMP #$69
0aa5 : f0 04 __ BEQ $0aab ; (sformat.s32 + 0)
.s34:
0aa7 : c9 49 __ CMP #$49
0aa9 : d0 07 __ BNE $0ab2 ; (sformat.s33 + 0)
.s32:
0aab : a9 01 __ LDA #$01
.s1005:
0aad : 85 33 __ STA P6 
0aaf : 4c 21 0d JMP $0d21 ; (sformat.s389 + 0)
.s33:
0ab2 : c9 75 __ CMP #$75
0ab4 : f0 04 __ BEQ $0aba ; (sformat.s37 + 0)
.s39:
0ab6 : c9 55 __ CMP #$55
0ab8 : d0 04 __ BNE $0abe ; (sformat.s38 + 0)
.s37:
0aba : a9 00 __ LDA #$00
0abc : f0 ef __ BEQ $0aad ; (sformat.s1005 + 0)
.s38:
0abe : c9 78 __ CMP #$78
0ac0 : f0 04 __ BEQ $0ac6 ; (sformat.s40 + 0)
.s43:
0ac2 : c9 58 __ CMP #$58
0ac4 : d0 18 __ BNE $0ade ; (sformat.s41 + 0)
.s40:
0ac6 : a9 00 __ LDA #$00
0ac8 : 8d e3 9e STA $9ee3 ; (si + 5)
0acb : 85 33 __ STA P6 
0acd : a9 10 __ LDA #$10
0acf : 8d e2 9e STA $9ee2 ; (si + 4)
0ad2 : a5 63 __ LDA T5 + 0 
0ad4 : 29 e0 __ AND #$e0
0ad6 : 09 01 __ ORA #$01
0ad8 : 8d e1 9e STA $9ee1 ; (si + 3)
0adb : 4c 21 0d JMP $0d21 ; (sformat.s389 + 0)
.s41:
0ade : c9 6c __ CMP #$6c
0ae0 : d0 03 __ BNE $0ae5 ; (sformat.s46 + 0)
0ae2 : 4c 87 0c JMP $0c87 ; (sformat.s44 + 0)
.s46:
0ae5 : c9 4c __ CMP #$4c
0ae7 : f0 f9 __ BEQ $0ae2 ; (sformat.s41 + 4)
.s45:
0ae9 : 85 5b __ STA T1 + 0 
0aeb : a2 00 __ LDX #$00
0aed : 86 5c __ STX T1 + 1 
0aef : c9 66 __ CMP #$66
0af1 : d0 03 __ BNE $0af6 ; (sformat.s67 + 0)
0af3 : 4c 1a 0c JMP $0c1a ; (sformat.s58 + 0)
.s67:
0af6 : c9 67 __ CMP #$67
0af8 : f0 f9 __ BEQ $0af3 ; (sformat.s45 + 10)
.s66:
0afa : c9 65 __ CMP #$65
0afc : f0 f5 __ BEQ $0af3 ; (sformat.s45 + 10)
.s65:
0afe : c9 46 __ CMP #$46
0b00 : f0 f1 __ BEQ $0af3 ; (sformat.s45 + 10)
.s64:
0b02 : c9 47 __ CMP #$47
0b04 : f0 ed __ BEQ $0af3 ; (sformat.s45 + 10)
.s63:
0b06 : c9 45 __ CMP #$45
0b08 : f0 e9 __ BEQ $0af3 ; (sformat.s45 + 10)
.s59:
0b0a : c9 73 __ CMP #$73
0b0c : f0 3e __ BEQ $0b4c ; (sformat.s68 + 0)
.s70:
0b0e : c9 53 __ CMP #$53
0b10 : f0 3a __ BEQ $0b4c ; (sformat.s68 + 0)
.s69:
0b12 : c9 63 __ CMP #$63
0b14 : f0 15 __ BEQ $0b2b ; (sformat.s85 + 0)
.s87:
0b16 : c9 43 __ CMP #$43
0b18 : f0 11 __ BEQ $0b2b ; (sformat.s85 + 0)
.s86:
0b1a : aa __ __ TAX
0b1b : d0 03 __ BNE $0b20 ; (sformat.s88 + 0)
0b1d : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s88:
0b20 : a0 00 __ LDY #$00
0b22 : 91 61 __ STA (T4 + 0),y 
.s391:
0b24 : a9 01 __ LDA #$01
.s1008:
0b26 : 85 5d __ STA T2 + 0 
0b28 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s85:
0b2b : ad fd 9e LDA $9efd ; (sstack + 5)
0b2e : 85 47 __ STA T0 + 0 
0b30 : ad fe 9e LDA $9efe ; (sstack + 6)
0b33 : 85 48 __ STA T0 + 1 
0b35 : a0 00 __ LDY #$00
0b37 : b1 47 __ LDA (T0 + 0),y 
0b39 : 91 61 __ STA (T4 + 0),y 
0b3b : a5 47 __ LDA T0 + 0 
0b3d : 69 01 __ ADC #$01
0b3f : 8d fd 9e STA $9efd ; (sstack + 5)
0b42 : a5 48 __ LDA T0 + 1 
0b44 : 69 00 __ ADC #$00
0b46 : 8d fe 9e STA $9efe ; (sstack + 6)
0b49 : 4c 24 0b JMP $0b24 ; (sformat.s391 + 0)
.s68:
0b4c : ad fd 9e LDA $9efd ; (sstack + 5)
0b4f : 85 47 __ STA T0 + 0 
0b51 : 69 01 __ ADC #$01
0b53 : 8d fd 9e STA $9efd ; (sstack + 5)
0b56 : ad fe 9e LDA $9efe ; (sstack + 6)
0b59 : 85 48 __ STA T0 + 1 
0b5b : 69 00 __ ADC #$00
0b5d : 8d fe 9e STA $9efe ; (sstack + 6)
0b60 : a0 00 __ LDY #$00
0b62 : 84 65 __ STY T7 + 0 
0b64 : b1 47 __ LDA (T0 + 0),y 
0b66 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0b68 : 85 5b __ STA T1 + 0 
0b6a : c8 __ __ INY
0b6b : b1 47 __ LDA (T0 + 0),y 
0b6d : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0b6f : 85 5c __ STA T1 + 1 
0b71 : ad df 9e LDA $9edf ; (si + 1)
0b74 : f0 0c __ BEQ $0b82 ; (sformat.s71 + 0)
.s1017:
0b76 : 88 __ __ DEY
0b77 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0b79 : f0 05 __ BEQ $0b80 ; (sformat.s1018 + 0)
.l73:
0b7b : c8 __ __ INY
0b7c : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0b7e : d0 fb __ BNE $0b7b ; (sformat.l73 + 0)
.s1018:
0b80 : 84 65 __ STY T7 + 0 
.s71:
0b82 : ad e5 9e LDA $9ee5 ; (si + 7)
0b85 : 85 4b __ STA T6 + 0 
0b87 : d0 19 __ BNE $0ba2 ; (sformat.s74 + 0)
.s1015:
0b89 : a6 65 __ LDX T7 + 0 
0b8b : ec df 9e CPX $9edf ; (si + 1)
0b8e : a0 00 __ LDY #$00
0b90 : b0 0c __ BCS $0b9e ; (sformat.s1016 + 0)
.l76:
0b92 : ad de 9e LDA $9ede ; (si + 0)
0b95 : 91 61 __ STA (T4 + 0),y 
0b97 : c8 __ __ INY
0b98 : e8 __ __ INX
0b99 : ec df 9e CPX $9edf ; (si + 1)
0b9c : 90 f4 __ BCC $0b92 ; (sformat.l76 + 0)
.s1016:
0b9e : 86 65 __ STX T7 + 0 
0ba0 : 84 5d __ STY T2 + 0 
.s74:
0ba2 : ac ff 9e LDY $9eff ; (sstack + 7)
0ba5 : d0 4a __ BNE $0bf1 ; (sformat.s77 + 0)
.s125:
0ba7 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0ba9 : f0 23 __ BEQ $0bce ; (sformat.s78 + 0)
.s182:
0bab : 18 __ __ CLC
0bac : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0bae : 69 01 __ ADC #$01
0bb0 : 85 47 __ STA T0 + 0 
0bb2 : a5 3c __ LDA ACCU + 1 ; (fmt + 0)
0bb4 : 69 00 __ ADC #$00
0bb6 : 85 48 __ STA T0 + 1 
0bb8 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
.l1002:
0bba : a4 5d __ LDY T2 + 0 
0bbc : 91 61 __ STA (T4 + 0),y 
0bbe : e6 5d __ INC T2 + 0 
0bc0 : a0 00 __ LDY #$00
0bc2 : b1 47 __ LDA (T0 + 0),y 
0bc4 : a8 __ __ TAY
0bc5 : e6 47 __ INC T0 + 0 
0bc7 : d0 02 __ BNE $0bcb ; (sformat.s1034 + 0)
.s1033:
0bc9 : e6 48 __ INC T0 + 1 
.s1034:
0bcb : 98 __ __ TYA
0bcc : d0 ec __ BNE $0bba ; (sformat.l1002 + 0)
.s78:
0bce : a5 4b __ LDA T6 + 0 
0bd0 : d0 03 __ BNE $0bd5 ; (sformat.s1012 + 0)
0bd2 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s1012:
0bd5 : a6 65 __ LDX T7 + 0 
0bd7 : ec df 9e CPX $9edf ; (si + 1)
0bda : a4 5d __ LDY T2 + 0 
0bdc : b0 0c __ BCS $0bea ; (sformat.s1013 + 0)
.l84:
0bde : ad de 9e LDA $9ede ; (si + 0)
0be1 : 91 61 __ STA (T4 + 0),y 
0be3 : c8 __ __ INY
0be4 : e8 __ __ INX
0be5 : ec df 9e CPX $9edf ; (si + 1)
0be8 : 90 f4 __ BCC $0bde ; (sformat.l84 + 0)
.s1013:
0bea : 86 65 __ STX T7 + 0 
0bec : 84 5d __ STY T2 + 0 
0bee : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s77:
0bf1 : a5 5d __ LDA T2 + 0 
0bf3 : f0 12 __ BEQ $0c07 ; (sformat.s378 + 0)
.s79:
0bf5 : a6 61 __ LDX T4 + 0 
0bf7 : 86 2e __ STX P1 
0bf9 : a6 62 __ LDX T4 + 1 
0bfb : 86 2f __ STX P2 
0bfd : a8 __ __ TAY
0bfe : a9 00 __ LDA #$00
0c00 : 85 5d __ STA T2 + 0 
0c02 : 91 61 __ STA (T4 + 0),y 
0c04 : 20 5b 0d JSR $0d5b ; (puts.l1 + 0)
.s378:
0c07 : a5 5b __ LDA T1 + 0 
0c09 : 85 2e __ STA P1 
0c0b : a5 5c __ LDA T1 + 1 
0c0d : 85 2f __ STA P2 
0c0f : 20 5b 0d JSR $0d5b ; (puts.l1 + 0)
0c12 : ad e5 9e LDA $9ee5 ; (si + 7)
0c15 : d0 be __ BNE $0bd5 ; (sformat.s1012 + 0)
0c17 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s58:
0c1a : a5 61 __ LDA T4 + 0 
0c1c : 85 33 __ STA P6 
0c1e : a5 62 __ LDA T4 + 1 
0c20 : 85 34 __ STA P7 
0c22 : a5 63 __ LDA T5 + 0 
0c24 : 29 e0 __ AND #$e0
0c26 : 09 01 __ ORA #$01
0c28 : 85 5d __ STA T2 + 0 
0c2a : 8d e1 9e STA $9ee1 ; (si + 3)
0c2d : ad fd 9e LDA $9efd ; (sstack + 5)
0c30 : 85 63 __ STA T5 + 0 
0c32 : a9 de __ LDA #$de
0c34 : 85 31 __ STA P4 
0c36 : a9 9e __ LDA #$9e
0c38 : 85 32 __ STA P5 
0c3a : ad fe 9e LDA $9efe ; (sstack + 6)
0c3d : 85 64 __ STA T5 + 1 
0c3f : a0 00 __ LDY #$00
0c41 : 84 5e __ STY T2 + 1 
0c43 : b1 63 __ LDA (T5 + 0),y 
0c45 : 85 35 __ STA P8 
0c47 : c8 __ __ INY
0c48 : b1 63 __ LDA (T5 + 0),y 
0c4a : 85 36 __ STA P9 
0c4c : c8 __ __ INY
0c4d : b1 63 __ LDA (T5 + 0),y 
0c4f : 85 37 __ STA P10 
0c51 : c8 __ __ INY
0c52 : b1 63 __ LDA (T5 + 0),y 
0c54 : 85 38 __ STA P11 
0c56 : a5 5b __ LDA T1 + 0 
0c58 : e5 5d __ SBC T2 + 0 
0c5a : aa __ __ TAX
0c5b : a9 00 __ LDA #$00
0c5d : e9 00 __ SBC #$00
0c5f : a8 __ __ TAY
0c60 : 8a __ __ TXA
0c61 : 18 __ __ CLC
0c62 : 69 61 __ ADC #$61
0c64 : 85 47 __ STA T0 + 0 
0c66 : 8d f8 9e STA $9ef8 ; (sstack + 0)
0c69 : 90 01 __ BCC $0c6c ; (sformat.s1032 + 0)
.s1031:
0c6b : c8 __ __ INY
.s1032:
0c6c : 84 48 __ STY T0 + 1 
0c6e : 20 a9 10 JSR $10a9 ; (nformf.s0 + 0)
0c71 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0c73 : 85 5d __ STA T2 + 0 
0c75 : 18 __ __ CLC
0c76 : a5 63 __ LDA T5 + 0 
0c78 : 69 04 __ ADC #$04
0c7a : 8d fd 9e STA $9efd ; (sstack + 5)
0c7d : a5 64 __ LDA T5 + 1 
0c7f : 69 00 __ ADC #$00
0c81 : 8d fe 9e STA $9efe ; (sstack + 6)
0c84 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s44:
0c87 : ad fd 9e LDA $9efd ; (sstack + 5)
0c8a : 85 47 __ STA T0 + 0 
0c8c : 69 03 __ ADC #$03
0c8e : 8d fd 9e STA $9efd ; (sstack + 5)
0c91 : ad fe 9e LDA $9efe ; (sstack + 6)
0c94 : 85 48 __ STA T0 + 1 
0c96 : 69 00 __ ADC #$00
0c98 : 8d fe 9e STA $9efe ; (sstack + 6)
0c9b : a0 00 __ LDY #$00
0c9d : b1 5f __ LDA (T3 + 0),y 
0c9f : aa __ __ TAX
0ca0 : e6 5f __ INC T3 + 0 
0ca2 : d0 02 __ BNE $0ca6 ; (sformat.s1030 + 0)
.s1029:
0ca4 : e6 60 __ INC T3 + 1 
.s1030:
0ca6 : b1 47 __ LDA (T0 + 0),y 
0ca8 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0caa : 85 31 __ STA P4 
0cac : a0 01 __ LDY #$01
0cae : b1 47 __ LDA (T0 + 0),y 
0cb0 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0cb2 : 85 32 __ STA P5 
0cb4 : c8 __ __ INY
0cb5 : b1 47 __ LDA (T0 + 0),y 
0cb7 : 85 3d __ STA ACCU + 2 ; (fmt + 1)
0cb9 : 85 33 __ STA P6 
0cbb : 85 49 __ STA T0 + 2 
0cbd : c8 __ __ INY
0cbe : b1 47 __ LDA (T0 + 0),y 
0cc0 : 85 3e __ STA ACCU + 3 ; (fps + 0)
0cc2 : 85 34 __ STA P7 
0cc4 : 85 4a __ STA T0 + 3 
0cc6 : 8a __ __ TXA
0cc7 : e0 64 __ CPX #$64
0cc9 : f0 0c __ BEQ $0cd7 ; (sformat.s47 + 0)
.s51:
0ccb : c9 44 __ CMP #$44
0ccd : f0 08 __ BEQ $0cd7 ; (sformat.s47 + 0)
.s50:
0ccf : c9 69 __ CMP #$69
0cd1 : f0 04 __ BEQ $0cd7 ; (sformat.s47 + 0)
.s49:
0cd3 : c9 49 __ CMP #$49
0cd5 : d0 1c __ BNE $0cf3 ; (sformat.s48 + 0)
.s47:
0cd7 : a9 01 __ LDA #$01
.s1006:
0cd9 : 85 35 __ STA P8 
.s390:
0cdb : a5 61 __ LDA T4 + 0 
0cdd : 85 2f __ STA P2 
0cdf : a5 62 __ LDA T4 + 1 
0ce1 : 85 30 __ STA P3 
0ce3 : a9 de __ LDA #$de
0ce5 : 85 2d __ STA P0 
0ce7 : a9 9e __ LDA #$9e
0ce9 : 85 2e __ STA P1 
0ceb : 20 22 0f JSR $0f22 ; (nforml.s0 + 0)
.s1009:
0cee : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0cf0 : 4c 26 0b JMP $0b26 ; (sformat.s1008 + 0)
.s48:
0cf3 : c9 75 __ CMP #$75
0cf5 : f0 04 __ BEQ $0cfb ; (sformat.s52 + 0)
.s54:
0cf7 : c9 55 __ CMP #$55
0cf9 : d0 04 __ BNE $0cff ; (sformat.s53 + 0)
.s52:
0cfb : a9 00 __ LDA #$00
0cfd : f0 da __ BEQ $0cd9 ; (sformat.s1006 + 0)
.s53:
0cff : c9 78 __ CMP #$78
0d01 : f0 07 __ BEQ $0d0a ; (sformat.s55 + 0)
.s57:
0d03 : c9 58 __ CMP #$58
0d05 : f0 03 __ BEQ $0d0a ; (sformat.s55 + 0)
0d07 : 4c 15 09 JMP $0915 ; (sformat.l1 + 0)
.s55:
0d0a : a9 10 __ LDA #$10
0d0c : 8d e2 9e STA $9ee2 ; (si + 4)
0d0f : a9 00 __ LDA #$00
0d11 : 8d e3 9e STA $9ee3 ; (si + 5)
0d14 : 85 35 __ STA P8 
0d16 : 8a __ __ TXA
0d17 : 29 e0 __ AND #$e0
0d19 : 09 01 __ ORA #$01
0d1b : 8d e1 9e STA $9ee1 ; (si + 3)
0d1e : 4c db 0c JMP $0cdb ; (sformat.s390 + 0)
.s389:
0d21 : a5 61 __ LDA T4 + 0 
0d23 : 85 2f __ STA P2 
0d25 : a5 62 __ LDA T4 + 1 
0d27 : 85 30 __ STA P3 
0d29 : ad fd 9e LDA $9efd ; (sstack + 5)
0d2c : 85 47 __ STA T0 + 0 
0d2e : ad fe 9e LDA $9efe ; (sstack + 6)
0d31 : 85 48 __ STA T0 + 1 
0d33 : a0 00 __ LDY #$00
0d35 : b1 47 __ LDA (T0 + 0),y 
0d37 : 85 31 __ STA P4 
0d39 : c8 __ __ INY
0d3a : b1 47 __ LDA (T0 + 0),y 
0d3c : 85 32 __ STA P5 
0d3e : 18 __ __ CLC
0d3f : a5 47 __ LDA T0 + 0 
0d41 : 69 02 __ ADC #$02
0d43 : 8d fd 9e STA $9efd ; (sstack + 5)
0d46 : a5 48 __ LDA T0 + 1 
0d48 : 69 00 __ ADC #$00
0d4a : 8d fe 9e STA $9efe ; (sstack + 6)
0d4d : a9 de __ LDA #$de
0d4f : 85 2d __ STA P0 
0d51 : a9 9e __ LDA #$9e
0d53 : 85 2e __ STA P1 
0d55 : 20 d3 0d JSR $0dd3 ; (nformi.s0 + 0)
0d58 : 4c ee 0c JMP $0cee ; (sformat.s1009 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
.l1:
0d5b : a0 00 __ LDY #$00
0d5d : b1 2e __ LDA (P1),y ; (str + 0)
0d5f : a8 __ __ TAY
0d60 : e6 2e __ INC P1 ; (str + 0)
0d62 : d0 02 __ BNE $0d66 ; (puts.s1003 + 0)
.s1002:
0d64 : e6 2f __ INC P2 ; (str + 1)
.s1003:
0d66 : 98 __ __ TYA
0d67 : f0 06 __ BEQ $0d6f ; (puts.s1001 + 0)
.s2:
0d69 : 20 70 0d JSR $0d70 ; (putpch.s0 + 0)
0d6c : 4c 5b 0d JMP $0d5b ; (puts.l1 + 0)
.s1001:
0d6f : 60 __ __ RTS
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
.s0:
0d70 : 85 2d __ STA P0 ; (c + 0)
0d72 : ad ff 15 LDA $15ff ; (giocharmap + 0)
0d75 : f0 32 __ BEQ $0da9 ; (putpch.s3 + 0)
.s1:
0d77 : a5 2d __ LDA P0 ; (c + 0)
0d79 : c9 0a __ CMP #$0a
0d7b : d0 04 __ BNE $0d81 ; (putpch.s5 + 0)
.s4:
0d7d : a9 0d __ LDA #$0d
0d7f : d0 32 __ BNE $0db3 ; (putpch.s55 + 0)
.s5:
0d81 : c9 09 __ CMP #$09
0d83 : f0 36 __ BEQ $0dbb ; (putpch.s7 + 0)
.s8:
0d85 : ad ff 15 LDA $15ff ; (giocharmap + 0)
0d88 : c9 02 __ CMP #$02
0d8a : 90 1d __ BCC $0da9 ; (putpch.s3 + 0)
.s16:
0d8c : a5 2d __ LDA P0 ; (c + 0)
0d8e : c9 41 __ CMP #$41
0d90 : 90 17 __ BCC $0da9 ; (putpch.s3 + 0)
.s22:
0d92 : c9 7b __ CMP #$7b
0d94 : b0 13 __ BCS $0da9 ; (putpch.s3 + 0)
.s19:
0d96 : c9 61 __ CMP #$61
0d98 : b0 04 __ BCS $0d9e ; (putpch.s23 + 0)
.s26:
0d9a : c9 5b __ CMP #$5b
0d9c : b0 0b __ BCS $0da9 ; (putpch.s3 + 0)
.s23:
0d9e : 49 20 __ EOR #$20
0da0 : 85 2d __ STA P0 ; (c + 0)
0da2 : ad ff 15 LDA $15ff ; (giocharmap + 0)
0da5 : c9 02 __ CMP #$02
0da7 : f0 06 __ BEQ $0daf ; (putpch.s27 + 0)
.s3:
0da9 : a5 2d __ LDA P0 ; (c + 0)
0dab : 20 d2 ff JSR $ffd2 
.s1001:
0dae : 60 __ __ RTS
.s27:
0daf : a5 2d __ LDA P0 ; (c + 0)
0db1 : 29 5f __ AND #$5f
.s55:
0db3 : 85 47 __ STA T0 + 0 
0db5 : a5 47 __ LDA T0 + 0 
0db7 : 20 d2 ff JSR $ffd2 
0dba : 60 __ __ RTS
.s7:
0dbb : a5 d3 __ LDA $d3 
0dbd : 29 03 __ AND #$03
0dbf : 85 47 __ STA T0 + 0 
0dc1 : a9 20 __ LDA #$20
0dc3 : 85 48 __ STA T1 + 0 
.l12:
0dc5 : a5 48 __ LDA T1 + 0 
0dc7 : 20 d2 ff JSR $ffd2 
0dca : e6 47 __ INC T0 + 0 
0dcc : a5 47 __ LDA T0 + 0 
0dce : c9 04 __ CMP #$04
0dd0 : 90 f3 __ BCC $0dc5 ; (putpch.l12 + 0)
0dd2 : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->i16
.s0:
0dd3 : a9 00 __ LDA #$00
0dd5 : 85 49 __ STA T5 + 0 
0dd7 : a5 33 __ LDA P6 ; (s + 0)
0dd9 : f0 13 __ BEQ $0dee ; (nformi.s42 + 0)
.s4:
0ddb : 24 32 __ BIT P5 ; (v + 1)
0ddd : 10 0f __ BPL $0dee ; (nformi.s42 + 0)
.s1:
0ddf : 38 __ __ SEC
0de0 : a9 00 __ LDA #$00
0de2 : e5 31 __ SBC P4 ; (v + 0)
0de4 : 85 31 __ STA P4 ; (v + 0)
0de6 : a9 00 __ LDA #$00
0de8 : e5 32 __ SBC P5 ; (v + 1)
0dea : 85 32 __ STA P5 ; (v + 1)
0dec : e6 49 __ INC T5 + 0 
.s42:
0dee : a9 10 __ LDA #$10
0df0 : 85 4a __ STA T6 + 0 
0df2 : a5 31 __ LDA P4 ; (v + 0)
0df4 : 05 32 __ ORA P5 ; (v + 1)
0df6 : f0 4b __ BEQ $0e43 ; (nformi.s7 + 0)
.s58:
0df8 : a0 04 __ LDY #$04
0dfa : b1 2d __ LDA (P0),y ; (si + 0)
0dfc : 85 47 __ STA T2 + 0 
0dfe : c8 __ __ INY
0dff : b1 2d __ LDA (P0),y ; (si + 0)
0e01 : 85 48 __ STA T2 + 1 
.l6:
0e03 : a5 31 __ LDA P4 ; (v + 0)
0e05 : 85 3b __ STA ACCU + 0 
0e07 : a5 32 __ LDA P5 ; (v + 1)
0e09 : 85 3c __ STA ACCU + 1 
0e0b : a5 47 __ LDA T2 + 0 
0e0d : 85 23 __ STA WORK + 0 
0e0f : a5 48 __ LDA T2 + 1 
0e11 : 85 24 __ STA WORK + 1 
0e13 : 20 ef 18 JSR $18ef ; (divmod + 0)
0e16 : a5 26 __ LDA WORK + 3 
0e18 : 30 08 __ BMI $0e22 ; (nformi.s131 + 0)
.s1005:
0e1a : d0 0a __ BNE $0e26 ; (nformi.s130 + 0)
.s1004:
0e1c : a5 25 __ LDA WORK + 2 
0e1e : c9 0a __ CMP #$0a
0e20 : b0 04 __ BCS $0e26 ; (nformi.s130 + 0)
.s131:
0e22 : a9 30 __ LDA #$30
0e24 : d0 07 __ BNE $0e2d ; (nformi.s132 + 0)
.s130:
0e26 : a0 03 __ LDY #$03
0e28 : b1 2d __ LDA (P0),y ; (si + 0)
0e2a : 38 __ __ SEC
0e2b : e9 0a __ SBC #$0a
.s132:
0e2d : c6 4a __ DEC T6 + 0 
0e2f : 18 __ __ CLC
0e30 : 65 25 __ ADC WORK + 2 
0e32 : a6 4a __ LDX T6 + 0 
0e34 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e37 : a5 3b __ LDA ACCU + 0 
0e39 : 85 31 __ STA P4 ; (v + 0)
0e3b : a5 3c __ LDA ACCU + 1 
0e3d : 85 32 __ STA P5 ; (v + 1)
0e3f : 05 31 __ ORA P4 ; (v + 0)
0e41 : d0 c0 __ BNE $0e03 ; (nformi.l6 + 0)
.s7:
0e43 : a0 02 __ LDY #$02
0e45 : b1 2d __ LDA (P0),y ; (si + 0)
0e47 : c9 ff __ CMP #$ff
0e49 : d0 04 __ BNE $0e4f ; (nformi.s133 + 0)
.s134:
0e4b : a9 0f __ LDA #$0f
0e4d : d0 05 __ BNE $0e54 ; (nformi.s1012 + 0)
.s133:
0e4f : 38 __ __ SEC
0e50 : a9 10 __ LDA #$10
0e52 : f1 2d __ SBC (P0),y ; (si + 0)
.s1012:
0e54 : a8 __ __ TAY
0e55 : c4 4a __ CPY T6 + 0 
0e57 : b0 0d __ BCS $0e66 ; (nformi.s10 + 0)
.s9:
0e59 : a9 30 __ LDA #$30
.l1021:
0e5b : c6 4a __ DEC T6 + 0 
0e5d : a6 4a __ LDX T6 + 0 
0e5f : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e62 : c4 4a __ CPY T6 + 0 
0e64 : 90 f5 __ BCC $0e5b ; (nformi.l1021 + 0)
.s10:
0e66 : a0 08 __ LDY #$08
0e68 : b1 2d __ LDA (P0),y ; (si + 0)
0e6a : f0 23 __ BEQ $0e8f ; (nformi.s13 + 0)
.s14:
0e6c : a0 05 __ LDY #$05
0e6e : b1 2d __ LDA (P0),y ; (si + 0)
0e70 : d0 1d __ BNE $0e8f ; (nformi.s13 + 0)
.s1003:
0e72 : 88 __ __ DEY
0e73 : b1 2d __ LDA (P0),y ; (si + 0)
0e75 : c9 10 __ CMP #$10
0e77 : d0 16 __ BNE $0e8f ; (nformi.s13 + 0)
.s11:
0e79 : 88 __ __ DEY
0e7a : b1 2d __ LDA (P0),y ; (si + 0)
0e7c : 69 16 __ ADC #$16
0e7e : a6 4a __ LDX T6 + 0 
0e80 : 9d e7 9e STA $9ee7,x 
0e83 : 8a __ __ TXA
0e84 : 18 __ __ CLC
0e85 : 69 fe __ ADC #$fe
0e87 : 85 4a __ STA T6 + 0 
0e89 : aa __ __ TAX
0e8a : a9 30 __ LDA #$30
0e8c : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0e8f : a9 00 __ LDA #$00
0e91 : 85 3c __ STA ACCU + 1 
0e93 : a5 49 __ LDA T5 + 0 
0e95 : f0 0c __ BEQ $0ea3 ; (nformi.s16 + 0)
.s15:
0e97 : c6 4a __ DEC T6 + 0 
0e99 : a9 2d __ LDA #$2d
.s1011:
0e9b : a6 4a __ LDX T6 + 0 
0e9d : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0ea0 : 4c af 0e JMP $0eaf ; (nformi.s246 + 0)
.s16:
0ea3 : a0 06 __ LDY #$06
0ea5 : b1 2d __ LDA (P0),y ; (si + 0)
0ea7 : f0 06 __ BEQ $0eaf ; (nformi.s246 + 0)
.s18:
0ea9 : c6 4a __ DEC T6 + 0 
0eab : a9 2b __ LDA #$2b
0ead : d0 ec __ BNE $0e9b ; (nformi.s1011 + 0)
.s246:
0eaf : a0 07 __ LDY #$07
0eb1 : b1 2d __ LDA (P0),y ; (si + 0)
0eb3 : d0 43 __ BNE $0ef8 ; (nformi.s38 + 0)
.l30:
0eb5 : a0 01 __ LDY #$01
0eb7 : b1 2d __ LDA (P0),y ; (si + 0)
0eb9 : 18 __ __ CLC
0eba : 65 4a __ ADC T6 + 0 
0ebc : 85 3b __ STA ACCU + 0 
0ebe : a5 4a __ LDA T6 + 0 
0ec0 : 2a __ __ ROL
0ec1 : 29 01 __ AND #$01
0ec3 : e9 00 __ SBC #$00
0ec5 : f0 06 __ BEQ $0ecd ; (nformi.s31 + 0)
.s1002:
0ec7 : a9 10 __ LDA #$10
0ec9 : c5 3b __ CMP ACCU + 0 
0ecb : b0 0e __ BCS $0edb ; (nformi.s39 + 0)
.s31:
0ecd : c6 4a __ DEC T6 + 0 
0ecf : a0 00 __ LDY #$00
0ed1 : b1 2d __ LDA (P0),y ; (si + 0)
0ed3 : a6 4a __ LDX T6 + 0 
0ed5 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0ed8 : 4c b5 0e JMP $0eb5 ; (nformi.l30 + 0)
.s39:
0edb : a6 4a __ LDX T6 + 0 
0edd : e0 10 __ CPX #$10
0edf : b0 0e __ BCS $0eef ; (nformi.s1025 + 0)
.s34:
0ee1 : 88 __ __ DEY
.l1008:
0ee2 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0ee5 : 91 2f __ STA (P2),y ; (str + 0)
0ee7 : c8 __ __ INY
0ee8 : e8 __ __ INX
0ee9 : e0 10 __ CPX #$10
0eeb : 90 f5 __ BCC $0ee2 ; (nformi.l1008 + 0)
.s1009:
0eed : 84 3c __ STY ACCU + 1 
.s1025:
0eef : a5 3c __ LDA ACCU + 1 
.s23:
0ef1 : 85 3b __ STA ACCU + 0 
0ef3 : a9 00 __ LDA #$00
0ef5 : 85 3c __ STA ACCU + 1 
.s1001:
0ef7 : 60 __ __ RTS
.s38:
0ef8 : a6 4a __ LDX T6 + 0 
0efa : e0 10 __ CPX #$10
0efc : b0 1a __ BCS $0f18 ; (nformi.l27 + 0)
.s25:
0efe : a0 00 __ LDY #$00
.l1006:
0f00 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0f03 : 91 2f __ STA (P2),y ; (str + 0)
0f05 : c8 __ __ INY
0f06 : e8 __ __ INX
0f07 : e0 10 __ CPX #$10
0f09 : 90 f5 __ BCC $0f00 ; (nformi.l1006 + 0)
.s1007:
0f0b : 84 3c __ STY ACCU + 1 
0f0d : b0 09 __ BCS $0f18 ; (nformi.l27 + 0)
.s28:
0f0f : 88 __ __ DEY
0f10 : b1 2d __ LDA (P0),y ; (si + 0)
0f12 : a4 3c __ LDY ACCU + 1 
0f14 : 91 2f __ STA (P2),y ; (str + 0)
0f16 : e6 3c __ INC ACCU + 1 
.l27:
0f18 : a5 3c __ LDA ACCU + 1 
0f1a : a0 01 __ LDY #$01
0f1c : d1 2d __ CMP (P0),y ; (si + 0)
0f1e : 90 ef __ BCC $0f0f ; (nformi.s28 + 0)
0f20 : b0 cf __ BCS $0ef1 ; (nformi.s23 + 0)
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->i16
.s0:
0f22 : a9 00 __ LDA #$00
0f24 : 85 49 __ STA T5 + 0 
0f26 : a5 35 __ LDA P8 ; (s + 0)
0f28 : f0 1f __ BEQ $0f49 ; (nforml.s42 + 0)
.s4:
0f2a : 24 34 __ BIT P7 ; (v + 3)
0f2c : 10 1b __ BPL $0f49 ; (nforml.s42 + 0)
.s1:
0f2e : 38 __ __ SEC
0f2f : a9 00 __ LDA #$00
0f31 : e5 31 __ SBC P4 ; (v + 0)
0f33 : 85 31 __ STA P4 ; (v + 0)
0f35 : a9 00 __ LDA #$00
0f37 : e5 32 __ SBC P5 ; (v + 1)
0f39 : 85 32 __ STA P5 ; (v + 1)
0f3b : a9 00 __ LDA #$00
0f3d : e5 33 __ SBC P6 ; (v + 2)
0f3f : 85 33 __ STA P6 ; (v + 2)
0f41 : a9 00 __ LDA #$00
0f43 : e5 34 __ SBC P7 ; (v + 3)
0f45 : 85 34 __ STA P7 ; (v + 3)
0f47 : e6 49 __ INC T5 + 0 
.s42:
0f49 : a9 10 __ LDA #$10
0f4b : 85 4a __ STA T6 + 0 
0f4d : a5 34 __ LDA P7 ; (v + 3)
0f4f : d0 0c __ BNE $0f5d ; (nforml.s58 + 0)
.s1011:
0f51 : a5 33 __ LDA P6 ; (v + 2)
0f53 : d0 08 __ BNE $0f5d ; (nforml.s58 + 0)
.s1012:
0f55 : a5 32 __ LDA P5 ; (v + 1)
0f57 : d0 04 __ BNE $0f5d ; (nforml.s58 + 0)
.s1013:
0f59 : c5 31 __ CMP P4 ; (v + 0)
0f5b : b0 0e __ BCS $0f6b ; (nforml.s7 + 0)
.s58:
0f5d : a0 04 __ LDY #$04
0f5f : b1 2d __ LDA (P0),y ; (si + 0)
0f61 : 85 47 __ STA T1 + 0 
0f63 : c8 __ __ INY
0f64 : b1 2d __ LDA (P0),y ; (si + 0)
0f66 : 85 48 __ STA T1 + 1 
0f68 : 4c 46 10 JMP $1046 ; (nforml.l6 + 0)
.s7:
0f6b : a0 02 __ LDY #$02
0f6d : b1 2d __ LDA (P0),y ; (si + 0)
0f6f : c9 ff __ CMP #$ff
0f71 : d0 04 __ BNE $0f77 ; (nforml.s133 + 0)
.s134:
0f73 : a9 0f __ LDA #$0f
0f75 : d0 05 __ BNE $0f7c ; (nforml.s1026 + 0)
.s133:
0f77 : 38 __ __ SEC
0f78 : a9 10 __ LDA #$10
0f7a : f1 2d __ SBC (P0),y ; (si + 0)
.s1026:
0f7c : a8 __ __ TAY
0f7d : c4 4a __ CPY T6 + 0 
0f7f : b0 0d __ BCS $0f8e ; (nforml.s10 + 0)
.s9:
0f81 : a9 30 __ LDA #$30
.l1035:
0f83 : c6 4a __ DEC T6 + 0 
0f85 : a6 4a __ LDX T6 + 0 
0f87 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0f8a : c4 4a __ CPY T6 + 0 
0f8c : 90 f5 __ BCC $0f83 ; (nforml.l1035 + 0)
.s10:
0f8e : a0 08 __ LDY #$08
0f90 : b1 2d __ LDA (P0),y ; (si + 0)
0f92 : f0 23 __ BEQ $0fb7 ; (nforml.s13 + 0)
.s14:
0f94 : a0 05 __ LDY #$05
0f96 : b1 2d __ LDA (P0),y ; (si + 0)
0f98 : d0 1d __ BNE $0fb7 ; (nforml.s13 + 0)
.s1003:
0f9a : 88 __ __ DEY
0f9b : b1 2d __ LDA (P0),y ; (si + 0)
0f9d : c9 10 __ CMP #$10
0f9f : d0 16 __ BNE $0fb7 ; (nforml.s13 + 0)
.s11:
0fa1 : 88 __ __ DEY
0fa2 : b1 2d __ LDA (P0),y ; (si + 0)
0fa4 : 69 16 __ ADC #$16
0fa6 : a6 4a __ LDX T6 + 0 
0fa8 : 9d e7 9e STA $9ee7,x 
0fab : 8a __ __ TXA
0fac : 18 __ __ CLC
0fad : 69 fe __ ADC #$fe
0faf : 85 4a __ STA T6 + 0 
0fb1 : aa __ __ TAX
0fb2 : a9 30 __ LDA #$30
0fb4 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0fb7 : a9 00 __ LDA #$00
0fb9 : 85 3b __ STA ACCU + 0 
0fbb : a5 49 __ LDA T5 + 0 
0fbd : f0 0c __ BEQ $0fcb ; (nforml.s16 + 0)
.s15:
0fbf : c6 4a __ DEC T6 + 0 
0fc1 : a9 2d __ LDA #$2d
.s1025:
0fc3 : a6 4a __ LDX T6 + 0 
0fc5 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0fc8 : 4c d7 0f JMP $0fd7 ; (nforml.s246 + 0)
.s16:
0fcb : a0 06 __ LDY #$06
0fcd : b1 2d __ LDA (P0),y ; (si + 0)
0fcf : f0 06 __ BEQ $0fd7 ; (nforml.s246 + 0)
.s18:
0fd1 : c6 4a __ DEC T6 + 0 
0fd3 : a9 2b __ LDA #$2b
0fd5 : d0 ec __ BNE $0fc3 ; (nforml.s1025 + 0)
.s246:
0fd7 : a0 07 __ LDY #$07
0fd9 : b1 2d __ LDA (P0),y ; (si + 0)
0fdb : d0 3f __ BNE $101c ; (nforml.s38 + 0)
.l30:
0fdd : a0 01 __ LDY #$01
0fdf : b1 2d __ LDA (P0),y ; (si + 0)
0fe1 : 18 __ __ CLC
0fe2 : 65 4a __ ADC T6 + 0 
0fe4 : 85 47 __ STA T1 + 0 
0fe6 : a5 4a __ LDA T6 + 0 
0fe8 : 2a __ __ ROL
0fe9 : 29 01 __ AND #$01
0feb : e9 00 __ SBC #$00
0fed : f0 06 __ BEQ $0ff5 ; (nforml.s31 + 0)
.s1002:
0fef : a9 10 __ LDA #$10
0ff1 : c5 47 __ CMP T1 + 0 
0ff3 : b0 0e __ BCS $1003 ; (nforml.s39 + 0)
.s31:
0ff5 : c6 4a __ DEC T6 + 0 
0ff7 : a0 00 __ LDY #$00
0ff9 : b1 2d __ LDA (P0),y ; (si + 0)
0ffb : a6 4a __ LDX T6 + 0 
0ffd : 9d e8 9e STA $9ee8,x ; (buffer + 0)
1000 : 4c dd 0f JMP $0fdd ; (nforml.l30 + 0)
.s39:
1003 : a6 4a __ LDX T6 + 0 
1005 : e0 10 __ CPX #$10
1007 : b0 0e __ BCS $1017 ; (nforml.s23 + 0)
.s34:
1009 : 88 __ __ DEY
.l1022:
100a : bd e8 9e LDA $9ee8,x ; (buffer + 0)
100d : 91 2f __ STA (P2),y ; (str + 0)
100f : c8 __ __ INY
1010 : e8 __ __ INX
1011 : e0 10 __ CPX #$10
1013 : 90 f5 __ BCC $100a ; (nforml.l1022 + 0)
.s1023:
1015 : 84 3b __ STY ACCU + 0 
.s23:
1017 : a9 00 __ LDA #$00
1019 : 85 3c __ STA ACCU + 1 
.s1001:
101b : 60 __ __ RTS
.s38:
101c : a6 4a __ LDX T6 + 0 
101e : e0 10 __ CPX #$10
1020 : b0 1a __ BCS $103c ; (nforml.l27 + 0)
.s25:
1022 : a0 00 __ LDY #$00
.l1020:
1024 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
1027 : 91 2f __ STA (P2),y ; (str + 0)
1029 : c8 __ __ INY
102a : e8 __ __ INX
102b : e0 10 __ CPX #$10
102d : 90 f5 __ BCC $1024 ; (nforml.l1020 + 0)
.s1021:
102f : 84 3b __ STY ACCU + 0 
1031 : b0 09 __ BCS $103c ; (nforml.l27 + 0)
.s28:
1033 : 88 __ __ DEY
1034 : b1 2d __ LDA (P0),y ; (si + 0)
1036 : a4 3b __ LDY ACCU + 0 
1038 : 91 2f __ STA (P2),y ; (str + 0)
103a : e6 3b __ INC ACCU + 0 
.l27:
103c : a5 3b __ LDA ACCU + 0 
103e : a0 01 __ LDY #$01
1040 : d1 2d __ CMP (P0),y ; (si + 0)
1042 : 90 ef __ BCC $1033 ; (nforml.s28 + 0)
1044 : b0 d1 __ BCS $1017 ; (nforml.s23 + 0)
.l6:
1046 : a5 31 __ LDA P4 ; (v + 0)
1048 : 85 3b __ STA ACCU + 0 
104a : a5 32 __ LDA P5 ; (v + 1)
104c : 85 3c __ STA ACCU + 1 
104e : a5 33 __ LDA P6 ; (v + 2)
1050 : 85 3d __ STA ACCU + 2 
1052 : a5 34 __ LDA P7 ; (v + 3)
1054 : 85 3e __ STA ACCU + 3 
1056 : a5 47 __ LDA T1 + 0 
1058 : 85 23 __ STA WORK + 0 
105a : a5 48 __ LDA T1 + 1 
105c : 85 24 __ STA WORK + 1 
105e : a9 00 __ LDA #$00
1060 : 85 25 __ STA WORK + 2 
1062 : 85 26 __ STA WORK + 3 
1064 : 20 3a 1a JSR $1a3a ; (divmod32 + 0)
1067 : a5 28 __ LDA WORK + 5 
1069 : 30 08 __ BMI $1073 ; (nforml.s131 + 0)
.s1010:
106b : d0 0a __ BNE $1077 ; (nforml.s130 + 0)
.s1009:
106d : a5 27 __ LDA WORK + 4 
106f : c9 0a __ CMP #$0a
1071 : b0 04 __ BCS $1077 ; (nforml.s130 + 0)
.s131:
1073 : a9 30 __ LDA #$30
1075 : d0 07 __ BNE $107e ; (nforml.s132 + 0)
.s130:
1077 : a0 03 __ LDY #$03
1079 : b1 2d __ LDA (P0),y ; (si + 0)
107b : 38 __ __ SEC
107c : e9 0a __ SBC #$0a
.s132:
107e : c6 4a __ DEC T6 + 0 
1080 : 18 __ __ CLC
1081 : 65 27 __ ADC WORK + 4 
1083 : a6 4a __ LDX T6 + 0 
1085 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
1088 : a5 3b __ LDA ACCU + 0 
108a : 85 31 __ STA P4 ; (v + 0)
108c : a5 3c __ LDA ACCU + 1 
108e : 85 32 __ STA P5 ; (v + 1)
1090 : a5 3d __ LDA ACCU + 2 
1092 : 85 33 __ STA P6 ; (v + 2)
1094 : a5 3e __ LDA ACCU + 3 
1096 : 85 34 __ STA P7 ; (v + 3)
1098 : d0 ac __ BNE $1046 ; (nforml.l6 + 0)
.s1004:
109a : a5 33 __ LDA P6 ; (v + 2)
109c : d0 a8 __ BNE $1046 ; (nforml.l6 + 0)
.s1005:
109e : a5 32 __ LDA P5 ; (v + 1)
10a0 : d0 a4 __ BNE $1046 ; (nforml.l6 + 0)
.s1006:
10a2 : c5 31 __ CMP P4 ; (v + 0)
10a4 : 90 a0 __ BCC $1046 ; (nforml.l6 + 0)
10a6 : 4c 6b 0f JMP $0f6b ; (nforml.s7 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->i16
.s0:
10a9 : a5 36 __ LDA P9 ; (f + 1)
10ab : 85 48 __ STA T0 + 1 
10ad : a5 37 __ LDA P10 ; (f + 2)
10af : 85 49 __ STA T0 + 2 
10b1 : a5 38 __ LDA P11 ; (f + 3)
10b3 : 29 7f __ AND #$7f
10b5 : 05 37 __ ORA P10 ; (f + 2)
10b7 : 05 36 __ ORA P9 ; (f + 1)
10b9 : 05 35 __ ORA P8 ; (f + 0)
10bb : f0 21 __ BEQ $10de ; (nformf.s2 + 0)
.s1074:
10bd : 24 38 __ BIT P11 ; (f + 3)
10bf : 10 1d __ BPL $10de ; (nformf.s2 + 0)
.s1:
10c1 : a9 2d __ LDA #$2d
10c3 : a0 00 __ LDY #$00
10c5 : 91 33 __ STA (P6),y ; (str + 0)
10c7 : a5 38 __ LDA P11 ; (f + 3)
10c9 : 49 80 __ EOR #$80
10cb : 85 38 __ STA P11 ; (f + 3)
10cd : 85 30 __ STA P3 
10cf : a5 35 __ LDA P8 ; (f + 0)
10d1 : 85 2d __ STA P0 
10d3 : a5 36 __ LDA P9 ; (f + 1)
10d5 : 85 2e __ STA P1 
10d7 : a5 37 __ LDA P10 ; (f + 2)
10d9 : 85 2f __ STA P2 
10db : 4c d9 15 JMP $15d9 ; (nformf.s300 + 0)
.s2:
10de : a5 35 __ LDA P8 ; (f + 0)
10e0 : 85 2d __ STA P0 
10e2 : a5 36 __ LDA P9 ; (f + 1)
10e4 : 85 2e __ STA P1 
10e6 : a5 37 __ LDA P10 ; (f + 2)
10e8 : 85 2f __ STA P2 
10ea : a5 38 __ LDA P11 ; (f + 3)
10ec : 85 30 __ STA P3 
10ee : a0 06 __ LDY #$06
10f0 : b1 31 __ LDA (P4),y ; (si + 0)
10f2 : f0 09 __ BEQ $10fd ; (nformf.s3 + 0)
.s4:
10f4 : a9 2b __ LDA #$2b
10f6 : a0 00 __ LDY #$00
10f8 : 91 33 __ STA (P6),y ; (str + 0)
10fa : 4c d9 15 JMP $15d9 ; (nformf.s300 + 0)
.s3:
10fd : 20 ef 15 JSR $15ef ; (isinf.s0 + 0)
1100 : aa __ __ TAX
1101 : a9 00 __ LDA #$00
1103 : 85 58 __ STA T9 + 0 
1105 : 8a __ __ TXA
1106 : f0 09 __ BEQ $1111 ; (nformf.s8 + 0)
.s228:
1108 : a9 00 __ LDA #$00
110a : 85 47 __ STA T0 + 0 
110c : a9 02 __ LDA #$02
110e : 4c ab 15 JMP $15ab ; (nformf.s7 + 0)
.s8:
1111 : a5 31 __ LDA P4 ; (si + 0)
1113 : 85 4f __ STA T2 + 0 
1115 : a5 32 __ LDA P5 ; (si + 1)
1117 : 85 50 __ STA T2 + 1 
1119 : a0 02 __ LDY #$02
111b : b1 31 __ LDA (P4),y ; (si + 0)
111d : c9 ff __ CMP #$ff
111f : d0 02 __ BNE $1123 ; (nformf.s196 + 0)
.s197:
1121 : a9 06 __ LDA #$06
.s196:
1123 : 86 53 __ STX T4 + 0 
1125 : 86 54 __ STX T4 + 1 
1127 : 85 51 __ STA T3 + 0 
1129 : 85 56 __ STA T6 + 0 
112b : a5 38 __ LDA P11 ; (f + 3)
112d : 85 4a __ STA T0 + 3 
112f : 29 7f __ AND #$7f
1131 : 05 37 __ ORA P10 ; (f + 2)
1133 : 05 36 __ ORA P9 ; (f + 1)
1135 : a6 35 __ LDX P8 ; (f + 0)
1137 : 86 47 __ STX T0 + 0 
1139 : 05 35 __ ORA P8 ; (f + 0)
113b : d0 03 __ BNE $1140 ; (nformf.s95 + 0)
113d : 4c 74 12 JMP $1274 ; (nformf.s12 + 0)
.s95:
1140 : a5 38 __ LDA P11 ; (f + 3)
1142 : 10 03 __ BPL $1147 ; (nformf.s1069 + 0)
1144 : 4c c6 11 JMP $11c6 ; (nformf.l17 + 0)
.s1069:
1147 : c9 44 __ CMP #$44
1149 : d0 0d __ BNE $1158 ; (nformf.l1073 + 0)
.s1070:
114b : a5 37 __ LDA P10 ; (f + 2)
114d : c9 7a __ CMP #$7a
114f : d0 07 __ BNE $1158 ; (nformf.l1073 + 0)
.s1071:
1151 : a5 36 __ LDA P9 ; (f + 1)
1153 : d0 03 __ BNE $1158 ; (nformf.l1073 + 0)
.s1072:
1155 : 8a __ __ TXA
1156 : f0 02 __ BEQ $115a ; (nformf.l14 + 0)
.l1073:
1158 : 90 54 __ BCC $11ae ; (nformf.s94 + 0)
.l14:
115a : 18 __ __ CLC
115b : a5 53 __ LDA T4 + 0 
115d : 69 03 __ ADC #$03
115f : 85 53 __ STA T4 + 0 
1161 : 90 02 __ BCC $1165 ; (nformf.s1126 + 0)
.s1125:
1163 : e6 54 __ INC T4 + 1 
.s1126:
1165 : a5 47 __ LDA T0 + 0 
1167 : 85 3b __ STA ACCU + 0 
1169 : a5 48 __ LDA T0 + 1 
116b : 85 3c __ STA ACCU + 1 
116d : a5 49 __ LDA T0 + 2 
116f : 85 3d __ STA ACCU + 2 
1171 : a5 4a __ LDA T0 + 3 
1173 : 85 3e __ STA ACCU + 3 
1175 : a9 00 __ LDA #$00
1177 : 85 23 __ STA WORK + 0 
1179 : 85 24 __ STA WORK + 1 
117b : a9 7a __ LDA #$7a
117d : 85 25 __ STA WORK + 2 
117f : a9 44 __ LDA #$44
1181 : 85 26 __ STA WORK + 3 
1183 : 20 21 16 JSR $1621 ; (freg + 20)
1186 : 20 07 18 JSR $1807 ; (crt_fdiv + 0)
1189 : a5 3b __ LDA ACCU + 0 
118b : 85 47 __ STA T0 + 0 
118d : a5 3c __ LDA ACCU + 1 
118f : 85 48 __ STA T0 + 1 
1191 : a6 3d __ LDX ACCU + 2 
1193 : 86 49 __ STX T0 + 2 
1195 : a5 3e __ LDA ACCU + 3 
1197 : 85 4a __ STA T0 + 3 
1199 : 30 13 __ BMI $11ae ; (nformf.s94 + 0)
.s1061:
119b : c9 44 __ CMP #$44
119d : d0 b9 __ BNE $1158 ; (nformf.l1073 + 0)
.s1062:
119f : e0 7a __ CPX #$7a
11a1 : d0 b5 __ BNE $1158 ; (nformf.l1073 + 0)
.s1063:
11a3 : a5 3c __ LDA ACCU + 1 
11a5 : 38 __ __ SEC
11a6 : d0 b0 __ BNE $1158 ; (nformf.l1073 + 0)
.s1064:
11a8 : a5 3b __ LDA ACCU + 0 
11aa : f0 ae __ BEQ $115a ; (nformf.l14 + 0)
11ac : d0 aa __ BNE $1158 ; (nformf.l1073 + 0)
.s94:
11ae : a5 4a __ LDA T0 + 3 
11b0 : 30 14 __ BMI $11c6 ; (nformf.l17 + 0)
.s1053:
11b2 : c9 3f __ CMP #$3f
11b4 : d0 0e __ BNE $11c4 ; (nformf.s1049 + 0)
.s1054:
11b6 : a5 49 __ LDA T0 + 2 
11b8 : c9 80 __ CMP #$80
11ba : d0 08 __ BNE $11c4 ; (nformf.s1049 + 0)
.s1055:
11bc : a5 48 __ LDA T0 + 1 
11be : d0 04 __ BNE $11c4 ; (nformf.s1049 + 0)
.s1056:
11c0 : a5 47 __ LDA T0 + 0 
11c2 : f0 49 __ BEQ $120d ; (nformf.s93 + 0)
.s1049:
11c4 : b0 47 __ BCS $120d ; (nformf.s93 + 0)
.l17:
11c6 : 38 __ __ SEC
11c7 : a5 53 __ LDA T4 + 0 
11c9 : e9 03 __ SBC #$03
11cb : 85 53 __ STA T4 + 0 
11cd : b0 02 __ BCS $11d1 ; (nformf.s1120 + 0)
.s1119:
11cf : c6 54 __ DEC T4 + 1 
.s1120:
11d1 : a9 00 __ LDA #$00
11d3 : 85 3b __ STA ACCU + 0 
11d5 : 85 3c __ STA ACCU + 1 
11d7 : a9 7a __ LDA #$7a
11d9 : 85 3d __ STA ACCU + 2 
11db : a9 44 __ LDA #$44
11dd : 85 3e __ STA ACCU + 3 
11df : a2 47 __ LDX #$47
11e1 : 20 11 16 JSR $1611 ; (freg + 4)
11e4 : 20 3f 17 JSR $173f ; (crt_fmul + 0)
11e7 : a5 3b __ LDA ACCU + 0 
11e9 : 85 47 __ STA T0 + 0 
11eb : a5 3c __ LDA ACCU + 1 
11ed : 85 48 __ STA T0 + 1 
11ef : a6 3d __ LDX ACCU + 2 
11f1 : 86 49 __ STX T0 + 2 
11f3 : a5 3e __ LDA ACCU + 3 
11f5 : 85 4a __ STA T0 + 3 
11f7 : 30 cd __ BMI $11c6 ; (nformf.l17 + 0)
.s1045:
11f9 : c9 3f __ CMP #$3f
11fb : 90 c9 __ BCC $11c6 ; (nformf.l17 + 0)
.s1130:
11fd : d0 0e __ BNE $120d ; (nformf.s93 + 0)
.s1046:
11ff : e0 80 __ CPX #$80
1201 : 90 c3 __ BCC $11c6 ; (nformf.l17 + 0)
.s1131:
1203 : d0 08 __ BNE $120d ; (nformf.s93 + 0)
.s1047:
1205 : a5 3c __ LDA ACCU + 1 
1207 : d0 bb __ BNE $11c4 ; (nformf.s1049 + 0)
.s1048:
1209 : a5 3b __ LDA ACCU + 0 
120b : d0 b7 __ BNE $11c4 ; (nformf.s1049 + 0)
.s93:
120d : a5 4a __ LDA T0 + 3 
120f : 30 63 __ BMI $1274 ; (nformf.s12 + 0)
.s1037:
1211 : c9 41 __ CMP #$41
1213 : d0 0e __ BNE $1223 ; (nformf.l1041 + 0)
.s1038:
1215 : a5 49 __ LDA T0 + 2 
1217 : c9 20 __ CMP #$20
1219 : d0 08 __ BNE $1223 ; (nformf.l1041 + 0)
.s1039:
121b : a5 48 __ LDA T0 + 1 
121d : d0 04 __ BNE $1223 ; (nformf.l1041 + 0)
.s1040:
121f : a5 47 __ LDA T0 + 0 
1221 : f0 02 __ BEQ $1225 ; (nformf.l20 + 0)
.l1041:
1223 : 90 4f __ BCC $1274 ; (nformf.s12 + 0)
.l20:
1225 : e6 53 __ INC T4 + 0 
1227 : d0 02 __ BNE $122b ; (nformf.s1124 + 0)
.s1123:
1229 : e6 54 __ INC T4 + 1 
.s1124:
122b : a5 47 __ LDA T0 + 0 
122d : 85 3b __ STA ACCU + 0 
122f : a5 48 __ LDA T0 + 1 
1231 : 85 3c __ STA ACCU + 1 
1233 : a5 49 __ LDA T0 + 2 
1235 : 85 3d __ STA ACCU + 2 
1237 : a5 4a __ LDA T0 + 3 
1239 : 85 3e __ STA ACCU + 3 
123b : a9 00 __ LDA #$00
123d : 85 23 __ STA WORK + 0 
123f : 85 24 __ STA WORK + 1 
1241 : a9 20 __ LDA #$20
1243 : 85 25 __ STA WORK + 2 
1245 : a9 41 __ LDA #$41
1247 : 85 26 __ STA WORK + 3 
1249 : 20 21 16 JSR $1621 ; (freg + 20)
124c : 20 07 18 JSR $1807 ; (crt_fdiv + 0)
124f : a5 3b __ LDA ACCU + 0 
1251 : 85 47 __ STA T0 + 0 
1253 : a5 3c __ LDA ACCU + 1 
1255 : 85 48 __ STA T0 + 1 
1257 : a6 3d __ LDX ACCU + 2 
1259 : 86 49 __ STX T0 + 2 
125b : a5 3e __ LDA ACCU + 3 
125d : 85 4a __ STA T0 + 3 
125f : 30 13 __ BMI $1274 ; (nformf.s12 + 0)
.s1029:
1261 : c9 41 __ CMP #$41
1263 : d0 be __ BNE $1223 ; (nformf.l1041 + 0)
.s1030:
1265 : e0 20 __ CPX #$20
1267 : d0 ba __ BNE $1223 ; (nformf.l1041 + 0)
.s1031:
1269 : a5 3c __ LDA ACCU + 1 
126b : 38 __ __ SEC
126c : d0 b5 __ BNE $1223 ; (nformf.l1041 + 0)
.s1032:
126e : a5 3b __ LDA ACCU + 0 
1270 : f0 b3 __ BEQ $1225 ; (nformf.l20 + 0)
1272 : d0 af __ BNE $1223 ; (nformf.l1041 + 0)
.s12:
1274 : ad f8 9e LDA $9ef8 ; (sstack + 0)
1277 : c9 65 __ CMP #$65
1279 : d0 04 __ BNE $127f ; (nformf.s1003 + 0)
.s1002:
127b : a9 01 __ LDA #$01
127d : d0 02 __ BNE $1281 ; (nformf.s1004 + 0)
.s1003:
127f : a9 00 __ LDA #$00
.s1004:
1281 : 85 59 __ STA T10 + 0 
1283 : a6 51 __ LDX T3 + 0 
1285 : e8 __ __ INX
1286 : 86 55 __ STX T5 + 0 
1288 : ad f8 9e LDA $9ef8 ; (sstack + 0)
128b : c9 67 __ CMP #$67
128d : d0 13 __ BNE $12a2 ; (nformf.s24 + 0)
.s22:
128f : a5 54 __ LDA T4 + 1 
1291 : 30 08 __ BMI $129b ; (nformf.s25 + 0)
.s1025:
1293 : d0 06 __ BNE $129b ; (nformf.s25 + 0)
.s1024:
1295 : a5 53 __ LDA T4 + 0 
1297 : c9 04 __ CMP #$04
1299 : 90 07 __ BCC $12a2 ; (nformf.s24 + 0)
.s25:
129b : a9 01 __ LDA #$01
129d : 85 59 __ STA T10 + 0 
129f : 4c 11 15 JMP $1511 ; (nformf.s30 + 0)
.s24:
12a2 : a5 59 __ LDA T10 + 0 
12a4 : d0 f9 __ BNE $129f ; (nformf.s25 + 4)
.s92:
12a6 : 24 54 __ BIT T4 + 1 
12a8 : 10 43 __ BPL $12ed ; (nformf.s34 + 0)
.s33:
12aa : a5 47 __ LDA T0 + 0 
12ac : 85 3b __ STA ACCU + 0 
12ae : a5 48 __ LDA T0 + 1 
12b0 : 85 3c __ STA ACCU + 1 
12b2 : a5 49 __ LDA T0 + 2 
12b4 : 85 3d __ STA ACCU + 2 
12b6 : a5 4a __ LDA T0 + 3 
12b8 : 85 3e __ STA ACCU + 3 
.l1081:
12ba : a9 00 __ LDA #$00
12bc : 85 23 __ STA WORK + 0 
12be : 85 24 __ STA WORK + 1 
12c0 : a9 20 __ LDA #$20
12c2 : 85 25 __ STA WORK + 2 
12c4 : a9 41 __ LDA #$41
12c6 : 85 26 __ STA WORK + 3 
12c8 : 20 21 16 JSR $1621 ; (freg + 20)
12cb : 20 07 18 JSR $1807 ; (crt_fdiv + 0)
12ce : 18 __ __ CLC
12cf : a5 53 __ LDA T4 + 0 
12d1 : 69 01 __ ADC #$01
12d3 : 85 53 __ STA T4 + 0 
12d5 : a5 54 __ LDA T4 + 1 
12d7 : 69 00 __ ADC #$00
12d9 : 85 54 __ STA T4 + 1 
12db : 30 dd __ BMI $12ba ; (nformf.l1081 + 0)
.s1082:
12dd : a5 3e __ LDA ACCU + 3 
12df : 85 4a __ STA T0 + 3 
12e1 : a5 3d __ LDA ACCU + 2 
12e3 : 85 49 __ STA T0 + 2 
12e5 : a5 3c __ LDA ACCU + 1 
12e7 : 85 48 __ STA T0 + 1 
12e9 : a5 3b __ LDA ACCU + 0 
12eb : 85 47 __ STA T0 + 0 
.s34:
12ed : 18 __ __ CLC
12ee : a5 51 __ LDA T3 + 0 
12f0 : 65 53 __ ADC T4 + 0 
12f2 : 18 __ __ CLC
12f3 : 69 01 __ ADC #$01
12f5 : 85 55 __ STA T5 + 0 
12f7 : c9 07 __ CMP #$07
12f9 : 90 14 __ BCC $130f ; (nformf.s35 + 0)
.s36:
12fb : ad 29 1b LDA $1b29 ; (fround5 + 24)
12fe : 85 4b __ STA T1 + 0 
1300 : ad 2a 1b LDA $1b2a ; (fround5 + 25)
1303 : 85 4c __ STA T1 + 1 
1305 : ad 2b 1b LDA $1b2b ; (fround5 + 26)
1308 : 85 4d __ STA T1 + 2 
130a : ad 2c 1b LDA $1b2c ; (fround5 + 27)
130d : b0 15 __ BCS $1324 ; (nformf.s319 + 0)
.s35:
130f : 0a __ __ ASL
1310 : 0a __ __ ASL
1311 : aa __ __ TAX
1312 : bd 0d 1b LDA $1b0d,x ; (divmod32 + 211)
1315 : 85 4b __ STA T1 + 0 
1317 : bd 0e 1b LDA $1b0e,x ; (divmod32 + 212)
131a : 85 4c __ STA T1 + 1 
131c : bd 0f 1b LDA $1b0f,x ; (divmod32 + 213)
131f : 85 4d __ STA T1 + 2 
1321 : bd 10 1b LDA $1b10,x ; (divmod32 + 214)
.s319:
1324 : 85 4e __ STA T1 + 3 
1326 : a5 47 __ LDA T0 + 0 
1328 : 85 3b __ STA ACCU + 0 
132a : a5 48 __ LDA T0 + 1 
132c : 85 3c __ STA ACCU + 1 
132e : a5 49 __ LDA T0 + 2 
1330 : 85 3d __ STA ACCU + 2 
1332 : a5 4a __ LDA T0 + 3 
1334 : 85 3e __ STA ACCU + 3 
1336 : a2 4b __ LDX #$4b
1338 : 20 11 16 JSR $1611 ; (freg + 4)
133b : 20 58 16 JSR $1658 ; (faddsub + 6)
133e : a5 3c __ LDA ACCU + 1 
1340 : 85 36 __ STA P9 ; (f + 1)
1342 : a5 3d __ LDA ACCU + 2 
1344 : 85 37 __ STA P10 ; (f + 2)
1346 : a6 3b __ LDX ACCU + 0 
1348 : a5 3e __ LDA ACCU + 3 
134a : 85 38 __ STA P11 ; (f + 3)
134c : 30 3a __ BMI $1388 ; (nformf.s31 + 0)
.s1011:
134e : c9 41 __ CMP #$41
1350 : d0 0d __ BNE $135f ; (nformf.s1015 + 0)
.s1012:
1352 : a5 37 __ LDA P10 ; (f + 2)
1354 : c9 20 __ CMP #$20
1356 : d0 07 __ BNE $135f ; (nformf.s1015 + 0)
.s1013:
1358 : a5 36 __ LDA P9 ; (f + 1)
135a : d0 03 __ BNE $135f ; (nformf.s1015 + 0)
.s1014:
135c : 8a __ __ TXA
135d : f0 02 __ BEQ $1361 ; (nformf.s38 + 0)
.s1015:
135f : 90 27 __ BCC $1388 ; (nformf.s31 + 0)
.s38:
1361 : a9 00 __ LDA #$00
1363 : 85 23 __ STA WORK + 0 
1365 : 85 24 __ STA WORK + 1 
1367 : a9 20 __ LDA #$20
1369 : 85 25 __ STA WORK + 2 
136b : a9 41 __ LDA #$41
136d : 85 26 __ STA WORK + 3 
136f : 20 21 16 JSR $1621 ; (freg + 20)
1372 : 20 07 18 JSR $1807 ; (crt_fdiv + 0)
1375 : a5 3c __ LDA ACCU + 1 
1377 : 85 36 __ STA P9 ; (f + 1)
1379 : a5 3d __ LDA ACCU + 2 
137b : 85 37 __ STA P10 ; (f + 2)
137d : a5 3e __ LDA ACCU + 3 
137f : 85 38 __ STA P11 ; (f + 3)
1381 : a6 51 __ LDX T3 + 0 
1383 : ca __ __ DEX
1384 : 86 56 __ STX T6 + 0 
1386 : a6 3b __ LDX ACCU + 0 
.s31:
1388 : 38 __ __ SEC
1389 : a5 55 __ LDA T5 + 0 
138b : e5 56 __ SBC T6 + 0 
138d : 85 51 __ STA T3 + 0 
138f : a9 14 __ LDA #$14
1391 : c5 55 __ CMP T5 + 0 
1393 : b0 02 __ BCS $1397 ; (nformf.s49 + 0)
.s47:
1395 : 85 55 __ STA T5 + 0 
.s49:
1397 : a5 51 __ LDA T3 + 0 
1399 : d0 08 __ BNE $13a3 ; (nformf.s91 + 0)
.s50:
139b : a9 30 __ LDA #$30
139d : a4 58 __ LDY T9 + 0 
139f : 91 33 __ STA (P6),y ; (str + 0)
13a1 : e6 58 __ INC T9 + 0 
.s91:
13a3 : a9 00 __ LDA #$00
13a5 : 85 5a __ STA T11 + 0 
13a7 : c5 51 __ CMP T3 + 0 
13a9 : f0 6f __ BEQ $141a ; (nformf.l57 + 0)
.s59:
13ab : c9 07 __ CMP #$07
13ad : 90 04 __ BCC $13b3 ; (nformf.s61 + 0)
.l60:
13af : a9 30 __ LDA #$30
13b1 : b0 55 __ BCS $1408 ; (nformf.l53 + 0)
.s61:
13b3 : 86 3b __ STX ACCU + 0 
13b5 : 86 47 __ STX T0 + 0 
13b7 : a5 36 __ LDA P9 ; (f + 1)
13b9 : 85 3c __ STA ACCU + 1 
13bb : 85 48 __ STA T0 + 1 
13bd : a5 37 __ LDA P10 ; (f + 2)
13bf : 85 3d __ STA ACCU + 2 
13c1 : 85 49 __ STA T0 + 2 
13c3 : a5 38 __ LDA P11 ; (f + 3)
13c5 : 85 3e __ STA ACCU + 3 
13c7 : 85 4a __ STA T0 + 3 
13c9 : 20 a1 19 JSR $19a1 ; (f32_to_i16 + 0)
13cc : a5 3b __ LDA ACCU + 0 
13ce : 85 57 __ STA T7 + 0 
13d0 : 20 ef 19 JSR $19ef ; (sint16_to_float + 0)
13d3 : a2 47 __ LDX #$47
13d5 : 20 11 16 JSR $1611 ; (freg + 4)
13d8 : a5 3e __ LDA ACCU + 3 
13da : 49 80 __ EOR #$80
13dc : 85 3e __ STA ACCU + 3 
13de : 20 58 16 JSR $1658 ; (faddsub + 6)
13e1 : a9 00 __ LDA #$00
13e3 : 85 23 __ STA WORK + 0 
13e5 : 85 24 __ STA WORK + 1 
13e7 : a9 20 __ LDA #$20
13e9 : 85 25 __ STA WORK + 2 
13eb : a9 41 __ LDA #$41
13ed : 85 26 __ STA WORK + 3 
13ef : 20 21 16 JSR $1621 ; (freg + 20)
13f2 : 20 3f 17 JSR $173f ; (crt_fmul + 0)
13f5 : a5 3c __ LDA ACCU + 1 
13f7 : 85 36 __ STA P9 ; (f + 1)
13f9 : a5 3d __ LDA ACCU + 2 
13fb : 85 37 __ STA P10 ; (f + 2)
13fd : a5 3e __ LDA ACCU + 3 
13ff : 85 38 __ STA P11 ; (f + 3)
1401 : 18 __ __ CLC
1402 : a5 57 __ LDA T7 + 0 
1404 : 69 30 __ ADC #$30
1406 : a6 3b __ LDX ACCU + 0 
.l53:
1408 : a4 58 __ LDY T9 + 0 
140a : 91 33 __ STA (P6),y ; (str + 0)
140c : e6 58 __ INC T9 + 0 
140e : e6 5a __ INC T11 + 0 
1410 : a5 5a __ LDA T11 + 0 
1412 : c5 55 __ CMP T5 + 0 
1414 : b0 14 __ BCS $142a ; (nformf.s56 + 0)
.s54:
1416 : c5 51 __ CMP T3 + 0 
1418 : d0 91 __ BNE $13ab ; (nformf.s59 + 0)
.l57:
141a : a9 2e __ LDA #$2e
141c : a4 58 __ LDY T9 + 0 
141e : 91 33 __ STA (P6),y ; (str + 0)
1420 : e6 58 __ INC T9 + 0 
1422 : a5 5a __ LDA T11 + 0 
1424 : c9 07 __ CMP #$07
1426 : 90 8b __ BCC $13b3 ; (nformf.s61 + 0)
1428 : b0 85 __ BCS $13af ; (nformf.l60 + 0)
.s56:
142a : a5 59 __ LDA T10 + 0 
142c : f0 66 __ BEQ $1494 ; (nformf.s9 + 0)
.s63:
142e : a0 03 __ LDY #$03
1430 : b1 4f __ LDA (T2 + 0),y 
1432 : 69 03 __ ADC #$03
1434 : a4 58 __ LDY T9 + 0 
1436 : 91 33 __ STA (P6),y ; (str + 0)
1438 : c8 __ __ INY
1439 : 84 58 __ STY T9 + 0 
143b : 24 54 __ BIT T4 + 1 
143d : 30 06 __ BMI $1445 ; (nformf.s66 + 0)
.s67:
143f : a9 2b __ LDA #$2b
1441 : 91 33 __ STA (P6),y ; (str + 0)
1443 : d0 11 __ BNE $1456 ; (nformf.s68 + 0)
.s66:
1445 : a9 2d __ LDA #$2d
1447 : 91 33 __ STA (P6),y ; (str + 0)
1449 : 38 __ __ SEC
144a : a9 00 __ LDA #$00
144c : e5 53 __ SBC T4 + 0 
144e : 85 53 __ STA T4 + 0 
1450 : a9 00 __ LDA #$00
1452 : e5 54 __ SBC T4 + 1 
1454 : 85 54 __ STA T4 + 1 
.s68:
1456 : e6 58 __ INC T9 + 0 
1458 : a5 53 __ LDA T4 + 0 
145a : 85 3b __ STA ACCU + 0 
145c : a5 54 __ LDA T4 + 1 
145e : 85 3c __ STA ACCU + 1 
1460 : a9 0a __ LDA #$0a
1462 : 85 23 __ STA WORK + 0 
1464 : a9 00 __ LDA #$00
1466 : 85 24 __ STA WORK + 1 
1468 : 20 b5 18 JSR $18b5 ; (divs16 + 0)
146b : 18 __ __ CLC
146c : a5 3b __ LDA ACCU + 0 
146e : 69 30 __ ADC #$30
1470 : a4 58 __ LDY T9 + 0 
1472 : 91 33 __ STA (P6),y ; (str + 0)
1474 : e6 58 __ INC T9 + 0 
1476 : a5 53 __ LDA T4 + 0 
1478 : 85 3b __ STA ACCU + 0 
147a : a5 54 __ LDA T4 + 1 
147c : 85 3c __ STA ACCU + 1 
147e : a9 0a __ LDA #$0a
1480 : 85 23 __ STA WORK + 0 
1482 : a9 00 __ LDA #$00
1484 : 85 24 __ STA WORK + 1 
1486 : 20 74 19 JSR $1974 ; (mods16 + 0)
1489 : 18 __ __ CLC
148a : a5 25 __ LDA WORK + 2 
148c : 69 30 __ ADC #$30
148e : a4 58 __ LDY T9 + 0 
1490 : 91 33 __ STA (P6),y ; (str + 0)
1492 : e6 58 __ INC T9 + 0 
.s9:
1494 : a5 58 __ LDA T9 + 0 
1496 : a0 01 __ LDY #$01
1498 : d1 31 __ CMP (P4),y ; (si + 0)
149a : b0 5f __ BCS $14fb ; (nformf.s1001 + 0)
.s69:
149c : a0 07 __ LDY #$07
149e : b1 31 __ LDA (P4),y ; (si + 0)
14a0 : f0 04 __ BEQ $14a6 ; (nformf.s73 + 0)
.s1083:
14a2 : a6 58 __ LDX T9 + 0 
14a4 : 90 5c __ BCC $1502 ; (nformf.l75 + 0)
.s73:
14a6 : a5 58 __ LDA T9 + 0 
14a8 : f0 32 __ BEQ $14dc ; (nformf.s82 + 0)
.s112:
14aa : a9 01 __ LDA #$01
14ac : 85 55 __ STA T5 + 0 
14ae : 85 4f __ STA T2 + 0 
14b0 : a6 34 __ LDX P7 ; (str + 1)
14b2 : 38 __ __ SEC
.l1116:
14b3 : a0 01 __ LDY #$01
14b5 : b1 31 __ LDA (P4),y ; (si + 0)
14b7 : e5 4f __ SBC T2 + 0 
14b9 : 85 51 __ STA T3 + 0 
14bb : 8a __ __ TXA
14bc : 69 ff __ ADC #$ff
14be : 85 52 __ STA T3 + 1 
14c0 : 38 __ __ SEC
14c1 : a5 58 __ LDA T9 + 0 
14c3 : e5 4f __ SBC T2 + 0 
14c5 : 85 53 __ STA T4 + 0 
14c7 : 8a __ __ TXA
14c8 : 69 ff __ ADC #$ff
14ca : 85 54 __ STA T4 + 1 
14cc : a4 33 __ LDY P6 ; (str + 0)
14ce : b1 53 __ LDA (T4 + 0),y 
14d0 : 91 51 __ STA (T3 + 0),y 
14d2 : e6 4f __ INC T2 + 0 
14d4 : e6 55 __ INC T5 + 0 
14d6 : a5 58 __ LDA T9 + 0 
14d8 : c5 55 __ CMP T5 + 0 
14da : b0 d7 __ BCS $14b3 ; (nformf.l1116 + 0)
.s82:
14dc : a9 00 __ LDA #$00
14de : 85 53 __ STA T4 + 0 
14e0 : 90 08 __ BCC $14ea ; (nformf.l83 + 0)
.s84:
14e2 : a9 20 __ LDA #$20
14e4 : a4 53 __ LDY T4 + 0 
14e6 : 91 33 __ STA (P6),y ; (str + 0)
14e8 : e6 53 __ INC T4 + 0 
.l83:
14ea : a0 01 __ LDY #$01
14ec : b1 31 __ LDA (P4),y ; (si + 0)
14ee : 38 __ __ SEC
14ef : e5 58 __ SBC T9 + 0 
14f1 : 90 ef __ BCC $14e2 ; (nformf.s84 + 0)
.s1005:
14f3 : c5 53 __ CMP T4 + 0 
14f5 : 90 02 __ BCC $14f9 ; (nformf.s74 + 0)
.s1118:
14f7 : d0 e9 __ BNE $14e2 ; (nformf.s84 + 0)
.s74:
14f9 : b1 31 __ LDA (P4),y ; (si + 0)
.s1001:
14fb : 85 3b __ STA ACCU + 0 
14fd : a9 00 __ LDA #$00
14ff : 85 3c __ STA ACCU + 1 
1501 : 60 __ __ RTS
.l75:
1502 : 8a __ __ TXA
1503 : a0 01 __ LDY #$01
1505 : d1 31 __ CMP (P4),y ; (si + 0)
1507 : b0 f0 __ BCS $14f9 ; (nformf.s74 + 0)
.s76:
1509 : a8 __ __ TAY
150a : a9 20 __ LDA #$20
150c : 91 33 __ STA (P6),y ; (str + 0)
150e : e8 __ __ INX
150f : 90 f1 __ BCC $1502 ; (nformf.l75 + 0)
.s30:
1511 : a5 55 __ LDA T5 + 0 
1513 : c9 07 __ CMP #$07
1515 : 90 14 __ BCC $152b ; (nformf.s41 + 0)
.s42:
1517 : ad 29 1b LDA $1b29 ; (fround5 + 24)
151a : 85 4b __ STA T1 + 0 
151c : ad 2a 1b LDA $1b2a ; (fround5 + 25)
151f : 85 4c __ STA T1 + 1 
1521 : ad 2b 1b LDA $1b2b ; (fround5 + 26)
1524 : 85 4d __ STA T1 + 2 
1526 : ad 2c 1b LDA $1b2c ; (fround5 + 27)
1529 : b0 15 __ BCS $1540 ; (nformf.s312 + 0)
.s41:
152b : 0a __ __ ASL
152c : 0a __ __ ASL
152d : aa __ __ TAX
152e : bd 0d 1b LDA $1b0d,x ; (divmod32 + 211)
1531 : 85 4b __ STA T1 + 0 
1533 : bd 0e 1b LDA $1b0e,x ; (divmod32 + 212)
1536 : 85 4c __ STA T1 + 1 
1538 : bd 0f 1b LDA $1b0f,x ; (divmod32 + 213)
153b : 85 4d __ STA T1 + 2 
153d : bd 10 1b LDA $1b10,x ; (divmod32 + 214)
.s312:
1540 : 85 4e __ STA T1 + 3 
1542 : a5 47 __ LDA T0 + 0 
1544 : 85 3b __ STA ACCU + 0 
1546 : a5 48 __ LDA T0 + 1 
1548 : 85 3c __ STA ACCU + 1 
154a : a5 49 __ LDA T0 + 2 
154c : 85 3d __ STA ACCU + 2 
154e : a5 4a __ LDA T0 + 3 
1550 : 85 3e __ STA ACCU + 3 
1552 : a2 4b __ LDX #$4b
1554 : 20 11 16 JSR $1611 ; (freg + 4)
1557 : 20 58 16 JSR $1658 ; (faddsub + 6)
155a : a5 3c __ LDA ACCU + 1 
155c : 85 36 __ STA P9 ; (f + 1)
155e : a5 3d __ LDA ACCU + 2 
1560 : 85 37 __ STA P10 ; (f + 2)
1562 : a6 3b __ LDX ACCU + 0 
1564 : a5 3e __ LDA ACCU + 3 
1566 : 85 38 __ STA P11 ; (f + 3)
1568 : 10 03 __ BPL $156d ; (nformf.s1019 + 0)
156a : 4c 88 13 JMP $1388 ; (nformf.s31 + 0)
.s1019:
156d : c9 41 __ CMP #$41
156f : d0 0d __ BNE $157e ; (nformf.s1023 + 0)
.s1020:
1571 : a5 37 __ LDA P10 ; (f + 2)
1573 : c9 20 __ CMP #$20
1575 : d0 07 __ BNE $157e ; (nformf.s1023 + 0)
.s1021:
1577 : a5 36 __ LDA P9 ; (f + 1)
1579 : d0 03 __ BNE $157e ; (nformf.s1023 + 0)
.s1022:
157b : 8a __ __ TXA
157c : f0 02 __ BEQ $1580 ; (nformf.s44 + 0)
.s1023:
157e : 90 ea __ BCC $156a ; (nformf.s312 + 42)
.s44:
1580 : a9 00 __ LDA #$00
1582 : 85 23 __ STA WORK + 0 
1584 : 85 24 __ STA WORK + 1 
1586 : a9 20 __ LDA #$20
1588 : 85 25 __ STA WORK + 2 
158a : a9 41 __ LDA #$41
158c : 85 26 __ STA WORK + 3 
158e : 20 21 16 JSR $1621 ; (freg + 20)
1591 : 20 07 18 JSR $1807 ; (crt_fdiv + 0)
1594 : a5 3c __ LDA ACCU + 1 
1596 : 85 36 __ STA P9 ; (f + 1)
1598 : a5 3d __ LDA ACCU + 2 
159a : 85 37 __ STA P10 ; (f + 2)
159c : a5 3e __ LDA ACCU + 3 
159e : 85 38 __ STA P11 ; (f + 3)
15a0 : a6 3b __ LDX ACCU + 0 
15a2 : e6 53 __ INC T4 + 0 
15a4 : d0 c4 __ BNE $156a ; (nformf.s312 + 42)
.s1121:
15a6 : e6 54 __ INC T4 + 1 
15a8 : 4c 88 13 JMP $1388 ; (nformf.s31 + 0)
.s7:
15ab : 85 4b __ STA T1 + 0 
15ad : a0 03 __ LDY #$03
15af : b1 31 __ LDA (P4),y ; (si + 0)
15b1 : 18 __ __ CLC
15b2 : 69 08 __ ADC #$08
15b4 : a4 47 __ LDY T0 + 0 
15b6 : 91 33 __ STA (P6),y ; (str + 0)
15b8 : 18 __ __ CLC
15b9 : a0 03 __ LDY #$03
15bb : b1 31 __ LDA (P4),y ; (si + 0)
15bd : 69 0d __ ADC #$0d
15bf : a4 47 __ LDY T0 + 0 
15c1 : c8 __ __ INY
15c2 : 91 33 __ STA (P6),y ; (str + 0)
15c4 : a0 03 __ LDY #$03
15c6 : b1 31 __ LDA (P4),y ; (si + 0)
15c8 : 18 __ __ CLC
15c9 : 69 05 __ ADC #$05
15cb : a4 4b __ LDY T1 + 0 
15cd : 91 33 __ STA (P6),y ; (str + 0)
15cf : 18 __ __ CLC
15d0 : a5 58 __ LDA T9 + 0 
15d2 : 69 03 __ ADC #$03
15d4 : 85 58 __ STA T9 + 0 
15d6 : 4c 94 14 JMP $1494 ; (nformf.s9 + 0)
.s300:
15d9 : 20 ef 15 JSR $15ef ; (isinf.s0 + 0)
15dc : aa __ __ TAX
15dd : a9 01 __ LDA #$01
15df : 85 58 __ STA T9 + 0 
15e1 : 8a __ __ TXA
15e2 : d0 03 __ BNE $15e7 ; (nformf.s226 + 0)
15e4 : 4c 11 11 JMP $1111 ; (nformf.s8 + 0)
.s226:
15e7 : a9 01 __ LDA #$01
15e9 : 85 47 __ STA T0 + 0 
15eb : a9 03 __ LDA #$03
15ed : d0 bc __ BNE $15ab ; (nformf.s7 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
.s0:
15ef : 06 2f __ ASL P2 ; (f + 2)
15f1 : a5 30 __ LDA P3 ; (f + 3)
15f3 : 2a __ __ ROL
15f4 : c9 ff __ CMP #$ff
15f6 : d0 03 __ BNE $15fb ; (isinf.s1003 + 0)
.s1002:
15f8 : a9 01 __ LDA #$01
15fa : 60 __ __ RTS
.s1003:
15fb : a9 00 __ LDA #$00
.s1001:
15fd : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
15fe : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
15ff : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
1600 : __ __ __ BYT 48 65 6c 6c 6f 20 57 6f 72 6c 64 0a 00          : Hello World..
--------------------------------------------------------------------
freg: ; freg
160d : b1 39 __ LDA (IP + 0),y 
160f : c8 __ __ INY
1610 : aa __ __ TAX
1611 : b5 00 __ LDA $00,x 
1613 : 85 23 __ STA WORK + 0 
1615 : b5 01 __ LDA $01,x 
1617 : 85 24 __ STA WORK + 1 
1619 : b5 02 __ LDA $02,x 
161b : 85 25 __ STA WORK + 2 
161d : b5 03 __ LDA $03,x 
161f : 85 26 __ STA WORK + 3 
1621 : a5 25 __ LDA WORK + 2 
1623 : 0a __ __ ASL
1624 : a5 26 __ LDA WORK + 3 
1626 : 2a __ __ ROL
1627 : 85 28 __ STA WORK + 5 
1629 : f0 06 __ BEQ $1631 ; (freg + 36)
162b : a5 25 __ LDA WORK + 2 
162d : 09 80 __ ORA #$80
162f : 85 25 __ STA WORK + 2 
1631 : a5 3d __ LDA ACCU + 2 
1633 : 0a __ __ ASL
1634 : a5 3e __ LDA ACCU + 3 
1636 : 2a __ __ ROL
1637 : 85 27 __ STA WORK + 4 
1639 : f0 06 __ BEQ $1641 ; (freg + 52)
163b : a5 3d __ LDA ACCU + 2 
163d : 09 80 __ ORA #$80
163f : 85 3d __ STA ACCU + 2 
1641 : 60 __ __ RTS
1642 : 06 3e __ ASL ACCU + 3 
1644 : a5 27 __ LDA WORK + 4 
1646 : 6a __ __ ROR
1647 : 85 3e __ STA ACCU + 3 
1649 : b0 06 __ BCS $1651 ; (freg + 68)
164b : a5 3d __ LDA ACCU + 2 
164d : 29 7f __ AND #$7f
164f : 85 3d __ STA ACCU + 2 
1651 : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
1652 : a5 26 __ LDA WORK + 3 
1654 : 49 80 __ EOR #$80
1656 : 85 26 __ STA WORK + 3 
1658 : a9 ff __ LDA #$ff
165a : c5 27 __ CMP WORK + 4 
165c : f0 04 __ BEQ $1662 ; (faddsub + 16)
165e : c5 28 __ CMP WORK + 5 
1660 : d0 11 __ BNE $1673 ; (faddsub + 33)
1662 : a5 3e __ LDA ACCU + 3 
1664 : 09 7f __ ORA #$7f
1666 : 85 3e __ STA ACCU + 3 
1668 : a9 80 __ LDA #$80
166a : 85 3d __ STA ACCU + 2 
166c : a9 00 __ LDA #$00
166e : 85 3b __ STA ACCU + 0 
1670 : 85 3c __ STA ACCU + 1 
1672 : 60 __ __ RTS
1673 : 38 __ __ SEC
1674 : a5 27 __ LDA WORK + 4 
1676 : e5 28 __ SBC WORK + 5 
1678 : f0 38 __ BEQ $16b2 ; (faddsub + 96)
167a : aa __ __ TAX
167b : b0 25 __ BCS $16a2 ; (faddsub + 80)
167d : e0 e9 __ CPX #$e9
167f : b0 0e __ BCS $168f ; (faddsub + 61)
1681 : a5 28 __ LDA WORK + 5 
1683 : 85 27 __ STA WORK + 4 
1685 : a9 00 __ LDA #$00
1687 : 85 3b __ STA ACCU + 0 
1689 : 85 3c __ STA ACCU + 1 
168b : 85 3d __ STA ACCU + 2 
168d : f0 23 __ BEQ $16b2 ; (faddsub + 96)
168f : a5 3d __ LDA ACCU + 2 
1691 : 4a __ __ LSR
1692 : 66 3c __ ROR ACCU + 1 
1694 : 66 3b __ ROR ACCU + 0 
1696 : e8 __ __ INX
1697 : d0 f8 __ BNE $1691 ; (faddsub + 63)
1699 : 85 3d __ STA ACCU + 2 
169b : a5 28 __ LDA WORK + 5 
169d : 85 27 __ STA WORK + 4 
169f : 4c b2 16 JMP $16b2 ; (faddsub + 96)
16a2 : e0 18 __ CPX #$18
16a4 : b0 33 __ BCS $16d9 ; (faddsub + 135)
16a6 : a5 25 __ LDA WORK + 2 
16a8 : 4a __ __ LSR
16a9 : 66 24 __ ROR WORK + 1 
16ab : 66 23 __ ROR WORK + 0 
16ad : ca __ __ DEX
16ae : d0 f8 __ BNE $16a8 ; (faddsub + 86)
16b0 : 85 25 __ STA WORK + 2 
16b2 : a5 3e __ LDA ACCU + 3 
16b4 : 29 80 __ AND #$80
16b6 : 85 3e __ STA ACCU + 3 
16b8 : 45 26 __ EOR WORK + 3 
16ba : 30 31 __ BMI $16ed ; (faddsub + 155)
16bc : 18 __ __ CLC
16bd : a5 3b __ LDA ACCU + 0 
16bf : 65 23 __ ADC WORK + 0 
16c1 : 85 3b __ STA ACCU + 0 
16c3 : a5 3c __ LDA ACCU + 1 
16c5 : 65 24 __ ADC WORK + 1 
16c7 : 85 3c __ STA ACCU + 1 
16c9 : a5 3d __ LDA ACCU + 2 
16cb : 65 25 __ ADC WORK + 2 
16cd : 85 3d __ STA ACCU + 2 
16cf : 90 08 __ BCC $16d9 ; (faddsub + 135)
16d1 : 66 3d __ ROR ACCU + 2 
16d3 : 66 3c __ ROR ACCU + 1 
16d5 : 66 3b __ ROR ACCU + 0 
16d7 : e6 27 __ INC WORK + 4 
16d9 : a5 27 __ LDA WORK + 4 
16db : c9 ff __ CMP #$ff
16dd : f0 83 __ BEQ $1662 ; (faddsub + 16)
16df : 4a __ __ LSR
16e0 : 05 3e __ ORA ACCU + 3 
16e2 : 85 3e __ STA ACCU + 3 
16e4 : b0 06 __ BCS $16ec ; (faddsub + 154)
16e6 : a5 3d __ LDA ACCU + 2 
16e8 : 29 7f __ AND #$7f
16ea : 85 3d __ STA ACCU + 2 
16ec : 60 __ __ RTS
16ed : 38 __ __ SEC
16ee : a5 3b __ LDA ACCU + 0 
16f0 : e5 23 __ SBC WORK + 0 
16f2 : 85 3b __ STA ACCU + 0 
16f4 : a5 3c __ LDA ACCU + 1 
16f6 : e5 24 __ SBC WORK + 1 
16f8 : 85 3c __ STA ACCU + 1 
16fa : a5 3d __ LDA ACCU + 2 
16fc : e5 25 __ SBC WORK + 2 
16fe : 85 3d __ STA ACCU + 2 
1700 : b0 19 __ BCS $171b ; (faddsub + 201)
1702 : 38 __ __ SEC
1703 : a9 00 __ LDA #$00
1705 : e5 3b __ SBC ACCU + 0 
1707 : 85 3b __ STA ACCU + 0 
1709 : a9 00 __ LDA #$00
170b : e5 3c __ SBC ACCU + 1 
170d : 85 3c __ STA ACCU + 1 
170f : a9 00 __ LDA #$00
1711 : e5 3d __ SBC ACCU + 2 
1713 : 85 3d __ STA ACCU + 2 
1715 : a5 3e __ LDA ACCU + 3 
1717 : 49 80 __ EOR #$80
1719 : 85 3e __ STA ACCU + 3 
171b : a5 3d __ LDA ACCU + 2 
171d : 30 ba __ BMI $16d9 ; (faddsub + 135)
171f : 05 3c __ ORA ACCU + 1 
1721 : 05 3b __ ORA ACCU + 0 
1723 : f0 0f __ BEQ $1734 ; (faddsub + 226)
1725 : c6 27 __ DEC WORK + 4 
1727 : f0 0b __ BEQ $1734 ; (faddsub + 226)
1729 : 06 3b __ ASL ACCU + 0 
172b : 26 3c __ ROL ACCU + 1 
172d : 26 3d __ ROL ACCU + 2 
172f : 10 f4 __ BPL $1725 ; (faddsub + 211)
1731 : 4c d9 16 JMP $16d9 ; (faddsub + 135)
1734 : a9 00 __ LDA #$00
1736 : 85 3b __ STA ACCU + 0 
1738 : 85 3c __ STA ACCU + 1 
173a : 85 3d __ STA ACCU + 2 
173c : 85 3e __ STA ACCU + 3 
173e : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
173f : a5 3b __ LDA ACCU + 0 
1741 : 05 3c __ ORA ACCU + 1 
1743 : 05 3d __ ORA ACCU + 2 
1745 : f0 0e __ BEQ $1755 ; (crt_fmul + 22)
1747 : a5 23 __ LDA WORK + 0 
1749 : 05 24 __ ORA WORK + 1 
174b : 05 25 __ ORA WORK + 2 
174d : d0 09 __ BNE $1758 ; (crt_fmul + 25)
174f : 85 3b __ STA ACCU + 0 
1751 : 85 3c __ STA ACCU + 1 
1753 : 85 3d __ STA ACCU + 2 
1755 : 85 3e __ STA ACCU + 3 
1757 : 60 __ __ RTS
1758 : a5 3e __ LDA ACCU + 3 
175a : 45 26 __ EOR WORK + 3 
175c : 29 80 __ AND #$80
175e : 85 3e __ STA ACCU + 3 
1760 : a9 ff __ LDA #$ff
1762 : c5 27 __ CMP WORK + 4 
1764 : f0 42 __ BEQ $17a8 ; (crt_fmul + 105)
1766 : c5 28 __ CMP WORK + 5 
1768 : f0 3e __ BEQ $17a8 ; (crt_fmul + 105)
176a : a9 00 __ LDA #$00
176c : 85 29 __ STA WORK + 6 
176e : 85 2a __ STA WORK + 7 
1770 : 85 2b __ STA WORK + 8 
1772 : a4 3b __ LDY ACCU + 0 
1774 : a5 23 __ LDA WORK + 0 
1776 : d0 06 __ BNE $177e ; (crt_fmul + 63)
1778 : a5 24 __ LDA WORK + 1 
177a : f0 0a __ BEQ $1786 ; (crt_fmul + 71)
177c : d0 05 __ BNE $1783 ; (crt_fmul + 68)
177e : 20 d9 17 JSR $17d9 ; (crt_fmul8 + 0)
1781 : a5 24 __ LDA WORK + 1 
1783 : 20 d9 17 JSR $17d9 ; (crt_fmul8 + 0)
1786 : a5 25 __ LDA WORK + 2 
1788 : 20 d9 17 JSR $17d9 ; (crt_fmul8 + 0)
178b : 38 __ __ SEC
178c : a5 2b __ LDA WORK + 8 
178e : 30 06 __ BMI $1796 ; (crt_fmul + 87)
1790 : 06 29 __ ASL WORK + 6 
1792 : 26 2a __ ROL WORK + 7 
1794 : 2a __ __ ROL
1795 : 18 __ __ CLC
1796 : 29 7f __ AND #$7f
1798 : 85 2b __ STA WORK + 8 
179a : a5 27 __ LDA WORK + 4 
179c : 65 28 __ ADC WORK + 5 
179e : 90 19 __ BCC $17b9 ; (crt_fmul + 122)
17a0 : e9 7f __ SBC #$7f
17a2 : b0 04 __ BCS $17a8 ; (crt_fmul + 105)
17a4 : c9 ff __ CMP #$ff
17a6 : d0 15 __ BNE $17bd ; (crt_fmul + 126)
17a8 : a5 3e __ LDA ACCU + 3 
17aa : 09 7f __ ORA #$7f
17ac : 85 3e __ STA ACCU + 3 
17ae : a9 80 __ LDA #$80
17b0 : 85 3d __ STA ACCU + 2 
17b2 : a9 00 __ LDA #$00
17b4 : 85 3b __ STA ACCU + 0 
17b6 : 85 3c __ STA ACCU + 1 
17b8 : 60 __ __ RTS
17b9 : e9 7e __ SBC #$7e
17bb : 90 15 __ BCC $17d2 ; (crt_fmul + 147)
17bd : 4a __ __ LSR
17be : 05 3e __ ORA ACCU + 3 
17c0 : 85 3e __ STA ACCU + 3 
17c2 : a9 00 __ LDA #$00
17c4 : 6a __ __ ROR
17c5 : 05 2b __ ORA WORK + 8 
17c7 : 85 3d __ STA ACCU + 2 
17c9 : a5 2a __ LDA WORK + 7 
17cb : 85 3c __ STA ACCU + 1 
17cd : a5 29 __ LDA WORK + 6 
17cf : 85 3b __ STA ACCU + 0 
17d1 : 60 __ __ RTS
17d2 : a9 00 __ LDA #$00
17d4 : 85 3e __ STA ACCU + 3 
17d6 : f0 d8 __ BEQ $17b0 ; (crt_fmul + 113)
17d8 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
17d9 : 38 __ __ SEC
17da : 6a __ __ ROR
17db : 90 1e __ BCC $17fb ; (crt_fmul8 + 34)
17dd : aa __ __ TAX
17de : 18 __ __ CLC
17df : 98 __ __ TYA
17e0 : 65 29 __ ADC WORK + 6 
17e2 : 85 29 __ STA WORK + 6 
17e4 : a5 2a __ LDA WORK + 7 
17e6 : 65 3c __ ADC ACCU + 1 
17e8 : 85 2a __ STA WORK + 7 
17ea : a5 2b __ LDA WORK + 8 
17ec : 65 3d __ ADC ACCU + 2 
17ee : 6a __ __ ROR
17ef : 85 2b __ STA WORK + 8 
17f1 : 8a __ __ TXA
17f2 : 66 2a __ ROR WORK + 7 
17f4 : 66 29 __ ROR WORK + 6 
17f6 : 4a __ __ LSR
17f7 : f0 0d __ BEQ $1806 ; (crt_fmul8 + 45)
17f9 : b0 e2 __ BCS $17dd ; (crt_fmul8 + 4)
17fb : 66 2b __ ROR WORK + 8 
17fd : 66 2a __ ROR WORK + 7 
17ff : 66 29 __ ROR WORK + 6 
1801 : 4a __ __ LSR
1802 : 90 f7 __ BCC $17fb ; (crt_fmul8 + 34)
1804 : d0 d7 __ BNE $17dd ; (crt_fmul8 + 4)
1806 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
1807 : a5 3b __ LDA ACCU + 0 
1809 : 05 3c __ ORA ACCU + 1 
180b : 05 3d __ ORA ACCU + 2 
180d : d0 03 __ BNE $1812 ; (crt_fdiv + 11)
180f : 85 3e __ STA ACCU + 3 
1811 : 60 __ __ RTS
1812 : a5 3e __ LDA ACCU + 3 
1814 : 45 26 __ EOR WORK + 3 
1816 : 29 80 __ AND #$80
1818 : 85 3e __ STA ACCU + 3 
181a : a5 28 __ LDA WORK + 5 
181c : f0 62 __ BEQ $1880 ; (crt_fdiv + 121)
181e : a5 27 __ LDA WORK + 4 
1820 : c9 ff __ CMP #$ff
1822 : f0 5c __ BEQ $1880 ; (crt_fdiv + 121)
1824 : a9 00 __ LDA #$00
1826 : 85 29 __ STA WORK + 6 
1828 : 85 2a __ STA WORK + 7 
182a : 85 2b __ STA WORK + 8 
182c : a2 18 __ LDX #$18
182e : a5 3b __ LDA ACCU + 0 
1830 : c5 23 __ CMP WORK + 0 
1832 : a5 3c __ LDA ACCU + 1 
1834 : e5 24 __ SBC WORK + 1 
1836 : a5 3d __ LDA ACCU + 2 
1838 : e5 25 __ SBC WORK + 2 
183a : 90 13 __ BCC $184f ; (crt_fdiv + 72)
183c : a5 3b __ LDA ACCU + 0 
183e : e5 23 __ SBC WORK + 0 
1840 : 85 3b __ STA ACCU + 0 
1842 : a5 3c __ LDA ACCU + 1 
1844 : e5 24 __ SBC WORK + 1 
1846 : 85 3c __ STA ACCU + 1 
1848 : a5 3d __ LDA ACCU + 2 
184a : e5 25 __ SBC WORK + 2 
184c : 85 3d __ STA ACCU + 2 
184e : 38 __ __ SEC
184f : 26 29 __ ROL WORK + 6 
1851 : 26 2a __ ROL WORK + 7 
1853 : 26 2b __ ROL WORK + 8 
1855 : ca __ __ DEX
1856 : f0 0a __ BEQ $1862 ; (crt_fdiv + 91)
1858 : 06 3b __ ASL ACCU + 0 
185a : 26 3c __ ROL ACCU + 1 
185c : 26 3d __ ROL ACCU + 2 
185e : b0 dc __ BCS $183c ; (crt_fdiv + 53)
1860 : 90 cc __ BCC $182e ; (crt_fdiv + 39)
1862 : 38 __ __ SEC
1863 : a5 2b __ LDA WORK + 8 
1865 : 30 06 __ BMI $186d ; (crt_fdiv + 102)
1867 : 06 29 __ ASL WORK + 6 
1869 : 26 2a __ ROL WORK + 7 
186b : 2a __ __ ROL
186c : 18 __ __ CLC
186d : 29 7f __ AND #$7f
186f : 85 2b __ STA WORK + 8 
1871 : a5 27 __ LDA WORK + 4 
1873 : e5 28 __ SBC WORK + 5 
1875 : 90 1a __ BCC $1891 ; (crt_fdiv + 138)
1877 : 18 __ __ CLC
1878 : 69 7f __ ADC #$7f
187a : b0 04 __ BCS $1880 ; (crt_fdiv + 121)
187c : c9 ff __ CMP #$ff
187e : d0 15 __ BNE $1895 ; (crt_fdiv + 142)
1880 : a5 3e __ LDA ACCU + 3 
1882 : 09 7f __ ORA #$7f
1884 : 85 3e __ STA ACCU + 3 
1886 : a9 80 __ LDA #$80
1888 : 85 3d __ STA ACCU + 2 
188a : a9 00 __ LDA #$00
188c : 85 3c __ STA ACCU + 1 
188e : 85 3b __ STA ACCU + 0 
1890 : 60 __ __ RTS
1891 : 69 7f __ ADC #$7f
1893 : 90 15 __ BCC $18aa ; (crt_fdiv + 163)
1895 : 4a __ __ LSR
1896 : 05 3e __ ORA ACCU + 3 
1898 : 85 3e __ STA ACCU + 3 
189a : a9 00 __ LDA #$00
189c : 6a __ __ ROR
189d : 05 2b __ ORA WORK + 8 
189f : 85 3d __ STA ACCU + 2 
18a1 : a5 2a __ LDA WORK + 7 
18a3 : 85 3c __ STA ACCU + 1 
18a5 : a5 29 __ LDA WORK + 6 
18a7 : 85 3b __ STA ACCU + 0 
18a9 : 60 __ __ RTS
18aa : a9 00 __ LDA #$00
18ac : 85 3e __ STA ACCU + 3 
18ae : 85 3d __ STA ACCU + 2 
18b0 : 85 3c __ STA ACCU + 1 
18b2 : 85 3b __ STA ACCU + 0 
18b4 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
18b5 : 24 3c __ BIT ACCU + 1 
18b7 : 10 0d __ BPL $18c6 ; (divs16 + 17)
18b9 : 20 d3 18 JSR $18d3 ; (negaccu + 0)
18bc : 24 24 __ BIT WORK + 1 
18be : 10 0d __ BPL $18cd ; (divs16 + 24)
18c0 : 20 e1 18 JSR $18e1 ; (negtmp + 0)
18c3 : 4c ef 18 JMP $18ef ; (divmod + 0)
18c6 : 24 24 __ BIT WORK + 1 
18c8 : 10 f9 __ BPL $18c3 ; (divs16 + 14)
18ca : 20 e1 18 JSR $18e1 ; (negtmp + 0)
18cd : 20 ef 18 JSR $18ef ; (divmod + 0)
18d0 : 4c d3 18 JMP $18d3 ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
18d3 : 38 __ __ SEC
18d4 : a9 00 __ LDA #$00
18d6 : e5 3b __ SBC ACCU + 0 
18d8 : 85 3b __ STA ACCU + 0 
18da : a9 00 __ LDA #$00
18dc : e5 3c __ SBC ACCU + 1 
18de : 85 3c __ STA ACCU + 1 
18e0 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
18e1 : 38 __ __ SEC
18e2 : a9 00 __ LDA #$00
18e4 : e5 23 __ SBC WORK + 0 
18e6 : 85 23 __ STA WORK + 0 
18e8 : a9 00 __ LDA #$00
18ea : e5 24 __ SBC WORK + 1 
18ec : 85 24 __ STA WORK + 1 
18ee : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
18ef : a5 3c __ LDA ACCU + 1 
18f1 : d0 31 __ BNE $1924 ; (divmod + 53)
18f3 : a5 24 __ LDA WORK + 1 
18f5 : d0 1e __ BNE $1915 ; (divmod + 38)
18f7 : 85 26 __ STA WORK + 3 
18f9 : a2 04 __ LDX #$04
18fb : 06 3b __ ASL ACCU + 0 
18fd : 2a __ __ ROL
18fe : c5 23 __ CMP WORK + 0 
1900 : 90 02 __ BCC $1904 ; (divmod + 21)
1902 : e5 23 __ SBC WORK + 0 
1904 : 26 3b __ ROL ACCU + 0 
1906 : 2a __ __ ROL
1907 : c5 23 __ CMP WORK + 0 
1909 : 90 02 __ BCC $190d ; (divmod + 30)
190b : e5 23 __ SBC WORK + 0 
190d : 26 3b __ ROL ACCU + 0 
190f : ca __ __ DEX
1910 : d0 eb __ BNE $18fd ; (divmod + 14)
1912 : 85 25 __ STA WORK + 2 
1914 : 60 __ __ RTS
1915 : a5 3b __ LDA ACCU + 0 
1917 : 85 25 __ STA WORK + 2 
1919 : a5 3c __ LDA ACCU + 1 
191b : 85 26 __ STA WORK + 3 
191d : a9 00 __ LDA #$00
191f : 85 3b __ STA ACCU + 0 
1921 : 85 3c __ STA ACCU + 1 
1923 : 60 __ __ RTS
1924 : a5 24 __ LDA WORK + 1 
1926 : d0 1f __ BNE $1947 ; (divmod + 88)
1928 : a5 23 __ LDA WORK + 0 
192a : 30 1b __ BMI $1947 ; (divmod + 88)
192c : a9 00 __ LDA #$00
192e : 85 26 __ STA WORK + 3 
1930 : a2 10 __ LDX #$10
1932 : 06 3b __ ASL ACCU + 0 
1934 : 26 3c __ ROL ACCU + 1 
1936 : 2a __ __ ROL
1937 : c5 23 __ CMP WORK + 0 
1939 : 90 02 __ BCC $193d ; (divmod + 78)
193b : e5 23 __ SBC WORK + 0 
193d : 26 3b __ ROL ACCU + 0 
193f : 26 3c __ ROL ACCU + 1 
1941 : ca __ __ DEX
1942 : d0 f2 __ BNE $1936 ; (divmod + 71)
1944 : 85 25 __ STA WORK + 2 
1946 : 60 __ __ RTS
1947 : a9 00 __ LDA #$00
1949 : 85 25 __ STA WORK + 2 
194b : 85 26 __ STA WORK + 3 
194d : 84 22 __ STY $22 
194f : a0 10 __ LDY #$10
1951 : 18 __ __ CLC
1952 : 26 3b __ ROL ACCU + 0 
1954 : 26 3c __ ROL ACCU + 1 
1956 : 26 25 __ ROL WORK + 2 
1958 : 26 26 __ ROL WORK + 3 
195a : 38 __ __ SEC
195b : a5 25 __ LDA WORK + 2 
195d : e5 23 __ SBC WORK + 0 
195f : aa __ __ TAX
1960 : a5 26 __ LDA WORK + 3 
1962 : e5 24 __ SBC WORK + 1 
1964 : 90 04 __ BCC $196a ; (divmod + 123)
1966 : 86 25 __ STX WORK + 2 
1968 : 85 26 __ STA WORK + 3 
196a : 88 __ __ DEY
196b : d0 e5 __ BNE $1952 ; (divmod + 99)
196d : 26 3b __ ROL ACCU + 0 
196f : 26 3c __ ROL ACCU + 1 
1971 : a4 22 __ LDY $22 
1973 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
1974 : 24 3c __ BIT ACCU + 1 
1976 : 10 10 __ BPL $1988 ; (mods16 + 20)
1978 : 20 d3 18 JSR $18d3 ; (negaccu + 0)
197b : 24 24 __ BIT WORK + 1 
197d : 10 03 __ BPL $1982 ; (mods16 + 14)
197f : 20 e1 18 JSR $18e1 ; (negtmp + 0)
1982 : 20 ef 18 JSR $18ef ; (divmod + 0)
1985 : 4c 93 19 JMP $1993 ; (negtmpb + 0)
1988 : 24 24 __ BIT WORK + 1 
198a : 10 03 __ BPL $198f ; (mods16 + 27)
198c : 20 e1 18 JSR $18e1 ; (negtmp + 0)
198f : 4c ef 18 JMP $18ef ; (divmod + 0)
1992 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
1993 : 38 __ __ SEC
1994 : a9 00 __ LDA #$00
1996 : e5 25 __ SBC WORK + 2 
1998 : 85 25 __ STA WORK + 2 
199a : a9 00 __ LDA #$00
199c : e5 26 __ SBC WORK + 3 
199e : 85 26 __ STA WORK + 3 
19a0 : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
19a1 : 20 31 16 JSR $1631 ; (freg + 36)
19a4 : a5 27 __ LDA WORK + 4 
19a6 : c9 7f __ CMP #$7f
19a8 : b0 07 __ BCS $19b1 ; (f32_to_i16 + 16)
19aa : a9 00 __ LDA #$00
19ac : 85 3b __ STA ACCU + 0 
19ae : 85 3c __ STA ACCU + 1 
19b0 : 60 __ __ RTS
19b1 : 38 __ __ SEC
19b2 : e9 8e __ SBC #$8e
19b4 : 90 16 __ BCC $19cc ; (f32_to_i16 + 43)
19b6 : 24 3e __ BIT ACCU + 3 
19b8 : 30 09 __ BMI $19c3 ; (f32_to_i16 + 34)
19ba : a9 ff __ LDA #$ff
19bc : 85 3b __ STA ACCU + 0 
19be : a9 7f __ LDA #$7f
19c0 : 85 3c __ STA ACCU + 1 
19c2 : 60 __ __ RTS
19c3 : a9 00 __ LDA #$00
19c5 : 85 3b __ STA ACCU + 0 
19c7 : a9 80 __ LDA #$80
19c9 : 85 3c __ STA ACCU + 1 
19cb : 60 __ __ RTS
19cc : aa __ __ TAX
19cd : 46 3d __ LSR ACCU + 2 
19cf : 66 3c __ ROR ACCU + 1 
19d1 : e8 __ __ INX
19d2 : d0 f9 __ BNE $19cd ; (f32_to_i16 + 44)
19d4 : 24 3e __ BIT ACCU + 3 
19d6 : 10 0e __ BPL $19e6 ; (f32_to_i16 + 69)
19d8 : 38 __ __ SEC
19d9 : a9 00 __ LDA #$00
19db : e5 3c __ SBC ACCU + 1 
19dd : 85 3b __ STA ACCU + 0 
19df : a9 00 __ LDA #$00
19e1 : e5 3d __ SBC ACCU + 2 
19e3 : 85 3c __ STA ACCU + 1 
19e5 : 60 __ __ RTS
19e6 : a5 3c __ LDA ACCU + 1 
19e8 : 85 3b __ STA ACCU + 0 
19ea : a5 3d __ LDA ACCU + 2 
19ec : 85 3c __ STA ACCU + 1 
19ee : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
19ef : 24 3c __ BIT ACCU + 1 
19f1 : 30 03 __ BMI $19f6 ; (sint16_to_float + 7)
19f3 : 4c 0d 1a JMP $1a0d ; (uint16_to_float + 0)
19f6 : 38 __ __ SEC
19f7 : a9 00 __ LDA #$00
19f9 : e5 3b __ SBC ACCU + 0 
19fb : 85 3b __ STA ACCU + 0 
19fd : a9 00 __ LDA #$00
19ff : e5 3c __ SBC ACCU + 1 
1a01 : 85 3c __ STA ACCU + 1 
1a03 : 20 0d 1a JSR $1a0d ; (uint16_to_float + 0)
1a06 : a5 3e __ LDA ACCU + 3 
1a08 : 09 80 __ ORA #$80
1a0a : 85 3e __ STA ACCU + 3 
1a0c : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
1a0d : a5 3b __ LDA ACCU + 0 
1a0f : 05 3c __ ORA ACCU + 1 
1a11 : d0 05 __ BNE $1a18 ; (uint16_to_float + 11)
1a13 : 85 3d __ STA ACCU + 2 
1a15 : 85 3e __ STA ACCU + 3 
1a17 : 60 __ __ RTS
1a18 : a2 8e __ LDX #$8e
1a1a : a5 3c __ LDA ACCU + 1 
1a1c : 30 06 __ BMI $1a24 ; (uint16_to_float + 23)
1a1e : ca __ __ DEX
1a1f : 06 3b __ ASL ACCU + 0 
1a21 : 2a __ __ ROL
1a22 : 10 fa __ BPL $1a1e ; (uint16_to_float + 17)
1a24 : 29 7f __ AND #$7f
1a26 : 85 3d __ STA ACCU + 2 
1a28 : a5 3b __ LDA ACCU + 0 
1a2a : 85 3c __ STA ACCU + 1 
1a2c : 8a __ __ TXA
1a2d : 4a __ __ LSR
1a2e : 85 3e __ STA ACCU + 3 
1a30 : a9 00 __ LDA #$00
1a32 : 85 3b __ STA ACCU + 0 
1a34 : 6a __ __ ROR
1a35 : 05 3d __ ORA ACCU + 2 
1a37 : 85 3d __ STA ACCU + 2 
1a39 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
1a3a : 84 22 __ STY $22 
1a3c : a0 20 __ LDY #$20
1a3e : a9 00 __ LDA #$00
1a40 : 85 27 __ STA WORK + 4 
1a42 : 85 28 __ STA WORK + 5 
1a44 : 85 29 __ STA WORK + 6 
1a46 : 85 2a __ STA WORK + 7 
1a48 : a5 25 __ LDA WORK + 2 
1a4a : 05 26 __ ORA WORK + 3 
1a4c : d0 78 __ BNE $1ac6 ; (divmod32 + 140)
1a4e : a5 24 __ LDA WORK + 1 
1a50 : d0 27 __ BNE $1a79 ; (divmod32 + 63)
1a52 : 18 __ __ CLC
1a53 : 26 3b __ ROL ACCU + 0 
1a55 : 26 3c __ ROL ACCU + 1 
1a57 : 26 3d __ ROL ACCU + 2 
1a59 : 26 3e __ ROL ACCU + 3 
1a5b : 2a __ __ ROL
1a5c : 90 05 __ BCC $1a63 ; (divmod32 + 41)
1a5e : e5 23 __ SBC WORK + 0 
1a60 : 38 __ __ SEC
1a61 : b0 06 __ BCS $1a69 ; (divmod32 + 47)
1a63 : c5 23 __ CMP WORK + 0 
1a65 : 90 02 __ BCC $1a69 ; (divmod32 + 47)
1a67 : e5 23 __ SBC WORK + 0 
1a69 : 88 __ __ DEY
1a6a : d0 e7 __ BNE $1a53 ; (divmod32 + 25)
1a6c : 85 27 __ STA WORK + 4 
1a6e : 26 3b __ ROL ACCU + 0 
1a70 : 26 3c __ ROL ACCU + 1 
1a72 : 26 3d __ ROL ACCU + 2 
1a74 : 26 3e __ ROL ACCU + 3 
1a76 : a4 22 __ LDY $22 
1a78 : 60 __ __ RTS
1a79 : a5 3e __ LDA ACCU + 3 
1a7b : d0 10 __ BNE $1a8d ; (divmod32 + 83)
1a7d : a6 3d __ LDX ACCU + 2 
1a7f : 86 3e __ STX ACCU + 3 
1a81 : a6 3c __ LDX ACCU + 1 
1a83 : 86 3d __ STX ACCU + 2 
1a85 : a6 3b __ LDX ACCU + 0 
1a87 : 86 3c __ STX ACCU + 1 
1a89 : 85 3b __ STA ACCU + 0 
1a8b : a0 18 __ LDY #$18
1a8d : 18 __ __ CLC
1a8e : 26 3b __ ROL ACCU + 0 
1a90 : 26 3c __ ROL ACCU + 1 
1a92 : 26 3d __ ROL ACCU + 2 
1a94 : 26 3e __ ROL ACCU + 3 
1a96 : 26 27 __ ROL WORK + 4 
1a98 : 26 28 __ ROL WORK + 5 
1a9a : 90 0c __ BCC $1aa8 ; (divmod32 + 110)
1a9c : a5 27 __ LDA WORK + 4 
1a9e : e5 23 __ SBC WORK + 0 
1aa0 : aa __ __ TAX
1aa1 : a5 28 __ LDA WORK + 5 
1aa3 : e5 24 __ SBC WORK + 1 
1aa5 : 38 __ __ SEC
1aa6 : b0 0c __ BCS $1ab4 ; (divmod32 + 122)
1aa8 : 38 __ __ SEC
1aa9 : a5 27 __ LDA WORK + 4 
1aab : e5 23 __ SBC WORK + 0 
1aad : aa __ __ TAX
1aae : a5 28 __ LDA WORK + 5 
1ab0 : e5 24 __ SBC WORK + 1 
1ab2 : 90 04 __ BCC $1ab8 ; (divmod32 + 126)
1ab4 : 86 27 __ STX WORK + 4 
1ab6 : 85 28 __ STA WORK + 5 
1ab8 : 88 __ __ DEY
1ab9 : d0 d3 __ BNE $1a8e ; (divmod32 + 84)
1abb : 26 3b __ ROL ACCU + 0 
1abd : 26 3c __ ROL ACCU + 1 
1abf : 26 3d __ ROL ACCU + 2 
1ac1 : 26 3e __ ROL ACCU + 3 
1ac3 : a4 22 __ LDY $22 
1ac5 : 60 __ __ RTS
1ac6 : a0 10 __ LDY #$10
1ac8 : a5 3e __ LDA ACCU + 3 
1aca : 85 28 __ STA WORK + 5 
1acc : a5 3d __ LDA ACCU + 2 
1ace : 85 27 __ STA WORK + 4 
1ad0 : a9 00 __ LDA #$00
1ad2 : 85 3d __ STA ACCU + 2 
1ad4 : 85 3e __ STA ACCU + 3 
1ad6 : 18 __ __ CLC
1ad7 : 26 3b __ ROL ACCU + 0 
1ad9 : 26 3c __ ROL ACCU + 1 
1adb : 26 27 __ ROL WORK + 4 
1add : 26 28 __ ROL WORK + 5 
1adf : 26 29 __ ROL WORK + 6 
1ae1 : 26 2a __ ROL WORK + 7 
1ae3 : a5 27 __ LDA WORK + 4 
1ae5 : c5 23 __ CMP WORK + 0 
1ae7 : a5 28 __ LDA WORK + 5 
1ae9 : e5 24 __ SBC WORK + 1 
1aeb : a5 29 __ LDA WORK + 6 
1aed : e5 25 __ SBC WORK + 2 
1aef : aa __ __ TAX
1af0 : a5 2a __ LDA WORK + 7 
1af2 : e5 26 __ SBC WORK + 3 
1af4 : 90 11 __ BCC $1b07 ; (divmod32 + 205)
1af6 : 86 29 __ STX WORK + 6 
1af8 : 85 2a __ STA WORK + 7 
1afa : a5 27 __ LDA WORK + 4 
1afc : e5 23 __ SBC WORK + 0 
1afe : 85 27 __ STA WORK + 4 
1b00 : a5 28 __ LDA WORK + 5 
1b02 : e5 24 __ SBC WORK + 1 
1b04 : 85 28 __ STA WORK + 5 
1b06 : 38 __ __ SEC
1b07 : 88 __ __ DEY
1b08 : d0 cd __ BNE $1ad7 ; (divmod32 + 157)
1b0a : 26 3b __ ROL ACCU + 0 
1b0c : 26 3c __ ROL ACCU + 1 
1b0e : a4 22 __ LDY $22 
1b10 : 60 __ __ RTS
--------------------------------------------------------------------
fround5:
1b11 : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
1b21 : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
