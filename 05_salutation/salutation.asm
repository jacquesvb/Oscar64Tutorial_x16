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
080e : 8e 52 27 STX $2752 ; (spentry + 0)
0811 : a2 27 __ LDX #$27
0813 : a0 c4 __ LDY #$c4
0815 : a9 00 __ LDA #$00
0817 : 85 39 __ STA IP + 0 
0819 : 86 3a __ STX IP + 1 
081b : e0 27 __ CPX #$27
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 39 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 39 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 c4 __ CPY #$c4
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 81 __ LDA #$81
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
0883 : e9 06 __ SBC #$06
0885 : 85 43 __ STA SP + 0 
0887 : b0 02 __ BCS $088b ; (main.s0 + 0)
0889 : c6 44 __ DEC SP + 1 
.s0:
088b : a9 03 __ LDA #$03
088d : 20 e1 08 JSR $08e1 ; (iocharmap.s0 + 0)
0890 : a9 2f __ LDA #$2f
0892 : a0 02 __ LDY #$02
0894 : 91 43 __ STA (SP + 0),y 
0896 : a9 16 __ LDA #$16
0898 : c8 __ __ INY
0899 : 91 43 __ STA (SP + 0),y 
089b : 20 00 09 JSR $0900 ; (printf.s0 + 0)
089e : a9 c5 __ LDA #$c5
08a0 : a0 02 __ LDY #$02
08a2 : 91 43 __ STA (SP + 0),y 
08a4 : a9 21 __ LDA #$21
08a6 : c8 __ __ INY
08a7 : 91 43 __ STA (SP + 0),y 
08a9 : a9 83 __ LDA #$83
08ab : c8 __ __ INY
08ac : 91 43 __ STA (SP + 0),y 
08ae : a9 9e __ LDA #$9e
08b0 : c8 __ __ INY
08b1 : 91 43 __ STA (SP + 0),y 
08b3 : 20 48 16 JSR $1648 ; (scanf.s0 + 0)
08b6 : a9 83 __ LDA #$83
08b8 : a0 04 __ LDY #$04
08ba : 91 43 __ STA (SP + 0),y 
08bc : a9 9e __ LDA #$9e
08be : c8 __ __ INY
08bf : 91 43 __ STA (SP + 0),y 
08c1 : a9 d1 __ LDA #$d1
08c3 : a0 02 __ LDY #$02
08c5 : 91 43 __ STA (SP + 0),y 
08c7 : a9 21 __ LDA #$21
08c9 : c8 __ __ INY
08ca : 91 43 __ STA (SP + 0),y 
08cc : 20 00 09 JSR $0900 ; (printf.s0 + 0)
08cf : a9 00 __ LDA #$00
08d1 : 85 3b __ STA ACCU + 0 
08d3 : 85 3c __ STA ACCU + 1 
.s1001:
08d5 : 18 __ __ CLC
08d6 : a5 43 __ LDA SP + 0 
08d8 : 69 06 __ ADC #$06
08da : 85 43 __ STA SP + 0 
08dc : 90 02 __ BCC $08e0 ; (main.s1001 + 11)
08de : e6 44 __ INC SP + 1 
08e0 : 60 __ __ RTS
--------------------------------------------------------------------
iocharmap: ; iocharmap(enum IOCharMap)->void
.s0:
08e1 : 8d 53 27 STA $2753 ; (giocharmap + 0)
08e4 : c9 02 __ CMP #$02
08e6 : d0 0a __ BNE $08f2 ; (iocharmap.s2 + 0)
.s1:
08e8 : a9 8e __ LDA #$8e
08ea : 85 47 __ STA T0 + 0 
08ec : a5 47 __ LDA T0 + 0 
08ee : 20 d2 ff JSR $ffd2 
.s1001:
08f1 : 60 __ __ RTS
.s2:
08f2 : c9 03 __ CMP #$03
08f4 : d0 fb __ BNE $08f1 ; (iocharmap.s1001 + 0)
.s5:
08f6 : a9 0e __ LDA #$0e
08f8 : 85 47 __ STA T0 + 0 
08fa : a5 47 __ LDA T0 + 0 
08fc : 20 d2 ff JSR $ffd2 
08ff : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
.s0:
0900 : a9 01 __ LDA #$01
0902 : 8d ff 9e STA $9eff ; (sstack + 7)
0905 : a9 ac __ LDA #$ac
0907 : 8d f9 9e STA $9ef9 ; (sstack + 1)
090a : a9 9e __ LDA #$9e
090c : 8d fa 9e STA $9efa ; (sstack + 2)
090f : a0 02 __ LDY #$02
0911 : b1 43 __ LDA (SP + 0),y 
0913 : 8d fb 9e STA $9efb ; (sstack + 3)
0916 : c8 __ __ INY
0917 : b1 43 __ LDA (SP + 0),y 
0919 : 8d fc 9e STA $9efc ; (sstack + 4)
091c : 18 __ __ CLC
091d : a5 43 __ LDA SP + 0 
091f : 69 04 __ ADC #$04
0921 : 8d fd 9e STA $9efd ; (sstack + 5)
0924 : a5 44 __ LDA SP + 1 
0926 : 69 00 __ ADC #$00
0928 : 8d fe 9e STA $9efe ; (sstack + 6)
092b : 4c 2e 09 JMP $092e ; (sformat.s0 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
.s0:
092e : ad fb 9e LDA $9efb ; (sstack + 3)
0931 : 85 5f __ STA T3 + 0 
0933 : a9 00 __ LDA #$00
0935 : 85 5d __ STA T2 + 0 
0937 : ad fc 9e LDA $9efc ; (sstack + 4)
093a : 85 60 __ STA T3 + 1 
093c : ad f9 9e LDA $9ef9 ; (sstack + 1)
093f : 85 61 __ STA T4 + 0 
0941 : ad fa 9e LDA $9efa ; (sstack + 2)
0944 : 85 62 __ STA T4 + 1 
.l1:
0946 : a0 00 __ LDY #$00
0948 : b1 5f __ LDA (T3 + 0),y 
094a : d0 2c __ BNE $0978 ; (sformat.s2 + 0)
.s3:
094c : a4 5d __ LDY T2 + 0 
094e : 91 61 __ STA (T4 + 0),y 
0950 : 98 __ __ TYA
0951 : f0 1e __ BEQ $0971 ; (sformat.s1007 + 0)
.s92:
0953 : ad ff 9e LDA $9eff ; (sstack + 7)
0956 : d0 0e __ BNE $0966 ; (sformat.s94 + 0)
.s95:
0958 : 98 __ __ TYA
0959 : 18 __ __ CLC
095a : 65 61 __ ADC T4 + 0 
095c : aa __ __ TAX
095d : a5 62 __ LDA T4 + 1 
095f : 69 00 __ ADC #$00
.s1001:
0961 : 86 3b __ STX ACCU + 0 ; (buff + 1)
0963 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0965 : 60 __ __ RTS
.s94:
0966 : a5 61 __ LDA T4 + 0 
0968 : 85 2e __ STA P1 
096a : a5 62 __ LDA T4 + 1 
096c : 85 2f __ STA P2 
096e : 20 8c 0d JSR $0d8c ; (puts.l1 + 0)
.s1007:
0971 : a5 62 __ LDA T4 + 1 
0973 : a6 61 __ LDX T4 + 0 
0975 : 4c 61 09 JMP $0961 ; (sformat.s1001 + 0)
.s2:
0978 : c9 25 __ CMP #$25
097a : f0 3e __ BEQ $09ba ; (sformat.s4 + 0)
.s5:
097c : a4 5d __ LDY T2 + 0 
097e : 91 61 __ STA (T4 + 0),y 
0980 : e6 5f __ INC T3 + 0 
0982 : d0 02 __ BNE $0986 ; (sformat.s1040 + 0)
.s1039:
0984 : e6 60 __ INC T3 + 1 
.s1040:
0986 : c8 __ __ INY
0987 : 84 5d __ STY T2 + 0 
0989 : 98 __ __ TYA
098a : c0 28 __ CPY #$28
098c : 90 b8 __ BCC $0946 ; (sformat.l1 + 0)
.s89:
098e : 85 47 __ STA T0 + 0 
0990 : a9 00 __ LDA #$00
0992 : 85 5d __ STA T2 + 0 
0994 : ad ff 9e LDA $9eff ; (sstack + 7)
0997 : f0 14 __ BEQ $09ad ; (sformat.s91 + 0)
.s90:
0999 : a5 61 __ LDA T4 + 0 
099b : 85 2e __ STA P1 
099d : a5 62 __ LDA T4 + 1 
099f : 85 2f __ STA P2 
09a1 : a9 00 __ LDA #$00
09a3 : a4 47 __ LDY T0 + 0 
09a5 : 91 2e __ STA (P1),y 
09a7 : 20 8c 0d JSR $0d8c ; (puts.l1 + 0)
09aa : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s91:
09ad : 18 __ __ CLC
09ae : a5 61 __ LDA T4 + 0 
09b0 : 65 47 __ ADC T0 + 0 
09b2 : 85 61 __ STA T4 + 0 
09b4 : 90 90 __ BCC $0946 ; (sformat.l1 + 0)
.s1042:
09b6 : e6 62 __ INC T4 + 1 
09b8 : b0 8c __ BCS $0946 ; (sformat.l1 + 0)
.s4:
09ba : a5 5d __ LDA T2 + 0 
09bc : f0 27 __ BEQ $09e5 ; (sformat.s7 + 0)
.s6:
09be : 84 5d __ STY T2 + 0 
09c0 : 85 47 __ STA T0 + 0 
09c2 : ad ff 9e LDA $9eff ; (sstack + 7)
09c5 : f0 13 __ BEQ $09da ; (sformat.s9 + 0)
.s8:
09c7 : a5 61 __ LDA T4 + 0 
09c9 : 85 2e __ STA P1 
09cb : a5 62 __ LDA T4 + 1 
09cd : 85 2f __ STA P2 
09cf : 98 __ __ TYA
09d0 : a4 47 __ LDY T0 + 0 
09d2 : 91 2e __ STA (P1),y 
09d4 : 20 8c 0d JSR $0d8c ; (puts.l1 + 0)
09d7 : 4c e5 09 JMP $09e5 ; (sformat.s7 + 0)
.s9:
09da : 18 __ __ CLC
09db : a5 61 __ LDA T4 + 0 
09dd : 65 47 __ ADC T0 + 0 
09df : 85 61 __ STA T4 + 0 
09e1 : 90 02 __ BCC $09e5 ; (sformat.s7 + 0)
.s1037:
09e3 : e6 62 __ INC T4 + 1 
.s7:
09e5 : a9 00 __ LDA #$00
09e7 : 8d e3 9e STA $9ee3 ; (si + 5)
09ea : 8d e4 9e STA $9ee4 ; (si + 6)
09ed : 8d e5 9e STA $9ee5 ; (si + 7)
09f0 : 8d e6 9e STA $9ee6 ; (si + 8)
09f3 : a9 0a __ LDA #$0a
09f5 : 8d e2 9e STA $9ee2 ; (si + 4)
09f8 : a0 01 __ LDY #$01
09fa : b1 5f __ LDA (T3 + 0),y 
09fc : a2 20 __ LDX #$20
09fe : 8e de 9e STX $9ede ; (si + 0)
0a01 : a2 00 __ LDX #$00
0a03 : 8e df 9e STX $9edf ; (si + 1)
0a06 : ca __ __ DEX
0a07 : 8e e0 9e STX $9ee0 ; (si + 2)
0a0a : aa __ __ TAX
0a0b : a9 02 __ LDA #$02
0a0d : d0 07 __ BNE $0a16 ; (sformat.l10 + 0)
.s392:
0a0f : a0 00 __ LDY #$00
0a11 : b1 5f __ LDA (T3 + 0),y 
0a13 : aa __ __ TAX
0a14 : a9 01 __ LDA #$01
.l10:
0a16 : 18 __ __ CLC
0a17 : 65 5f __ ADC T3 + 0 
0a19 : 85 5f __ STA T3 + 0 
0a1b : 90 02 __ BCC $0a1f ; (sformat.s1026 + 0)
.s1025:
0a1d : e6 60 __ INC T3 + 1 
.s1026:
0a1f : 8a __ __ TXA
0a20 : e0 2b __ CPX #$2b
0a22 : d0 07 __ BNE $0a2b ; (sformat.s13 + 0)
.s12:
0a24 : a9 01 __ LDA #$01
0a26 : 8d e4 9e STA $9ee4 ; (si + 6)
0a29 : d0 e4 __ BNE $0a0f ; (sformat.s392 + 0)
.s13:
0a2b : c9 30 __ CMP #$30
0a2d : d0 06 __ BNE $0a35 ; (sformat.s15 + 0)
.s14:
0a2f : 8d de 9e STA $9ede ; (si + 0)
0a32 : 4c 0f 0a JMP $0a0f ; (sformat.s392 + 0)
.s15:
0a35 : c9 23 __ CMP #$23
0a37 : d0 07 __ BNE $0a40 ; (sformat.s17 + 0)
.s16:
0a39 : a9 01 __ LDA #$01
0a3b : 8d e6 9e STA $9ee6 ; (si + 8)
0a3e : d0 cf __ BNE $0a0f ; (sformat.s392 + 0)
.s17:
0a40 : c9 2d __ CMP #$2d
0a42 : d0 07 __ BNE $0a4b ; (sformat.s11 + 0)
.s18:
0a44 : a9 01 __ LDA #$01
0a46 : 8d e5 9e STA $9ee5 ; (si + 7)
0a49 : d0 c4 __ BNE $0a0f ; (sformat.s392 + 0)
.s11:
0a4b : 85 63 __ STA T5 + 0 
0a4d : c9 30 __ CMP #$30
0a4f : 90 3c __ BCC $0a8d ; (sformat.s20 + 0)
.s21:
0a51 : c9 3a __ CMP #$3a
0a53 : b0 38 __ BCS $0a8d ; (sformat.s20 + 0)
.s19:
0a55 : a9 00 __ LDA #$00
0a57 : 85 5b __ STA T1 + 0 
.l23:
0a59 : a5 5b __ LDA T1 + 0 
0a5b : 0a __ __ ASL
0a5c : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a5e : a9 00 __ LDA #$00
0a60 : 2a __ __ ROL
0a61 : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a63 : 2a __ __ ROL
0a64 : aa __ __ TAX
0a65 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a67 : 65 5b __ ADC T1 + 0 
0a69 : 0a __ __ ASL
0a6a : 18 __ __ CLC
0a6b : 65 63 __ ADC T5 + 0 
0a6d : 38 __ __ SEC
0a6e : e9 30 __ SBC #$30
0a70 : 85 5b __ STA T1 + 0 
0a72 : a0 00 __ LDY #$00
0a74 : b1 5f __ LDA (T3 + 0),y 
0a76 : 85 63 __ STA T5 + 0 
0a78 : e6 5f __ INC T3 + 0 
0a7a : d0 02 __ BNE $0a7e ; (sformat.s1036 + 0)
.s1035:
0a7c : e6 60 __ INC T3 + 1 
.s1036:
0a7e : c9 30 __ CMP #$30
0a80 : 90 04 __ BCC $0a86 ; (sformat.s1023 + 0)
.s25:
0a82 : c9 3a __ CMP #$3a
0a84 : 90 d3 __ BCC $0a59 ; (sformat.l23 + 0)
.s1023:
0a86 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0a88 : a6 5b __ LDX T1 + 0 
0a8a : 8e df 9e STX $9edf ; (si + 1)
.s20:
0a8d : c9 2e __ CMP #$2e
0a8f : d0 3b __ BNE $0acc ; (sformat.s27 + 0)
.s26:
0a91 : a9 00 __ LDA #$00
0a93 : a6 3c __ LDX ACCU + 1 ; (fmt + 0)
0a95 : 4c af 0a JMP $0aaf ; (sformat.l366 + 0)
.s29:
0a98 : a5 47 __ LDA T0 + 0 
0a9a : 0a __ __ ASL
0a9b : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a9d : 98 __ __ TYA
0a9e : 2a __ __ ROL
0a9f : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0aa1 : 2a __ __ ROL
0aa2 : aa __ __ TAX
0aa3 : 18 __ __ CLC
0aa4 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0aa6 : 65 47 __ ADC T0 + 0 
0aa8 : 0a __ __ ASL
0aa9 : 18 __ __ CLC
0aaa : 65 63 __ ADC T5 + 0 
0aac : 38 __ __ SEC
0aad : e9 30 __ SBC #$30
.l366:
0aaf : 85 47 __ STA T0 + 0 
0ab1 : a0 00 __ LDY #$00
0ab3 : b1 5f __ LDA (T3 + 0),y 
0ab5 : 85 63 __ STA T5 + 0 
0ab7 : e6 5f __ INC T3 + 0 
0ab9 : d0 02 __ BNE $0abd ; (sformat.s1028 + 0)
.s1027:
0abb : e6 60 __ INC T3 + 1 
.s1028:
0abd : c9 30 __ CMP #$30
0abf : 90 04 __ BCC $0ac5 ; (sformat.s1021 + 0)
.s31:
0ac1 : c9 3a __ CMP #$3a
0ac3 : 90 d3 __ BCC $0a98 ; (sformat.s29 + 0)
.s1021:
0ac5 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0ac7 : a6 47 __ LDX T0 + 0 
0ac9 : 8e e0 9e STX $9ee0 ; (si + 2)
.s27:
0acc : c9 64 __ CMP #$64
0ace : f0 0c __ BEQ $0adc ; (sformat.s32 + 0)
.s36:
0ad0 : c9 44 __ CMP #$44
0ad2 : f0 08 __ BEQ $0adc ; (sformat.s32 + 0)
.s35:
0ad4 : c9 69 __ CMP #$69
0ad6 : f0 04 __ BEQ $0adc ; (sformat.s32 + 0)
.s34:
0ad8 : c9 49 __ CMP #$49
0ada : d0 07 __ BNE $0ae3 ; (sformat.s33 + 0)
.s32:
0adc : a9 01 __ LDA #$01
.s1005:
0ade : 85 33 __ STA P6 
0ae0 : 4c 52 0d JMP $0d52 ; (sformat.s389 + 0)
.s33:
0ae3 : c9 75 __ CMP #$75
0ae5 : f0 04 __ BEQ $0aeb ; (sformat.s37 + 0)
.s39:
0ae7 : c9 55 __ CMP #$55
0ae9 : d0 04 __ BNE $0aef ; (sformat.s38 + 0)
.s37:
0aeb : a9 00 __ LDA #$00
0aed : f0 ef __ BEQ $0ade ; (sformat.s1005 + 0)
.s38:
0aef : c9 78 __ CMP #$78
0af1 : f0 04 __ BEQ $0af7 ; (sformat.s40 + 0)
.s43:
0af3 : c9 58 __ CMP #$58
0af5 : d0 18 __ BNE $0b0f ; (sformat.s41 + 0)
.s40:
0af7 : a9 00 __ LDA #$00
0af9 : 8d e3 9e STA $9ee3 ; (si + 5)
0afc : 85 33 __ STA P6 
0afe : a9 10 __ LDA #$10
0b00 : 8d e2 9e STA $9ee2 ; (si + 4)
0b03 : a5 63 __ LDA T5 + 0 
0b05 : 29 e0 __ AND #$e0
0b07 : 09 01 __ ORA #$01
0b09 : 8d e1 9e STA $9ee1 ; (si + 3)
0b0c : 4c 52 0d JMP $0d52 ; (sformat.s389 + 0)
.s41:
0b0f : c9 6c __ CMP #$6c
0b11 : d0 03 __ BNE $0b16 ; (sformat.s46 + 0)
0b13 : 4c b8 0c JMP $0cb8 ; (sformat.s44 + 0)
.s46:
0b16 : c9 4c __ CMP #$4c
0b18 : f0 f9 __ BEQ $0b13 ; (sformat.s41 + 4)
.s45:
0b1a : 85 5b __ STA T1 + 0 
0b1c : a2 00 __ LDX #$00
0b1e : 86 5c __ STX T1 + 1 
0b20 : c9 66 __ CMP #$66
0b22 : d0 03 __ BNE $0b27 ; (sformat.s67 + 0)
0b24 : 4c 4b 0c JMP $0c4b ; (sformat.s58 + 0)
.s67:
0b27 : c9 67 __ CMP #$67
0b29 : f0 f9 __ BEQ $0b24 ; (sformat.s45 + 10)
.s66:
0b2b : c9 65 __ CMP #$65
0b2d : f0 f5 __ BEQ $0b24 ; (sformat.s45 + 10)
.s65:
0b2f : c9 46 __ CMP #$46
0b31 : f0 f1 __ BEQ $0b24 ; (sformat.s45 + 10)
.s64:
0b33 : c9 47 __ CMP #$47
0b35 : f0 ed __ BEQ $0b24 ; (sformat.s45 + 10)
.s63:
0b37 : c9 45 __ CMP #$45
0b39 : f0 e9 __ BEQ $0b24 ; (sformat.s45 + 10)
.s59:
0b3b : c9 73 __ CMP #$73
0b3d : f0 3e __ BEQ $0b7d ; (sformat.s68 + 0)
.s70:
0b3f : c9 53 __ CMP #$53
0b41 : f0 3a __ BEQ $0b7d ; (sformat.s68 + 0)
.s69:
0b43 : c9 63 __ CMP #$63
0b45 : f0 15 __ BEQ $0b5c ; (sformat.s85 + 0)
.s87:
0b47 : c9 43 __ CMP #$43
0b49 : f0 11 __ BEQ $0b5c ; (sformat.s85 + 0)
.s86:
0b4b : aa __ __ TAX
0b4c : d0 03 __ BNE $0b51 ; (sformat.s88 + 0)
0b4e : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s88:
0b51 : a0 00 __ LDY #$00
0b53 : 91 61 __ STA (T4 + 0),y 
.s391:
0b55 : a9 01 __ LDA #$01
.s1008:
0b57 : 85 5d __ STA T2 + 0 
0b59 : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s85:
0b5c : ad fd 9e LDA $9efd ; (sstack + 5)
0b5f : 85 47 __ STA T0 + 0 
0b61 : ad fe 9e LDA $9efe ; (sstack + 6)
0b64 : 85 48 __ STA T0 + 1 
0b66 : a0 00 __ LDY #$00
0b68 : b1 47 __ LDA (T0 + 0),y 
0b6a : 91 61 __ STA (T4 + 0),y 
0b6c : a5 47 __ LDA T0 + 0 
0b6e : 69 01 __ ADC #$01
0b70 : 8d fd 9e STA $9efd ; (sstack + 5)
0b73 : a5 48 __ LDA T0 + 1 
0b75 : 69 00 __ ADC #$00
0b77 : 8d fe 9e STA $9efe ; (sstack + 6)
0b7a : 4c 55 0b JMP $0b55 ; (sformat.s391 + 0)
.s68:
0b7d : ad fd 9e LDA $9efd ; (sstack + 5)
0b80 : 85 47 __ STA T0 + 0 
0b82 : 69 01 __ ADC #$01
0b84 : 8d fd 9e STA $9efd ; (sstack + 5)
0b87 : ad fe 9e LDA $9efe ; (sstack + 6)
0b8a : 85 48 __ STA T0 + 1 
0b8c : 69 00 __ ADC #$00
0b8e : 8d fe 9e STA $9efe ; (sstack + 6)
0b91 : a0 00 __ LDY #$00
0b93 : 84 65 __ STY T7 + 0 
0b95 : b1 47 __ LDA (T0 + 0),y 
0b97 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0b99 : 85 5b __ STA T1 + 0 
0b9b : c8 __ __ INY
0b9c : b1 47 __ LDA (T0 + 0),y 
0b9e : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0ba0 : 85 5c __ STA T1 + 1 
0ba2 : ad df 9e LDA $9edf ; (si + 1)
0ba5 : f0 0c __ BEQ $0bb3 ; (sformat.s71 + 0)
.s1017:
0ba7 : 88 __ __ DEY
0ba8 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0baa : f0 05 __ BEQ $0bb1 ; (sformat.s1018 + 0)
.l73:
0bac : c8 __ __ INY
0bad : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0baf : d0 fb __ BNE $0bac ; (sformat.l73 + 0)
.s1018:
0bb1 : 84 65 __ STY T7 + 0 
.s71:
0bb3 : ad e5 9e LDA $9ee5 ; (si + 7)
0bb6 : 85 4b __ STA T6 + 0 
0bb8 : d0 19 __ BNE $0bd3 ; (sformat.s74 + 0)
.s1015:
0bba : a6 65 __ LDX T7 + 0 
0bbc : ec df 9e CPX $9edf ; (si + 1)
0bbf : a0 00 __ LDY #$00
0bc1 : b0 0c __ BCS $0bcf ; (sformat.s1016 + 0)
.l76:
0bc3 : ad de 9e LDA $9ede ; (si + 0)
0bc6 : 91 61 __ STA (T4 + 0),y 
0bc8 : c8 __ __ INY
0bc9 : e8 __ __ INX
0bca : ec df 9e CPX $9edf ; (si + 1)
0bcd : 90 f4 __ BCC $0bc3 ; (sformat.l76 + 0)
.s1016:
0bcf : 86 65 __ STX T7 + 0 
0bd1 : 84 5d __ STY T2 + 0 
.s74:
0bd3 : ac ff 9e LDY $9eff ; (sstack + 7)
0bd6 : d0 4a __ BNE $0c22 ; (sformat.s77 + 0)
.s125:
0bd8 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0bda : f0 23 __ BEQ $0bff ; (sformat.s78 + 0)
.s182:
0bdc : 18 __ __ CLC
0bdd : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0bdf : 69 01 __ ADC #$01
0be1 : 85 47 __ STA T0 + 0 
0be3 : a5 3c __ LDA ACCU + 1 ; (fmt + 0)
0be5 : 69 00 __ ADC #$00
0be7 : 85 48 __ STA T0 + 1 
0be9 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
.l1002:
0beb : a4 5d __ LDY T2 + 0 
0bed : 91 61 __ STA (T4 + 0),y 
0bef : e6 5d __ INC T2 + 0 
0bf1 : a0 00 __ LDY #$00
0bf3 : b1 47 __ LDA (T0 + 0),y 
0bf5 : a8 __ __ TAY
0bf6 : e6 47 __ INC T0 + 0 
0bf8 : d0 02 __ BNE $0bfc ; (sformat.s1034 + 0)
.s1033:
0bfa : e6 48 __ INC T0 + 1 
.s1034:
0bfc : 98 __ __ TYA
0bfd : d0 ec __ BNE $0beb ; (sformat.l1002 + 0)
.s78:
0bff : a5 4b __ LDA T6 + 0 
0c01 : d0 03 __ BNE $0c06 ; (sformat.s1012 + 0)
0c03 : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s1012:
0c06 : a6 65 __ LDX T7 + 0 
0c08 : ec df 9e CPX $9edf ; (si + 1)
0c0b : a4 5d __ LDY T2 + 0 
0c0d : b0 0c __ BCS $0c1b ; (sformat.s1013 + 0)
.l84:
0c0f : ad de 9e LDA $9ede ; (si + 0)
0c12 : 91 61 __ STA (T4 + 0),y 
0c14 : c8 __ __ INY
0c15 : e8 __ __ INX
0c16 : ec df 9e CPX $9edf ; (si + 1)
0c19 : 90 f4 __ BCC $0c0f ; (sformat.l84 + 0)
.s1013:
0c1b : 86 65 __ STX T7 + 0 
0c1d : 84 5d __ STY T2 + 0 
0c1f : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s77:
0c22 : a5 5d __ LDA T2 + 0 
0c24 : f0 12 __ BEQ $0c38 ; (sformat.s378 + 0)
.s79:
0c26 : a6 61 __ LDX T4 + 0 
0c28 : 86 2e __ STX P1 
0c2a : a6 62 __ LDX T4 + 1 
0c2c : 86 2f __ STX P2 
0c2e : a8 __ __ TAY
0c2f : a9 00 __ LDA #$00
0c31 : 85 5d __ STA T2 + 0 
0c33 : 91 61 __ STA (T4 + 0),y 
0c35 : 20 8c 0d JSR $0d8c ; (puts.l1 + 0)
.s378:
0c38 : a5 5b __ LDA T1 + 0 
0c3a : 85 2e __ STA P1 
0c3c : a5 5c __ LDA T1 + 1 
0c3e : 85 2f __ STA P2 
0c40 : 20 8c 0d JSR $0d8c ; (puts.l1 + 0)
0c43 : ad e5 9e LDA $9ee5 ; (si + 7)
0c46 : d0 be __ BNE $0c06 ; (sformat.s1012 + 0)
0c48 : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s58:
0c4b : a5 61 __ LDA T4 + 0 
0c4d : 85 33 __ STA P6 
0c4f : a5 62 __ LDA T4 + 1 
0c51 : 85 34 __ STA P7 
0c53 : a5 63 __ LDA T5 + 0 
0c55 : 29 e0 __ AND #$e0
0c57 : 09 01 __ ORA #$01
0c59 : 85 5d __ STA T2 + 0 
0c5b : 8d e1 9e STA $9ee1 ; (si + 3)
0c5e : ad fd 9e LDA $9efd ; (sstack + 5)
0c61 : 85 63 __ STA T5 + 0 
0c63 : a9 de __ LDA #$de
0c65 : 85 31 __ STA P4 
0c67 : a9 9e __ LDA #$9e
0c69 : 85 32 __ STA P5 
0c6b : ad fe 9e LDA $9efe ; (sstack + 6)
0c6e : 85 64 __ STA T5 + 1 
0c70 : a0 00 __ LDY #$00
0c72 : 84 5e __ STY T2 + 1 
0c74 : b1 63 __ LDA (T5 + 0),y 
0c76 : 85 35 __ STA P8 
0c78 : c8 __ __ INY
0c79 : b1 63 __ LDA (T5 + 0),y 
0c7b : 85 36 __ STA P9 
0c7d : c8 __ __ INY
0c7e : b1 63 __ LDA (T5 + 0),y 
0c80 : 85 37 __ STA P10 
0c82 : c8 __ __ INY
0c83 : b1 63 __ LDA (T5 + 0),y 
0c85 : 85 38 __ STA P11 
0c87 : a5 5b __ LDA T1 + 0 
0c89 : e5 5d __ SBC T2 + 0 
0c8b : aa __ __ TAX
0c8c : a9 00 __ LDA #$00
0c8e : e9 00 __ SBC #$00
0c90 : a8 __ __ TAY
0c91 : 8a __ __ TXA
0c92 : 18 __ __ CLC
0c93 : 69 61 __ ADC #$61
0c95 : 85 47 __ STA T0 + 0 
0c97 : 8d f8 9e STA $9ef8 ; (sstack + 0)
0c9a : 90 01 __ BCC $0c9d ; (sformat.s1032 + 0)
.s1031:
0c9c : c8 __ __ INY
.s1032:
0c9d : 84 48 __ STY T0 + 1 
0c9f : 20 da 10 JSR $10da ; (nformf.s0 + 0)
0ca2 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0ca4 : 85 5d __ STA T2 + 0 
0ca6 : 18 __ __ CLC
0ca7 : a5 63 __ LDA T5 + 0 
0ca9 : 69 04 __ ADC #$04
0cab : 8d fd 9e STA $9efd ; (sstack + 5)
0cae : a5 64 __ LDA T5 + 1 
0cb0 : 69 00 __ ADC #$00
0cb2 : 8d fe 9e STA $9efe ; (sstack + 6)
0cb5 : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s44:
0cb8 : ad fd 9e LDA $9efd ; (sstack + 5)
0cbb : 85 47 __ STA T0 + 0 
0cbd : 69 03 __ ADC #$03
0cbf : 8d fd 9e STA $9efd ; (sstack + 5)
0cc2 : ad fe 9e LDA $9efe ; (sstack + 6)
0cc5 : 85 48 __ STA T0 + 1 
0cc7 : 69 00 __ ADC #$00
0cc9 : 8d fe 9e STA $9efe ; (sstack + 6)
0ccc : a0 00 __ LDY #$00
0cce : b1 5f __ LDA (T3 + 0),y 
0cd0 : aa __ __ TAX
0cd1 : e6 5f __ INC T3 + 0 
0cd3 : d0 02 __ BNE $0cd7 ; (sformat.s1030 + 0)
.s1029:
0cd5 : e6 60 __ INC T3 + 1 
.s1030:
0cd7 : b1 47 __ LDA (T0 + 0),y 
0cd9 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0cdb : 85 31 __ STA P4 
0cdd : a0 01 __ LDY #$01
0cdf : b1 47 __ LDA (T0 + 0),y 
0ce1 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0ce3 : 85 32 __ STA P5 
0ce5 : c8 __ __ INY
0ce6 : b1 47 __ LDA (T0 + 0),y 
0ce8 : 85 3d __ STA ACCU + 2 ; (fmt + 1)
0cea : 85 33 __ STA P6 
0cec : 85 49 __ STA T0 + 2 
0cee : c8 __ __ INY
0cef : b1 47 __ LDA (T0 + 0),y 
0cf1 : 85 3e __ STA ACCU + 3 ; (fps + 0)
0cf3 : 85 34 __ STA P7 
0cf5 : 85 4a __ STA T0 + 3 
0cf7 : 8a __ __ TXA
0cf8 : e0 64 __ CPX #$64
0cfa : f0 0c __ BEQ $0d08 ; (sformat.s47 + 0)
.s51:
0cfc : c9 44 __ CMP #$44
0cfe : f0 08 __ BEQ $0d08 ; (sformat.s47 + 0)
.s50:
0d00 : c9 69 __ CMP #$69
0d02 : f0 04 __ BEQ $0d08 ; (sformat.s47 + 0)
.s49:
0d04 : c9 49 __ CMP #$49
0d06 : d0 1c __ BNE $0d24 ; (sformat.s48 + 0)
.s47:
0d08 : a9 01 __ LDA #$01
.s1006:
0d0a : 85 35 __ STA P8 
.s390:
0d0c : a5 61 __ LDA T4 + 0 
0d0e : 85 2f __ STA P2 
0d10 : a5 62 __ LDA T4 + 1 
0d12 : 85 30 __ STA P3 
0d14 : a9 de __ LDA #$de
0d16 : 85 2d __ STA P0 
0d18 : a9 9e __ LDA #$9e
0d1a : 85 2e __ STA P1 
0d1c : 20 53 0f JSR $0f53 ; (nforml.s0 + 0)
.s1009:
0d1f : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0d21 : 4c 57 0b JMP $0b57 ; (sformat.s1008 + 0)
.s48:
0d24 : c9 75 __ CMP #$75
0d26 : f0 04 __ BEQ $0d2c ; (sformat.s52 + 0)
.s54:
0d28 : c9 55 __ CMP #$55
0d2a : d0 04 __ BNE $0d30 ; (sformat.s53 + 0)
.s52:
0d2c : a9 00 __ LDA #$00
0d2e : f0 da __ BEQ $0d0a ; (sformat.s1006 + 0)
.s53:
0d30 : c9 78 __ CMP #$78
0d32 : f0 07 __ BEQ $0d3b ; (sformat.s55 + 0)
.s57:
0d34 : c9 58 __ CMP #$58
0d36 : f0 03 __ BEQ $0d3b ; (sformat.s55 + 0)
0d38 : 4c 46 09 JMP $0946 ; (sformat.l1 + 0)
.s55:
0d3b : a9 10 __ LDA #$10
0d3d : 8d e2 9e STA $9ee2 ; (si + 4)
0d40 : a9 00 __ LDA #$00
0d42 : 8d e3 9e STA $9ee3 ; (si + 5)
0d45 : 85 35 __ STA P8 
0d47 : 8a __ __ TXA
0d48 : 29 e0 __ AND #$e0
0d4a : 09 01 __ ORA #$01
0d4c : 8d e1 9e STA $9ee1 ; (si + 3)
0d4f : 4c 0c 0d JMP $0d0c ; (sformat.s390 + 0)
.s389:
0d52 : a5 61 __ LDA T4 + 0 
0d54 : 85 2f __ STA P2 
0d56 : a5 62 __ LDA T4 + 1 
0d58 : 85 30 __ STA P3 
0d5a : ad fd 9e LDA $9efd ; (sstack + 5)
0d5d : 85 47 __ STA T0 + 0 
0d5f : ad fe 9e LDA $9efe ; (sstack + 6)
0d62 : 85 48 __ STA T0 + 1 
0d64 : a0 00 __ LDY #$00
0d66 : b1 47 __ LDA (T0 + 0),y 
0d68 : 85 31 __ STA P4 
0d6a : c8 __ __ INY
0d6b : b1 47 __ LDA (T0 + 0),y 
0d6d : 85 32 __ STA P5 
0d6f : 18 __ __ CLC
0d70 : a5 47 __ LDA T0 + 0 
0d72 : 69 02 __ ADC #$02
0d74 : 8d fd 9e STA $9efd ; (sstack + 5)
0d77 : a5 48 __ LDA T0 + 1 
0d79 : 69 00 __ ADC #$00
0d7b : 8d fe 9e STA $9efe ; (sstack + 6)
0d7e : a9 de __ LDA #$de
0d80 : 85 2d __ STA P0 
0d82 : a9 9e __ LDA #$9e
0d84 : 85 2e __ STA P1 
0d86 : 20 04 0e JSR $0e04 ; (nformi.s0 + 0)
0d89 : 4c 1f 0d JMP $0d1f ; (sformat.s1009 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
.l1:
0d8c : a0 00 __ LDY #$00
0d8e : b1 2e __ LDA (P1),y ; (str + 0)
0d90 : a8 __ __ TAY
0d91 : e6 2e __ INC P1 ; (str + 0)
0d93 : d0 02 __ BNE $0d97 ; (puts.s1003 + 0)
.s1002:
0d95 : e6 2f __ INC P2 ; (str + 1)
.s1003:
0d97 : 98 __ __ TYA
0d98 : f0 06 __ BEQ $0da0 ; (puts.s1001 + 0)
.s2:
0d9a : 20 a1 0d JSR $0da1 ; (putpch.s0 + 0)
0d9d : 4c 8c 0d JMP $0d8c ; (puts.l1 + 0)
.s1001:
0da0 : 60 __ __ RTS
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
.s0:
0da1 : 85 2d __ STA P0 ; (c + 0)
0da3 : ad 53 27 LDA $2753 ; (giocharmap + 0)
0da6 : f0 32 __ BEQ $0dda ; (putpch.s3 + 0)
.s1:
0da8 : a5 2d __ LDA P0 ; (c + 0)
0daa : c9 0a __ CMP #$0a
0dac : d0 04 __ BNE $0db2 ; (putpch.s5 + 0)
.s4:
0dae : a9 0d __ LDA #$0d
0db0 : d0 32 __ BNE $0de4 ; (putpch.s55 + 0)
.s5:
0db2 : c9 09 __ CMP #$09
0db4 : f0 36 __ BEQ $0dec ; (putpch.s7 + 0)
.s8:
0db6 : ad 53 27 LDA $2753 ; (giocharmap + 0)
0db9 : c9 02 __ CMP #$02
0dbb : 90 1d __ BCC $0dda ; (putpch.s3 + 0)
.s16:
0dbd : a5 2d __ LDA P0 ; (c + 0)
0dbf : c9 41 __ CMP #$41
0dc1 : 90 17 __ BCC $0dda ; (putpch.s3 + 0)
.s22:
0dc3 : c9 7b __ CMP #$7b
0dc5 : b0 13 __ BCS $0dda ; (putpch.s3 + 0)
.s19:
0dc7 : c9 61 __ CMP #$61
0dc9 : b0 04 __ BCS $0dcf ; (putpch.s23 + 0)
.s26:
0dcb : c9 5b __ CMP #$5b
0dcd : b0 0b __ BCS $0dda ; (putpch.s3 + 0)
.s23:
0dcf : 49 20 __ EOR #$20
0dd1 : 85 2d __ STA P0 ; (c + 0)
0dd3 : ad 53 27 LDA $2753 ; (giocharmap + 0)
0dd6 : c9 02 __ CMP #$02
0dd8 : f0 06 __ BEQ $0de0 ; (putpch.s27 + 0)
.s3:
0dda : a5 2d __ LDA P0 ; (c + 0)
0ddc : 20 d2 ff JSR $ffd2 
.s1001:
0ddf : 60 __ __ RTS
.s27:
0de0 : a5 2d __ LDA P0 ; (c + 0)
0de2 : 29 5f __ AND #$5f
.s55:
0de4 : 85 47 __ STA T0 + 0 
0de6 : a5 47 __ LDA T0 + 0 
0de8 : 20 d2 ff JSR $ffd2 
0deb : 60 __ __ RTS
.s7:
0dec : a5 d3 __ LDA $d3 
0dee : 29 03 __ AND #$03
0df0 : 85 47 __ STA T0 + 0 
0df2 : a9 20 __ LDA #$20
0df4 : 85 48 __ STA T1 + 0 
.l12:
0df6 : a5 48 __ LDA T1 + 0 
0df8 : 20 d2 ff JSR $ffd2 
0dfb : e6 47 __ INC T0 + 0 
0dfd : a5 47 __ LDA T0 + 0 
0dff : c9 04 __ CMP #$04
0e01 : 90 f3 __ BCC $0df6 ; (putpch.l12 + 0)
0e03 : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->i16
.s0:
0e04 : a9 00 __ LDA #$00
0e06 : 85 49 __ STA T5 + 0 
0e08 : a5 33 __ LDA P6 ; (s + 0)
0e0a : f0 13 __ BEQ $0e1f ; (nformi.s42 + 0)
.s4:
0e0c : 24 32 __ BIT P5 ; (v + 1)
0e0e : 10 0f __ BPL $0e1f ; (nformi.s42 + 0)
.s1:
0e10 : 38 __ __ SEC
0e11 : a9 00 __ LDA #$00
0e13 : e5 31 __ SBC P4 ; (v + 0)
0e15 : 85 31 __ STA P4 ; (v + 0)
0e17 : a9 00 __ LDA #$00
0e19 : e5 32 __ SBC P5 ; (v + 1)
0e1b : 85 32 __ STA P5 ; (v + 1)
0e1d : e6 49 __ INC T5 + 0 
.s42:
0e1f : a9 10 __ LDA #$10
0e21 : 85 4a __ STA T6 + 0 
0e23 : a5 31 __ LDA P4 ; (v + 0)
0e25 : 05 32 __ ORA P5 ; (v + 1)
0e27 : f0 4b __ BEQ $0e74 ; (nformi.s7 + 0)
.s58:
0e29 : a0 04 __ LDY #$04
0e2b : b1 2d __ LDA (P0),y ; (si + 0)
0e2d : 85 47 __ STA T2 + 0 
0e2f : c8 __ __ INY
0e30 : b1 2d __ LDA (P0),y ; (si + 0)
0e32 : 85 48 __ STA T2 + 1 
.l6:
0e34 : a5 31 __ LDA P4 ; (v + 0)
0e36 : 85 3b __ STA ACCU + 0 
0e38 : a5 32 __ LDA P5 ; (v + 1)
0e3a : 85 3c __ STA ACCU + 1 
0e3c : a5 47 __ LDA T2 + 0 
0e3e : 85 23 __ STA WORK + 0 
0e40 : a5 48 __ LDA T2 + 1 
0e42 : 85 24 __ STA WORK + 1 
0e44 : 20 2d 25 JSR $252d ; (divmod + 0)
0e47 : a5 26 __ LDA WORK + 3 
0e49 : 30 08 __ BMI $0e53 ; (nformi.s131 + 0)
.s1005:
0e4b : d0 0a __ BNE $0e57 ; (nformi.s130 + 0)
.s1004:
0e4d : a5 25 __ LDA WORK + 2 
0e4f : c9 0a __ CMP #$0a
0e51 : b0 04 __ BCS $0e57 ; (nformi.s130 + 0)
.s131:
0e53 : a9 30 __ LDA #$30
0e55 : d0 07 __ BNE $0e5e ; (nformi.s132 + 0)
.s130:
0e57 : a0 03 __ LDY #$03
0e59 : b1 2d __ LDA (P0),y ; (si + 0)
0e5b : 38 __ __ SEC
0e5c : e9 0a __ SBC #$0a
.s132:
0e5e : c6 4a __ DEC T6 + 0 
0e60 : 18 __ __ CLC
0e61 : 65 25 __ ADC WORK + 2 
0e63 : a6 4a __ LDX T6 + 0 
0e65 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e68 : a5 3b __ LDA ACCU + 0 
0e6a : 85 31 __ STA P4 ; (v + 0)
0e6c : a5 3c __ LDA ACCU + 1 
0e6e : 85 32 __ STA P5 ; (v + 1)
0e70 : 05 31 __ ORA P4 ; (v + 0)
0e72 : d0 c0 __ BNE $0e34 ; (nformi.l6 + 0)
.s7:
0e74 : a0 02 __ LDY #$02
0e76 : b1 2d __ LDA (P0),y ; (si + 0)
0e78 : c9 ff __ CMP #$ff
0e7a : d0 04 __ BNE $0e80 ; (nformi.s133 + 0)
.s134:
0e7c : a9 0f __ LDA #$0f
0e7e : d0 05 __ BNE $0e85 ; (nformi.s1012 + 0)
.s133:
0e80 : 38 __ __ SEC
0e81 : a9 10 __ LDA #$10
0e83 : f1 2d __ SBC (P0),y ; (si + 0)
.s1012:
0e85 : a8 __ __ TAY
0e86 : c4 4a __ CPY T6 + 0 
0e88 : b0 0d __ BCS $0e97 ; (nformi.s10 + 0)
.s9:
0e8a : a9 30 __ LDA #$30
.l1021:
0e8c : c6 4a __ DEC T6 + 0 
0e8e : a6 4a __ LDX T6 + 0 
0e90 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e93 : c4 4a __ CPY T6 + 0 
0e95 : 90 f5 __ BCC $0e8c ; (nformi.l1021 + 0)
.s10:
0e97 : a0 08 __ LDY #$08
0e99 : b1 2d __ LDA (P0),y ; (si + 0)
0e9b : f0 23 __ BEQ $0ec0 ; (nformi.s13 + 0)
.s14:
0e9d : a0 05 __ LDY #$05
0e9f : b1 2d __ LDA (P0),y ; (si + 0)
0ea1 : d0 1d __ BNE $0ec0 ; (nformi.s13 + 0)
.s1003:
0ea3 : 88 __ __ DEY
0ea4 : b1 2d __ LDA (P0),y ; (si + 0)
0ea6 : c9 10 __ CMP #$10
0ea8 : d0 16 __ BNE $0ec0 ; (nformi.s13 + 0)
.s11:
0eaa : 88 __ __ DEY
0eab : b1 2d __ LDA (P0),y ; (si + 0)
0ead : 69 16 __ ADC #$16
0eaf : a6 4a __ LDX T6 + 0 
0eb1 : 9d e7 9e STA $9ee7,x 
0eb4 : 8a __ __ TXA
0eb5 : 18 __ __ CLC
0eb6 : 69 fe __ ADC #$fe
0eb8 : 85 4a __ STA T6 + 0 
0eba : aa __ __ TAX
0ebb : a9 30 __ LDA #$30
0ebd : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0ec0 : a9 00 __ LDA #$00
0ec2 : 85 3c __ STA ACCU + 1 
0ec4 : a5 49 __ LDA T5 + 0 
0ec6 : f0 0c __ BEQ $0ed4 ; (nformi.s16 + 0)
.s15:
0ec8 : c6 4a __ DEC T6 + 0 
0eca : a9 2d __ LDA #$2d
.s1011:
0ecc : a6 4a __ LDX T6 + 0 
0ece : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0ed1 : 4c e0 0e JMP $0ee0 ; (nformi.s246 + 0)
.s16:
0ed4 : a0 06 __ LDY #$06
0ed6 : b1 2d __ LDA (P0),y ; (si + 0)
0ed8 : f0 06 __ BEQ $0ee0 ; (nformi.s246 + 0)
.s18:
0eda : c6 4a __ DEC T6 + 0 
0edc : a9 2b __ LDA #$2b
0ede : d0 ec __ BNE $0ecc ; (nformi.s1011 + 0)
.s246:
0ee0 : a0 07 __ LDY #$07
0ee2 : b1 2d __ LDA (P0),y ; (si + 0)
0ee4 : d0 43 __ BNE $0f29 ; (nformi.s38 + 0)
.l30:
0ee6 : a0 01 __ LDY #$01
0ee8 : b1 2d __ LDA (P0),y ; (si + 0)
0eea : 18 __ __ CLC
0eeb : 65 4a __ ADC T6 + 0 
0eed : 85 3b __ STA ACCU + 0 
0eef : a5 4a __ LDA T6 + 0 
0ef1 : 2a __ __ ROL
0ef2 : 29 01 __ AND #$01
0ef4 : e9 00 __ SBC #$00
0ef6 : f0 06 __ BEQ $0efe ; (nformi.s31 + 0)
.s1002:
0ef8 : a9 10 __ LDA #$10
0efa : c5 3b __ CMP ACCU + 0 
0efc : b0 0e __ BCS $0f0c ; (nformi.s39 + 0)
.s31:
0efe : c6 4a __ DEC T6 + 0 
0f00 : a0 00 __ LDY #$00
0f02 : b1 2d __ LDA (P0),y ; (si + 0)
0f04 : a6 4a __ LDX T6 + 0 
0f06 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0f09 : 4c e6 0e JMP $0ee6 ; (nformi.l30 + 0)
.s39:
0f0c : a6 4a __ LDX T6 + 0 
0f0e : e0 10 __ CPX #$10
0f10 : b0 0e __ BCS $0f20 ; (nformi.s1025 + 0)
.s34:
0f12 : 88 __ __ DEY
.l1008:
0f13 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0f16 : 91 2f __ STA (P2),y ; (str + 0)
0f18 : c8 __ __ INY
0f19 : e8 __ __ INX
0f1a : e0 10 __ CPX #$10
0f1c : 90 f5 __ BCC $0f13 ; (nformi.l1008 + 0)
.s1009:
0f1e : 84 3c __ STY ACCU + 1 
.s1025:
0f20 : a5 3c __ LDA ACCU + 1 
.s23:
0f22 : 85 3b __ STA ACCU + 0 
0f24 : a9 00 __ LDA #$00
0f26 : 85 3c __ STA ACCU + 1 
.s1001:
0f28 : 60 __ __ RTS
.s38:
0f29 : a6 4a __ LDX T6 + 0 
0f2b : e0 10 __ CPX #$10
0f2d : b0 1a __ BCS $0f49 ; (nformi.l27 + 0)
.s25:
0f2f : a0 00 __ LDY #$00
.l1006:
0f31 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0f34 : 91 2f __ STA (P2),y ; (str + 0)
0f36 : c8 __ __ INY
0f37 : e8 __ __ INX
0f38 : e0 10 __ CPX #$10
0f3a : 90 f5 __ BCC $0f31 ; (nformi.l1006 + 0)
.s1007:
0f3c : 84 3c __ STY ACCU + 1 
0f3e : b0 09 __ BCS $0f49 ; (nformi.l27 + 0)
.s28:
0f40 : 88 __ __ DEY
0f41 : b1 2d __ LDA (P0),y ; (si + 0)
0f43 : a4 3c __ LDY ACCU + 1 
0f45 : 91 2f __ STA (P2),y ; (str + 0)
0f47 : e6 3c __ INC ACCU + 1 
.l27:
0f49 : a5 3c __ LDA ACCU + 1 
0f4b : a0 01 __ LDY #$01
0f4d : d1 2d __ CMP (P0),y ; (si + 0)
0f4f : 90 ef __ BCC $0f40 ; (nformi.s28 + 0)
0f51 : b0 cf __ BCS $0f22 ; (nformi.s23 + 0)
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->i16
.s0:
0f53 : a9 00 __ LDA #$00
0f55 : 85 49 __ STA T5 + 0 
0f57 : a5 35 __ LDA P8 ; (s + 0)
0f59 : f0 1f __ BEQ $0f7a ; (nforml.s42 + 0)
.s4:
0f5b : 24 34 __ BIT P7 ; (v + 3)
0f5d : 10 1b __ BPL $0f7a ; (nforml.s42 + 0)
.s1:
0f5f : 38 __ __ SEC
0f60 : a9 00 __ LDA #$00
0f62 : e5 31 __ SBC P4 ; (v + 0)
0f64 : 85 31 __ STA P4 ; (v + 0)
0f66 : a9 00 __ LDA #$00
0f68 : e5 32 __ SBC P5 ; (v + 1)
0f6a : 85 32 __ STA P5 ; (v + 1)
0f6c : a9 00 __ LDA #$00
0f6e : e5 33 __ SBC P6 ; (v + 2)
0f70 : 85 33 __ STA P6 ; (v + 2)
0f72 : a9 00 __ LDA #$00
0f74 : e5 34 __ SBC P7 ; (v + 3)
0f76 : 85 34 __ STA P7 ; (v + 3)
0f78 : e6 49 __ INC T5 + 0 
.s42:
0f7a : a9 10 __ LDA #$10
0f7c : 85 4a __ STA T6 + 0 
0f7e : a5 34 __ LDA P7 ; (v + 3)
0f80 : d0 0c __ BNE $0f8e ; (nforml.s58 + 0)
.s1011:
0f82 : a5 33 __ LDA P6 ; (v + 2)
0f84 : d0 08 __ BNE $0f8e ; (nforml.s58 + 0)
.s1012:
0f86 : a5 32 __ LDA P5 ; (v + 1)
0f88 : d0 04 __ BNE $0f8e ; (nforml.s58 + 0)
.s1013:
0f8a : c5 31 __ CMP P4 ; (v + 0)
0f8c : b0 0e __ BCS $0f9c ; (nforml.s7 + 0)
.s58:
0f8e : a0 04 __ LDY #$04
0f90 : b1 2d __ LDA (P0),y ; (si + 0)
0f92 : 85 47 __ STA T1 + 0 
0f94 : c8 __ __ INY
0f95 : b1 2d __ LDA (P0),y ; (si + 0)
0f97 : 85 48 __ STA T1 + 1 
0f99 : 4c 77 10 JMP $1077 ; (nforml.l6 + 0)
.s7:
0f9c : a0 02 __ LDY #$02
0f9e : b1 2d __ LDA (P0),y ; (si + 0)
0fa0 : c9 ff __ CMP #$ff
0fa2 : d0 04 __ BNE $0fa8 ; (nforml.s133 + 0)
.s134:
0fa4 : a9 0f __ LDA #$0f
0fa6 : d0 05 __ BNE $0fad ; (nforml.s1026 + 0)
.s133:
0fa8 : 38 __ __ SEC
0fa9 : a9 10 __ LDA #$10
0fab : f1 2d __ SBC (P0),y ; (si + 0)
.s1026:
0fad : a8 __ __ TAY
0fae : c4 4a __ CPY T6 + 0 
0fb0 : b0 0d __ BCS $0fbf ; (nforml.s10 + 0)
.s9:
0fb2 : a9 30 __ LDA #$30
.l1035:
0fb4 : c6 4a __ DEC T6 + 0 
0fb6 : a6 4a __ LDX T6 + 0 
0fb8 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0fbb : c4 4a __ CPY T6 + 0 
0fbd : 90 f5 __ BCC $0fb4 ; (nforml.l1035 + 0)
.s10:
0fbf : a0 08 __ LDY #$08
0fc1 : b1 2d __ LDA (P0),y ; (si + 0)
0fc3 : f0 23 __ BEQ $0fe8 ; (nforml.s13 + 0)
.s14:
0fc5 : a0 05 __ LDY #$05
0fc7 : b1 2d __ LDA (P0),y ; (si + 0)
0fc9 : d0 1d __ BNE $0fe8 ; (nforml.s13 + 0)
.s1003:
0fcb : 88 __ __ DEY
0fcc : b1 2d __ LDA (P0),y ; (si + 0)
0fce : c9 10 __ CMP #$10
0fd0 : d0 16 __ BNE $0fe8 ; (nforml.s13 + 0)
.s11:
0fd2 : 88 __ __ DEY
0fd3 : b1 2d __ LDA (P0),y ; (si + 0)
0fd5 : 69 16 __ ADC #$16
0fd7 : a6 4a __ LDX T6 + 0 
0fd9 : 9d e7 9e STA $9ee7,x 
0fdc : 8a __ __ TXA
0fdd : 18 __ __ CLC
0fde : 69 fe __ ADC #$fe
0fe0 : 85 4a __ STA T6 + 0 
0fe2 : aa __ __ TAX
0fe3 : a9 30 __ LDA #$30
0fe5 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0fe8 : a9 00 __ LDA #$00
0fea : 85 3b __ STA ACCU + 0 
0fec : a5 49 __ LDA T5 + 0 
0fee : f0 0c __ BEQ $0ffc ; (nforml.s16 + 0)
.s15:
0ff0 : c6 4a __ DEC T6 + 0 
0ff2 : a9 2d __ LDA #$2d
.s1025:
0ff4 : a6 4a __ LDX T6 + 0 
0ff6 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0ff9 : 4c 08 10 JMP $1008 ; (nforml.s246 + 0)
.s16:
0ffc : a0 06 __ LDY #$06
0ffe : b1 2d __ LDA (P0),y ; (si + 0)
1000 : f0 06 __ BEQ $1008 ; (nforml.s246 + 0)
.s18:
1002 : c6 4a __ DEC T6 + 0 
1004 : a9 2b __ LDA #$2b
1006 : d0 ec __ BNE $0ff4 ; (nforml.s1025 + 0)
.s246:
1008 : a0 07 __ LDY #$07
100a : b1 2d __ LDA (P0),y ; (si + 0)
100c : d0 3f __ BNE $104d ; (nforml.s38 + 0)
.l30:
100e : a0 01 __ LDY #$01
1010 : b1 2d __ LDA (P0),y ; (si + 0)
1012 : 18 __ __ CLC
1013 : 65 4a __ ADC T6 + 0 
1015 : 85 47 __ STA T1 + 0 
1017 : a5 4a __ LDA T6 + 0 
1019 : 2a __ __ ROL
101a : 29 01 __ AND #$01
101c : e9 00 __ SBC #$00
101e : f0 06 __ BEQ $1026 ; (nforml.s31 + 0)
.s1002:
1020 : a9 10 __ LDA #$10
1022 : c5 47 __ CMP T1 + 0 
1024 : b0 0e __ BCS $1034 ; (nforml.s39 + 0)
.s31:
1026 : c6 4a __ DEC T6 + 0 
1028 : a0 00 __ LDY #$00
102a : b1 2d __ LDA (P0),y ; (si + 0)
102c : a6 4a __ LDX T6 + 0 
102e : 9d e8 9e STA $9ee8,x ; (buffer + 0)
1031 : 4c 0e 10 JMP $100e ; (nforml.l30 + 0)
.s39:
1034 : a6 4a __ LDX T6 + 0 
1036 : e0 10 __ CPX #$10
1038 : b0 0e __ BCS $1048 ; (nforml.s23 + 0)
.s34:
103a : 88 __ __ DEY
.l1022:
103b : bd e8 9e LDA $9ee8,x ; (buffer + 0)
103e : 91 2f __ STA (P2),y ; (str + 0)
1040 : c8 __ __ INY
1041 : e8 __ __ INX
1042 : e0 10 __ CPX #$10
1044 : 90 f5 __ BCC $103b ; (nforml.l1022 + 0)
.s1023:
1046 : 84 3b __ STY ACCU + 0 
.s23:
1048 : a9 00 __ LDA #$00
104a : 85 3c __ STA ACCU + 1 
.s1001:
104c : 60 __ __ RTS
.s38:
104d : a6 4a __ LDX T6 + 0 
104f : e0 10 __ CPX #$10
1051 : b0 1a __ BCS $106d ; (nforml.l27 + 0)
.s25:
1053 : a0 00 __ LDY #$00
.l1020:
1055 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
1058 : 91 2f __ STA (P2),y ; (str + 0)
105a : c8 __ __ INY
105b : e8 __ __ INX
105c : e0 10 __ CPX #$10
105e : 90 f5 __ BCC $1055 ; (nforml.l1020 + 0)
.s1021:
1060 : 84 3b __ STY ACCU + 0 
1062 : b0 09 __ BCS $106d ; (nforml.l27 + 0)
.s28:
1064 : 88 __ __ DEY
1065 : b1 2d __ LDA (P0),y ; (si + 0)
1067 : a4 3b __ LDY ACCU + 0 
1069 : 91 2f __ STA (P2),y ; (str + 0)
106b : e6 3b __ INC ACCU + 0 
.l27:
106d : a5 3b __ LDA ACCU + 0 
106f : a0 01 __ LDY #$01
1071 : d1 2d __ CMP (P0),y ; (si + 0)
1073 : 90 ef __ BCC $1064 ; (nforml.s28 + 0)
1075 : b0 d1 __ BCS $1048 ; (nforml.s23 + 0)
.l6:
1077 : a5 31 __ LDA P4 ; (v + 0)
1079 : 85 3b __ STA ACCU + 0 
107b : a5 32 __ LDA P5 ; (v + 1)
107d : 85 3c __ STA ACCU + 1 
107f : a5 33 __ LDA P6 ; (v + 2)
1081 : 85 3d __ STA ACCU + 2 
1083 : a5 34 __ LDA P7 ; (v + 3)
1085 : 85 3e __ STA ACCU + 3 
1087 : a5 47 __ LDA T1 + 0 
1089 : 85 23 __ STA WORK + 0 
108b : a5 48 __ LDA T1 + 1 
108d : 85 24 __ STA WORK + 1 
108f : a9 00 __ LDA #$00
1091 : 85 25 __ STA WORK + 2 
1093 : 85 26 __ STA WORK + 3 
1095 : 20 7b 26 JSR $267b ; (divmod32 + 0)
1098 : a5 28 __ LDA WORK + 5 
109a : 30 08 __ BMI $10a4 ; (nforml.s131 + 0)
.s1010:
109c : d0 0a __ BNE $10a8 ; (nforml.s130 + 0)
.s1009:
109e : a5 27 __ LDA WORK + 4 
10a0 : c9 0a __ CMP #$0a
10a2 : b0 04 __ BCS $10a8 ; (nforml.s130 + 0)
.s131:
10a4 : a9 30 __ LDA #$30
10a6 : d0 07 __ BNE $10af ; (nforml.s132 + 0)
.s130:
10a8 : a0 03 __ LDY #$03
10aa : b1 2d __ LDA (P0),y ; (si + 0)
10ac : 38 __ __ SEC
10ad : e9 0a __ SBC #$0a
.s132:
10af : c6 4a __ DEC T6 + 0 
10b1 : 18 __ __ CLC
10b2 : 65 27 __ ADC WORK + 4 
10b4 : a6 4a __ LDX T6 + 0 
10b6 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
10b9 : a5 3b __ LDA ACCU + 0 
10bb : 85 31 __ STA P4 ; (v + 0)
10bd : a5 3c __ LDA ACCU + 1 
10bf : 85 32 __ STA P5 ; (v + 1)
10c1 : a5 3d __ LDA ACCU + 2 
10c3 : 85 33 __ STA P6 ; (v + 2)
10c5 : a5 3e __ LDA ACCU + 3 
10c7 : 85 34 __ STA P7 ; (v + 3)
10c9 : d0 ac __ BNE $1077 ; (nforml.l6 + 0)
.s1004:
10cb : a5 33 __ LDA P6 ; (v + 2)
10cd : d0 a8 __ BNE $1077 ; (nforml.l6 + 0)
.s1005:
10cf : a5 32 __ LDA P5 ; (v + 1)
10d1 : d0 a4 __ BNE $1077 ; (nforml.l6 + 0)
.s1006:
10d3 : c5 31 __ CMP P4 ; (v + 0)
10d5 : 90 a0 __ BCC $1077 ; (nforml.l6 + 0)
10d7 : 4c 9c 0f JMP $0f9c ; (nforml.s7 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->i16
.s0:
10da : a5 36 __ LDA P9 ; (f + 1)
10dc : 85 48 __ STA T0 + 1 
10de : a5 37 __ LDA P10 ; (f + 2)
10e0 : 85 49 __ STA T0 + 2 
10e2 : a5 38 __ LDA P11 ; (f + 3)
10e4 : 29 7f __ AND #$7f
10e6 : 05 37 __ ORA P10 ; (f + 2)
10e8 : 05 36 __ ORA P9 ; (f + 1)
10ea : 05 35 __ ORA P8 ; (f + 0)
10ec : f0 21 __ BEQ $110f ; (nformf.s2 + 0)
.s1074:
10ee : 24 38 __ BIT P11 ; (f + 3)
10f0 : 10 1d __ BPL $110f ; (nformf.s2 + 0)
.s1:
10f2 : a9 2d __ LDA #$2d
10f4 : a0 00 __ LDY #$00
10f6 : 91 33 __ STA (P6),y ; (str + 0)
10f8 : a5 38 __ LDA P11 ; (f + 3)
10fa : 49 80 __ EOR #$80
10fc : 85 38 __ STA P11 ; (f + 3)
10fe : 85 30 __ STA P3 
1100 : a5 35 __ LDA P8 ; (f + 0)
1102 : 85 2d __ STA P0 
1104 : a5 36 __ LDA P9 ; (f + 1)
1106 : 85 2e __ STA P1 
1108 : a5 37 __ LDA P10 ; (f + 2)
110a : 85 2f __ STA P2 
110c : 4c 0a 16 JMP $160a ; (nformf.s300 + 0)
.s2:
110f : a5 35 __ LDA P8 ; (f + 0)
1111 : 85 2d __ STA P0 
1113 : a5 36 __ LDA P9 ; (f + 1)
1115 : 85 2e __ STA P1 
1117 : a5 37 __ LDA P10 ; (f + 2)
1119 : 85 2f __ STA P2 
111b : a5 38 __ LDA P11 ; (f + 3)
111d : 85 30 __ STA P3 
111f : a0 06 __ LDY #$06
1121 : b1 31 __ LDA (P4),y ; (si + 0)
1123 : f0 09 __ BEQ $112e ; (nformf.s3 + 0)
.s4:
1125 : a9 2b __ LDA #$2b
1127 : a0 00 __ LDY #$00
1129 : 91 33 __ STA (P6),y ; (str + 0)
112b : 4c 0a 16 JMP $160a ; (nformf.s300 + 0)
.s3:
112e : 20 20 16 JSR $1620 ; (isinf.s0 + 0)
1131 : aa __ __ TAX
1132 : a9 00 __ LDA #$00
1134 : 85 58 __ STA T9 + 0 
1136 : 8a __ __ TXA
1137 : f0 09 __ BEQ $1142 ; (nformf.s8 + 0)
.s228:
1139 : a9 00 __ LDA #$00
113b : 85 47 __ STA T0 + 0 
113d : a9 02 __ LDA #$02
113f : 4c dc 15 JMP $15dc ; (nformf.s7 + 0)
.s8:
1142 : a5 31 __ LDA P4 ; (si + 0)
1144 : 85 4f __ STA T2 + 0 
1146 : a5 32 __ LDA P5 ; (si + 1)
1148 : 85 50 __ STA T2 + 1 
114a : a0 02 __ LDY #$02
114c : b1 31 __ LDA (P4),y ; (si + 0)
114e : c9 ff __ CMP #$ff
1150 : d0 02 __ BNE $1154 ; (nformf.s196 + 0)
.s197:
1152 : a9 06 __ LDA #$06
.s196:
1154 : 86 53 __ STX T4 + 0 
1156 : 86 54 __ STX T4 + 1 
1158 : 85 51 __ STA T3 + 0 
115a : 85 56 __ STA T6 + 0 
115c : a5 38 __ LDA P11 ; (f + 3)
115e : 85 4a __ STA T0 + 3 
1160 : 29 7f __ AND #$7f
1162 : 05 37 __ ORA P10 ; (f + 2)
1164 : 05 36 __ ORA P9 ; (f + 1)
1166 : a6 35 __ LDX P8 ; (f + 0)
1168 : 86 47 __ STX T0 + 0 
116a : 05 35 __ ORA P8 ; (f + 0)
116c : d0 03 __ BNE $1171 ; (nformf.s95 + 0)
116e : 4c a5 12 JMP $12a5 ; (nformf.s12 + 0)
.s95:
1171 : a5 38 __ LDA P11 ; (f + 3)
1173 : 10 03 __ BPL $1178 ; (nformf.s1069 + 0)
1175 : 4c f7 11 JMP $11f7 ; (nformf.l17 + 0)
.s1069:
1178 : c9 44 __ CMP #$44
117a : d0 0d __ BNE $1189 ; (nformf.l1073 + 0)
.s1070:
117c : a5 37 __ LDA P10 ; (f + 2)
117e : c9 7a __ CMP #$7a
1180 : d0 07 __ BNE $1189 ; (nformf.l1073 + 0)
.s1071:
1182 : a5 36 __ LDA P9 ; (f + 1)
1184 : d0 03 __ BNE $1189 ; (nformf.l1073 + 0)
.s1072:
1186 : 8a __ __ TXA
1187 : f0 02 __ BEQ $118b ; (nformf.l14 + 0)
.l1073:
1189 : 90 54 __ BCC $11df ; (nformf.s94 + 0)
.l14:
118b : 18 __ __ CLC
118c : a5 53 __ LDA T4 + 0 
118e : 69 03 __ ADC #$03
1190 : 85 53 __ STA T4 + 0 
1192 : 90 02 __ BCC $1196 ; (nformf.s1126 + 0)
.s1125:
1194 : e6 54 __ INC T4 + 1 
.s1126:
1196 : a5 47 __ LDA T0 + 0 
1198 : 85 3b __ STA ACCU + 0 
119a : a5 48 __ LDA T0 + 1 
119c : 85 3c __ STA ACCU + 1 
119e : a5 49 __ LDA T0 + 2 
11a0 : 85 3d __ STA ACCU + 2 
11a2 : a5 4a __ LDA T0 + 3 
11a4 : 85 3e __ STA ACCU + 3 
11a6 : a9 00 __ LDA #$00
11a8 : 85 23 __ STA WORK + 0 
11aa : 85 24 __ STA WORK + 1 
11ac : a9 7a __ LDA #$7a
11ae : 85 25 __ STA WORK + 2 
11b0 : a9 44 __ LDA #$44
11b2 : 85 26 __ STA WORK + 3 
11b4 : 20 5f 22 JSR $225f ; (freg + 20)
11b7 : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
11ba : a5 3b __ LDA ACCU + 0 
11bc : 85 47 __ STA T0 + 0 
11be : a5 3c __ LDA ACCU + 1 
11c0 : 85 48 __ STA T0 + 1 
11c2 : a6 3d __ LDX ACCU + 2 
11c4 : 86 49 __ STX T0 + 2 
11c6 : a5 3e __ LDA ACCU + 3 
11c8 : 85 4a __ STA T0 + 3 
11ca : 30 13 __ BMI $11df ; (nformf.s94 + 0)
.s1061:
11cc : c9 44 __ CMP #$44
11ce : d0 b9 __ BNE $1189 ; (nformf.l1073 + 0)
.s1062:
11d0 : e0 7a __ CPX #$7a
11d2 : d0 b5 __ BNE $1189 ; (nformf.l1073 + 0)
.s1063:
11d4 : a5 3c __ LDA ACCU + 1 
11d6 : 38 __ __ SEC
11d7 : d0 b0 __ BNE $1189 ; (nformf.l1073 + 0)
.s1064:
11d9 : a5 3b __ LDA ACCU + 0 
11db : f0 ae __ BEQ $118b ; (nformf.l14 + 0)
11dd : d0 aa __ BNE $1189 ; (nformf.l1073 + 0)
.s94:
11df : a5 4a __ LDA T0 + 3 
11e1 : 30 14 __ BMI $11f7 ; (nformf.l17 + 0)
.s1053:
11e3 : c9 3f __ CMP #$3f
11e5 : d0 0e __ BNE $11f5 ; (nformf.s1049 + 0)
.s1054:
11e7 : a5 49 __ LDA T0 + 2 
11e9 : c9 80 __ CMP #$80
11eb : d0 08 __ BNE $11f5 ; (nformf.s1049 + 0)
.s1055:
11ed : a5 48 __ LDA T0 + 1 
11ef : d0 04 __ BNE $11f5 ; (nformf.s1049 + 0)
.s1056:
11f1 : a5 47 __ LDA T0 + 0 
11f3 : f0 49 __ BEQ $123e ; (nformf.s93 + 0)
.s1049:
11f5 : b0 47 __ BCS $123e ; (nformf.s93 + 0)
.l17:
11f7 : 38 __ __ SEC
11f8 : a5 53 __ LDA T4 + 0 
11fa : e9 03 __ SBC #$03
11fc : 85 53 __ STA T4 + 0 
11fe : b0 02 __ BCS $1202 ; (nformf.s1120 + 0)
.s1119:
1200 : c6 54 __ DEC T4 + 1 
.s1120:
1202 : a9 00 __ LDA #$00
1204 : 85 3b __ STA ACCU + 0 
1206 : 85 3c __ STA ACCU + 1 
1208 : a9 7a __ LDA #$7a
120a : 85 3d __ STA ACCU + 2 
120c : a9 44 __ LDA #$44
120e : 85 3e __ STA ACCU + 3 
1210 : a2 47 __ LDX #$47
1212 : 20 4f 22 JSR $224f ; (freg + 4)
1215 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1218 : a5 3b __ LDA ACCU + 0 
121a : 85 47 __ STA T0 + 0 
121c : a5 3c __ LDA ACCU + 1 
121e : 85 48 __ STA T0 + 1 
1220 : a6 3d __ LDX ACCU + 2 
1222 : 86 49 __ STX T0 + 2 
1224 : a5 3e __ LDA ACCU + 3 
1226 : 85 4a __ STA T0 + 3 
1228 : 30 cd __ BMI $11f7 ; (nformf.l17 + 0)
.s1045:
122a : c9 3f __ CMP #$3f
122c : 90 c9 __ BCC $11f7 ; (nformf.l17 + 0)
.s1130:
122e : d0 0e __ BNE $123e ; (nformf.s93 + 0)
.s1046:
1230 : e0 80 __ CPX #$80
1232 : 90 c3 __ BCC $11f7 ; (nformf.l17 + 0)
.s1131:
1234 : d0 08 __ BNE $123e ; (nformf.s93 + 0)
.s1047:
1236 : a5 3c __ LDA ACCU + 1 
1238 : d0 bb __ BNE $11f5 ; (nformf.s1049 + 0)
.s1048:
123a : a5 3b __ LDA ACCU + 0 
123c : d0 b7 __ BNE $11f5 ; (nformf.s1049 + 0)
.s93:
123e : a5 4a __ LDA T0 + 3 
1240 : 30 63 __ BMI $12a5 ; (nformf.s12 + 0)
.s1037:
1242 : c9 41 __ CMP #$41
1244 : d0 0e __ BNE $1254 ; (nformf.l1041 + 0)
.s1038:
1246 : a5 49 __ LDA T0 + 2 
1248 : c9 20 __ CMP #$20
124a : d0 08 __ BNE $1254 ; (nformf.l1041 + 0)
.s1039:
124c : a5 48 __ LDA T0 + 1 
124e : d0 04 __ BNE $1254 ; (nformf.l1041 + 0)
.s1040:
1250 : a5 47 __ LDA T0 + 0 
1252 : f0 02 __ BEQ $1256 ; (nformf.l20 + 0)
.l1041:
1254 : 90 4f __ BCC $12a5 ; (nformf.s12 + 0)
.l20:
1256 : e6 53 __ INC T4 + 0 
1258 : d0 02 __ BNE $125c ; (nformf.s1124 + 0)
.s1123:
125a : e6 54 __ INC T4 + 1 
.s1124:
125c : a5 47 __ LDA T0 + 0 
125e : 85 3b __ STA ACCU + 0 
1260 : a5 48 __ LDA T0 + 1 
1262 : 85 3c __ STA ACCU + 1 
1264 : a5 49 __ LDA T0 + 2 
1266 : 85 3d __ STA ACCU + 2 
1268 : a5 4a __ LDA T0 + 3 
126a : 85 3e __ STA ACCU + 3 
126c : a9 00 __ LDA #$00
126e : 85 23 __ STA WORK + 0 
1270 : 85 24 __ STA WORK + 1 
1272 : a9 20 __ LDA #$20
1274 : 85 25 __ STA WORK + 2 
1276 : a9 41 __ LDA #$41
1278 : 85 26 __ STA WORK + 3 
127a : 20 5f 22 JSR $225f ; (freg + 20)
127d : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
1280 : a5 3b __ LDA ACCU + 0 
1282 : 85 47 __ STA T0 + 0 
1284 : a5 3c __ LDA ACCU + 1 
1286 : 85 48 __ STA T0 + 1 
1288 : a6 3d __ LDX ACCU + 2 
128a : 86 49 __ STX T0 + 2 
128c : a5 3e __ LDA ACCU + 3 
128e : 85 4a __ STA T0 + 3 
1290 : 30 13 __ BMI $12a5 ; (nformf.s12 + 0)
.s1029:
1292 : c9 41 __ CMP #$41
1294 : d0 be __ BNE $1254 ; (nformf.l1041 + 0)
.s1030:
1296 : e0 20 __ CPX #$20
1298 : d0 ba __ BNE $1254 ; (nformf.l1041 + 0)
.s1031:
129a : a5 3c __ LDA ACCU + 1 
129c : 38 __ __ SEC
129d : d0 b5 __ BNE $1254 ; (nformf.l1041 + 0)
.s1032:
129f : a5 3b __ LDA ACCU + 0 
12a1 : f0 b3 __ BEQ $1256 ; (nformf.l20 + 0)
12a3 : d0 af __ BNE $1254 ; (nformf.l1041 + 0)
.s12:
12a5 : ad f8 9e LDA $9ef8 ; (sstack + 0)
12a8 : c9 65 __ CMP #$65
12aa : d0 04 __ BNE $12b0 ; (nformf.s1003 + 0)
.s1002:
12ac : a9 01 __ LDA #$01
12ae : d0 02 __ BNE $12b2 ; (nformf.s1004 + 0)
.s1003:
12b0 : a9 00 __ LDA #$00
.s1004:
12b2 : 85 59 __ STA T10 + 0 
12b4 : a6 51 __ LDX T3 + 0 
12b6 : e8 __ __ INX
12b7 : 86 55 __ STX T5 + 0 
12b9 : ad f8 9e LDA $9ef8 ; (sstack + 0)
12bc : c9 67 __ CMP #$67
12be : d0 13 __ BNE $12d3 ; (nformf.s24 + 0)
.s22:
12c0 : a5 54 __ LDA T4 + 1 
12c2 : 30 08 __ BMI $12cc ; (nformf.s25 + 0)
.s1025:
12c4 : d0 06 __ BNE $12cc ; (nformf.s25 + 0)
.s1024:
12c6 : a5 53 __ LDA T4 + 0 
12c8 : c9 04 __ CMP #$04
12ca : 90 07 __ BCC $12d3 ; (nformf.s24 + 0)
.s25:
12cc : a9 01 __ LDA #$01
12ce : 85 59 __ STA T10 + 0 
12d0 : 4c 42 15 JMP $1542 ; (nformf.s30 + 0)
.s24:
12d3 : a5 59 __ LDA T10 + 0 
12d5 : d0 f9 __ BNE $12d0 ; (nformf.s25 + 4)
.s92:
12d7 : 24 54 __ BIT T4 + 1 
12d9 : 10 43 __ BPL $131e ; (nformf.s34 + 0)
.s33:
12db : a5 47 __ LDA T0 + 0 
12dd : 85 3b __ STA ACCU + 0 
12df : a5 48 __ LDA T0 + 1 
12e1 : 85 3c __ STA ACCU + 1 
12e3 : a5 49 __ LDA T0 + 2 
12e5 : 85 3d __ STA ACCU + 2 
12e7 : a5 4a __ LDA T0 + 3 
12e9 : 85 3e __ STA ACCU + 3 
.l1081:
12eb : a9 00 __ LDA #$00
12ed : 85 23 __ STA WORK + 0 
12ef : 85 24 __ STA WORK + 1 
12f1 : a9 20 __ LDA #$20
12f3 : 85 25 __ STA WORK + 2 
12f5 : a9 41 __ LDA #$41
12f7 : 85 26 __ STA WORK + 3 
12f9 : 20 5f 22 JSR $225f ; (freg + 20)
12fc : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
12ff : 18 __ __ CLC
1300 : a5 53 __ LDA T4 + 0 
1302 : 69 01 __ ADC #$01
1304 : 85 53 __ STA T4 + 0 
1306 : a5 54 __ LDA T4 + 1 
1308 : 69 00 __ ADC #$00
130a : 85 54 __ STA T4 + 1 
130c : 30 dd __ BMI $12eb ; (nformf.l1081 + 0)
.s1082:
130e : a5 3e __ LDA ACCU + 3 
1310 : 85 4a __ STA T0 + 3 
1312 : a5 3d __ LDA ACCU + 2 
1314 : 85 49 __ STA T0 + 2 
1316 : a5 3c __ LDA ACCU + 1 
1318 : 85 48 __ STA T0 + 1 
131a : a5 3b __ LDA ACCU + 0 
131c : 85 47 __ STA T0 + 0 
.s34:
131e : 18 __ __ CLC
131f : a5 51 __ LDA T3 + 0 
1321 : 65 53 __ ADC T4 + 0 
1323 : 18 __ __ CLC
1324 : 69 01 __ ADC #$01
1326 : 85 55 __ STA T5 + 0 
1328 : c9 07 __ CMP #$07
132a : 90 14 __ BCC $1340 ; (nformf.s35 + 0)
.s36:
132c : ad 6c 27 LDA $276c ; (fround5 + 24)
132f : 85 4b __ STA T1 + 0 
1331 : ad 6d 27 LDA $276d ; (fround5 + 25)
1334 : 85 4c __ STA T1 + 1 
1336 : ad 6e 27 LDA $276e ; (fround5 + 26)
1339 : 85 4d __ STA T1 + 2 
133b : ad 6f 27 LDA $276f ; (fround5 + 27)
133e : b0 15 __ BCS $1355 ; (nformf.s319 + 0)
.s35:
1340 : 0a __ __ ASL
1341 : 0a __ __ ASL
1342 : aa __ __ TAX
1343 : bd 50 27 LDA $2750,x ; (divmod32 + 213)
1346 : 85 4b __ STA T1 + 0 
1348 : bd 51 27 LDA $2751,x ; (divmod32 + 214)
134b : 85 4c __ STA T1 + 1 
134d : bd 52 27 LDA $2752,x ; (spentry + 0)
1350 : 85 4d __ STA T1 + 2 
1352 : bd 53 27 LDA $2753,x ; (giocharmap + 0)
.s319:
1355 : 85 4e __ STA T1 + 3 
1357 : a5 47 __ LDA T0 + 0 
1359 : 85 3b __ STA ACCU + 0 
135b : a5 48 __ LDA T0 + 1 
135d : 85 3c __ STA ACCU + 1 
135f : a5 49 __ LDA T0 + 2 
1361 : 85 3d __ STA ACCU + 2 
1363 : a5 4a __ LDA T0 + 3 
1365 : 85 3e __ STA ACCU + 3 
1367 : a2 4b __ LDX #$4b
1369 : 20 4f 22 JSR $224f ; (freg + 4)
136c : 20 96 22 JSR $2296 ; (faddsub + 6)
136f : a5 3c __ LDA ACCU + 1 
1371 : 85 36 __ STA P9 ; (f + 1)
1373 : a5 3d __ LDA ACCU + 2 
1375 : 85 37 __ STA P10 ; (f + 2)
1377 : a6 3b __ LDX ACCU + 0 
1379 : a5 3e __ LDA ACCU + 3 
137b : 85 38 __ STA P11 ; (f + 3)
137d : 30 3a __ BMI $13b9 ; (nformf.s31 + 0)
.s1011:
137f : c9 41 __ CMP #$41
1381 : d0 0d __ BNE $1390 ; (nformf.s1015 + 0)
.s1012:
1383 : a5 37 __ LDA P10 ; (f + 2)
1385 : c9 20 __ CMP #$20
1387 : d0 07 __ BNE $1390 ; (nformf.s1015 + 0)
.s1013:
1389 : a5 36 __ LDA P9 ; (f + 1)
138b : d0 03 __ BNE $1390 ; (nformf.s1015 + 0)
.s1014:
138d : 8a __ __ TXA
138e : f0 02 __ BEQ $1392 ; (nformf.s38 + 0)
.s1015:
1390 : 90 27 __ BCC $13b9 ; (nformf.s31 + 0)
.s38:
1392 : a9 00 __ LDA #$00
1394 : 85 23 __ STA WORK + 0 
1396 : 85 24 __ STA WORK + 1 
1398 : a9 20 __ LDA #$20
139a : 85 25 __ STA WORK + 2 
139c : a9 41 __ LDA #$41
139e : 85 26 __ STA WORK + 3 
13a0 : 20 5f 22 JSR $225f ; (freg + 20)
13a3 : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
13a6 : a5 3c __ LDA ACCU + 1 
13a8 : 85 36 __ STA P9 ; (f + 1)
13aa : a5 3d __ LDA ACCU + 2 
13ac : 85 37 __ STA P10 ; (f + 2)
13ae : a5 3e __ LDA ACCU + 3 
13b0 : 85 38 __ STA P11 ; (f + 3)
13b2 : a6 51 __ LDX T3 + 0 
13b4 : ca __ __ DEX
13b5 : 86 56 __ STX T6 + 0 
13b7 : a6 3b __ LDX ACCU + 0 
.s31:
13b9 : 38 __ __ SEC
13ba : a5 55 __ LDA T5 + 0 
13bc : e5 56 __ SBC T6 + 0 
13be : 85 51 __ STA T3 + 0 
13c0 : a9 14 __ LDA #$14
13c2 : c5 55 __ CMP T5 + 0 
13c4 : b0 02 __ BCS $13c8 ; (nformf.s49 + 0)
.s47:
13c6 : 85 55 __ STA T5 + 0 
.s49:
13c8 : a5 51 __ LDA T3 + 0 
13ca : d0 08 __ BNE $13d4 ; (nformf.s91 + 0)
.s50:
13cc : a9 30 __ LDA #$30
13ce : a4 58 __ LDY T9 + 0 
13d0 : 91 33 __ STA (P6),y ; (str + 0)
13d2 : e6 58 __ INC T9 + 0 
.s91:
13d4 : a9 00 __ LDA #$00
13d6 : 85 5a __ STA T11 + 0 
13d8 : c5 51 __ CMP T3 + 0 
13da : f0 6f __ BEQ $144b ; (nformf.l57 + 0)
.s59:
13dc : c9 07 __ CMP #$07
13de : 90 04 __ BCC $13e4 ; (nformf.s61 + 0)
.l60:
13e0 : a9 30 __ LDA #$30
13e2 : b0 55 __ BCS $1439 ; (nformf.l53 + 0)
.s61:
13e4 : 86 3b __ STX ACCU + 0 
13e6 : 86 47 __ STX T0 + 0 
13e8 : a5 36 __ LDA P9 ; (f + 1)
13ea : 85 3c __ STA ACCU + 1 
13ec : 85 48 __ STA T0 + 1 
13ee : a5 37 __ LDA P10 ; (f + 2)
13f0 : 85 3d __ STA ACCU + 2 
13f2 : 85 49 __ STA T0 + 2 
13f4 : a5 38 __ LDA P11 ; (f + 3)
13f6 : 85 3e __ STA ACCU + 3 
13f8 : 85 4a __ STA T0 + 3 
13fa : 20 df 25 JSR $25df ; (f32_to_i16 + 0)
13fd : a5 3b __ LDA ACCU + 0 
13ff : 85 57 __ STA T7 + 0 
1401 : 20 2d 26 JSR $262d ; (sint16_to_float + 0)
1404 : a2 47 __ LDX #$47
1406 : 20 4f 22 JSR $224f ; (freg + 4)
1409 : a5 3e __ LDA ACCU + 3 
140b : 49 80 __ EOR #$80
140d : 85 3e __ STA ACCU + 3 
140f : 20 96 22 JSR $2296 ; (faddsub + 6)
1412 : a9 00 __ LDA #$00
1414 : 85 23 __ STA WORK + 0 
1416 : 85 24 __ STA WORK + 1 
1418 : a9 20 __ LDA #$20
141a : 85 25 __ STA WORK + 2 
141c : a9 41 __ LDA #$41
141e : 85 26 __ STA WORK + 3 
1420 : 20 5f 22 JSR $225f ; (freg + 20)
1423 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1426 : a5 3c __ LDA ACCU + 1 
1428 : 85 36 __ STA P9 ; (f + 1)
142a : a5 3d __ LDA ACCU + 2 
142c : 85 37 __ STA P10 ; (f + 2)
142e : a5 3e __ LDA ACCU + 3 
1430 : 85 38 __ STA P11 ; (f + 3)
1432 : 18 __ __ CLC
1433 : a5 57 __ LDA T7 + 0 
1435 : 69 30 __ ADC #$30
1437 : a6 3b __ LDX ACCU + 0 
.l53:
1439 : a4 58 __ LDY T9 + 0 
143b : 91 33 __ STA (P6),y ; (str + 0)
143d : e6 58 __ INC T9 + 0 
143f : e6 5a __ INC T11 + 0 
1441 : a5 5a __ LDA T11 + 0 
1443 : c5 55 __ CMP T5 + 0 
1445 : b0 14 __ BCS $145b ; (nformf.s56 + 0)
.s54:
1447 : c5 51 __ CMP T3 + 0 
1449 : d0 91 __ BNE $13dc ; (nformf.s59 + 0)
.l57:
144b : a9 2e __ LDA #$2e
144d : a4 58 __ LDY T9 + 0 
144f : 91 33 __ STA (P6),y ; (str + 0)
1451 : e6 58 __ INC T9 + 0 
1453 : a5 5a __ LDA T11 + 0 
1455 : c9 07 __ CMP #$07
1457 : 90 8b __ BCC $13e4 ; (nformf.s61 + 0)
1459 : b0 85 __ BCS $13e0 ; (nformf.l60 + 0)
.s56:
145b : a5 59 __ LDA T10 + 0 
145d : f0 66 __ BEQ $14c5 ; (nformf.s9 + 0)
.s63:
145f : a0 03 __ LDY #$03
1461 : b1 4f __ LDA (T2 + 0),y 
1463 : 69 03 __ ADC #$03
1465 : a4 58 __ LDY T9 + 0 
1467 : 91 33 __ STA (P6),y ; (str + 0)
1469 : c8 __ __ INY
146a : 84 58 __ STY T9 + 0 
146c : 24 54 __ BIT T4 + 1 
146e : 30 06 __ BMI $1476 ; (nformf.s66 + 0)
.s67:
1470 : a9 2b __ LDA #$2b
1472 : 91 33 __ STA (P6),y ; (str + 0)
1474 : d0 11 __ BNE $1487 ; (nformf.s68 + 0)
.s66:
1476 : a9 2d __ LDA #$2d
1478 : 91 33 __ STA (P6),y ; (str + 0)
147a : 38 __ __ SEC
147b : a9 00 __ LDA #$00
147d : e5 53 __ SBC T4 + 0 
147f : 85 53 __ STA T4 + 0 
1481 : a9 00 __ LDA #$00
1483 : e5 54 __ SBC T4 + 1 
1485 : 85 54 __ STA T4 + 1 
.s68:
1487 : e6 58 __ INC T9 + 0 
1489 : a5 53 __ LDA T4 + 0 
148b : 85 3b __ STA ACCU + 0 
148d : a5 54 __ LDA T4 + 1 
148f : 85 3c __ STA ACCU + 1 
1491 : a9 0a __ LDA #$0a
1493 : 85 23 __ STA WORK + 0 
1495 : a9 00 __ LDA #$00
1497 : 85 24 __ STA WORK + 1 
1499 : 20 f3 24 JSR $24f3 ; (divs16 + 0)
149c : 18 __ __ CLC
149d : a5 3b __ LDA ACCU + 0 
149f : 69 30 __ ADC #$30
14a1 : a4 58 __ LDY T9 + 0 
14a3 : 91 33 __ STA (P6),y ; (str + 0)
14a5 : e6 58 __ INC T9 + 0 
14a7 : a5 53 __ LDA T4 + 0 
14a9 : 85 3b __ STA ACCU + 0 
14ab : a5 54 __ LDA T4 + 1 
14ad : 85 3c __ STA ACCU + 1 
14af : a9 0a __ LDA #$0a
14b1 : 85 23 __ STA WORK + 0 
14b3 : a9 00 __ LDA #$00
14b5 : 85 24 __ STA WORK + 1 
14b7 : 20 b2 25 JSR $25b2 ; (mods16 + 0)
14ba : 18 __ __ CLC
14bb : a5 25 __ LDA WORK + 2 
14bd : 69 30 __ ADC #$30
14bf : a4 58 __ LDY T9 + 0 
14c1 : 91 33 __ STA (P6),y ; (str + 0)
14c3 : e6 58 __ INC T9 + 0 
.s9:
14c5 : a5 58 __ LDA T9 + 0 
14c7 : a0 01 __ LDY #$01
14c9 : d1 31 __ CMP (P4),y ; (si + 0)
14cb : b0 5f __ BCS $152c ; (nformf.s1001 + 0)
.s69:
14cd : a0 07 __ LDY #$07
14cf : b1 31 __ LDA (P4),y ; (si + 0)
14d1 : f0 04 __ BEQ $14d7 ; (nformf.s73 + 0)
.s1083:
14d3 : a6 58 __ LDX T9 + 0 
14d5 : 90 5c __ BCC $1533 ; (nformf.l75 + 0)
.s73:
14d7 : a5 58 __ LDA T9 + 0 
14d9 : f0 32 __ BEQ $150d ; (nformf.s82 + 0)
.s112:
14db : a9 01 __ LDA #$01
14dd : 85 55 __ STA T5 + 0 
14df : 85 4f __ STA T2 + 0 
14e1 : a6 34 __ LDX P7 ; (str + 1)
14e3 : 38 __ __ SEC
.l1116:
14e4 : a0 01 __ LDY #$01
14e6 : b1 31 __ LDA (P4),y ; (si + 0)
14e8 : e5 4f __ SBC T2 + 0 
14ea : 85 51 __ STA T3 + 0 
14ec : 8a __ __ TXA
14ed : 69 ff __ ADC #$ff
14ef : 85 52 __ STA T3 + 1 
14f1 : 38 __ __ SEC
14f2 : a5 58 __ LDA T9 + 0 
14f4 : e5 4f __ SBC T2 + 0 
14f6 : 85 53 __ STA T4 + 0 
14f8 : 8a __ __ TXA
14f9 : 69 ff __ ADC #$ff
14fb : 85 54 __ STA T4 + 1 
14fd : a4 33 __ LDY P6 ; (str + 0)
14ff : b1 53 __ LDA (T4 + 0),y 
1501 : 91 51 __ STA (T3 + 0),y 
1503 : e6 4f __ INC T2 + 0 
1505 : e6 55 __ INC T5 + 0 
1507 : a5 58 __ LDA T9 + 0 
1509 : c5 55 __ CMP T5 + 0 
150b : b0 d7 __ BCS $14e4 ; (nformf.l1116 + 0)
.s82:
150d : a9 00 __ LDA #$00
150f : 85 53 __ STA T4 + 0 
1511 : 90 08 __ BCC $151b ; (nformf.l83 + 0)
.s84:
1513 : a9 20 __ LDA #$20
1515 : a4 53 __ LDY T4 + 0 
1517 : 91 33 __ STA (P6),y ; (str + 0)
1519 : e6 53 __ INC T4 + 0 
.l83:
151b : a0 01 __ LDY #$01
151d : b1 31 __ LDA (P4),y ; (si + 0)
151f : 38 __ __ SEC
1520 : e5 58 __ SBC T9 + 0 
1522 : 90 ef __ BCC $1513 ; (nformf.s84 + 0)
.s1005:
1524 : c5 53 __ CMP T4 + 0 
1526 : 90 02 __ BCC $152a ; (nformf.s74 + 0)
.s1118:
1528 : d0 e9 __ BNE $1513 ; (nformf.s84 + 0)
.s74:
152a : b1 31 __ LDA (P4),y ; (si + 0)
.s1001:
152c : 85 3b __ STA ACCU + 0 
152e : a9 00 __ LDA #$00
1530 : 85 3c __ STA ACCU + 1 
1532 : 60 __ __ RTS
.l75:
1533 : 8a __ __ TXA
1534 : a0 01 __ LDY #$01
1536 : d1 31 __ CMP (P4),y ; (si + 0)
1538 : b0 f0 __ BCS $152a ; (nformf.s74 + 0)
.s76:
153a : a8 __ __ TAY
153b : a9 20 __ LDA #$20
153d : 91 33 __ STA (P6),y ; (str + 0)
153f : e8 __ __ INX
1540 : 90 f1 __ BCC $1533 ; (nformf.l75 + 0)
.s30:
1542 : a5 55 __ LDA T5 + 0 
1544 : c9 07 __ CMP #$07
1546 : 90 14 __ BCC $155c ; (nformf.s41 + 0)
.s42:
1548 : ad 6c 27 LDA $276c ; (fround5 + 24)
154b : 85 4b __ STA T1 + 0 
154d : ad 6d 27 LDA $276d ; (fround5 + 25)
1550 : 85 4c __ STA T1 + 1 
1552 : ad 6e 27 LDA $276e ; (fround5 + 26)
1555 : 85 4d __ STA T1 + 2 
1557 : ad 6f 27 LDA $276f ; (fround5 + 27)
155a : b0 15 __ BCS $1571 ; (nformf.s312 + 0)
.s41:
155c : 0a __ __ ASL
155d : 0a __ __ ASL
155e : aa __ __ TAX
155f : bd 50 27 LDA $2750,x ; (divmod32 + 213)
1562 : 85 4b __ STA T1 + 0 
1564 : bd 51 27 LDA $2751,x ; (divmod32 + 214)
1567 : 85 4c __ STA T1 + 1 
1569 : bd 52 27 LDA $2752,x ; (spentry + 0)
156c : 85 4d __ STA T1 + 2 
156e : bd 53 27 LDA $2753,x ; (giocharmap + 0)
.s312:
1571 : 85 4e __ STA T1 + 3 
1573 : a5 47 __ LDA T0 + 0 
1575 : 85 3b __ STA ACCU + 0 
1577 : a5 48 __ LDA T0 + 1 
1579 : 85 3c __ STA ACCU + 1 
157b : a5 49 __ LDA T0 + 2 
157d : 85 3d __ STA ACCU + 2 
157f : a5 4a __ LDA T0 + 3 
1581 : 85 3e __ STA ACCU + 3 
1583 : a2 4b __ LDX #$4b
1585 : 20 4f 22 JSR $224f ; (freg + 4)
1588 : 20 96 22 JSR $2296 ; (faddsub + 6)
158b : a5 3c __ LDA ACCU + 1 
158d : 85 36 __ STA P9 ; (f + 1)
158f : a5 3d __ LDA ACCU + 2 
1591 : 85 37 __ STA P10 ; (f + 2)
1593 : a6 3b __ LDX ACCU + 0 
1595 : a5 3e __ LDA ACCU + 3 
1597 : 85 38 __ STA P11 ; (f + 3)
1599 : 10 03 __ BPL $159e ; (nformf.s1019 + 0)
159b : 4c b9 13 JMP $13b9 ; (nformf.s31 + 0)
.s1019:
159e : c9 41 __ CMP #$41
15a0 : d0 0d __ BNE $15af ; (nformf.s1023 + 0)
.s1020:
15a2 : a5 37 __ LDA P10 ; (f + 2)
15a4 : c9 20 __ CMP #$20
15a6 : d0 07 __ BNE $15af ; (nformf.s1023 + 0)
.s1021:
15a8 : a5 36 __ LDA P9 ; (f + 1)
15aa : d0 03 __ BNE $15af ; (nformf.s1023 + 0)
.s1022:
15ac : 8a __ __ TXA
15ad : f0 02 __ BEQ $15b1 ; (nformf.s44 + 0)
.s1023:
15af : 90 ea __ BCC $159b ; (nformf.s312 + 42)
.s44:
15b1 : a9 00 __ LDA #$00
15b3 : 85 23 __ STA WORK + 0 
15b5 : 85 24 __ STA WORK + 1 
15b7 : a9 20 __ LDA #$20
15b9 : 85 25 __ STA WORK + 2 
15bb : a9 41 __ LDA #$41
15bd : 85 26 __ STA WORK + 3 
15bf : 20 5f 22 JSR $225f ; (freg + 20)
15c2 : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
15c5 : a5 3c __ LDA ACCU + 1 
15c7 : 85 36 __ STA P9 ; (f + 1)
15c9 : a5 3d __ LDA ACCU + 2 
15cb : 85 37 __ STA P10 ; (f + 2)
15cd : a5 3e __ LDA ACCU + 3 
15cf : 85 38 __ STA P11 ; (f + 3)
15d1 : a6 3b __ LDX ACCU + 0 
15d3 : e6 53 __ INC T4 + 0 
15d5 : d0 c4 __ BNE $159b ; (nformf.s312 + 42)
.s1121:
15d7 : e6 54 __ INC T4 + 1 
15d9 : 4c b9 13 JMP $13b9 ; (nformf.s31 + 0)
.s7:
15dc : 85 4b __ STA T1 + 0 
15de : a0 03 __ LDY #$03
15e0 : b1 31 __ LDA (P4),y ; (si + 0)
15e2 : 18 __ __ CLC
15e3 : 69 08 __ ADC #$08
15e5 : a4 47 __ LDY T0 + 0 
15e7 : 91 33 __ STA (P6),y ; (str + 0)
15e9 : 18 __ __ CLC
15ea : a0 03 __ LDY #$03
15ec : b1 31 __ LDA (P4),y ; (si + 0)
15ee : 69 0d __ ADC #$0d
15f0 : a4 47 __ LDY T0 + 0 
15f2 : c8 __ __ INY
15f3 : 91 33 __ STA (P6),y ; (str + 0)
15f5 : a0 03 __ LDY #$03
15f7 : b1 31 __ LDA (P4),y ; (si + 0)
15f9 : 18 __ __ CLC
15fa : 69 05 __ ADC #$05
15fc : a4 4b __ LDY T1 + 0 
15fe : 91 33 __ STA (P6),y ; (str + 0)
1600 : 18 __ __ CLC
1601 : a5 58 __ LDA T9 + 0 
1603 : 69 03 __ ADC #$03
1605 : 85 58 __ STA T9 + 0 
1607 : 4c c5 14 JMP $14c5 ; (nformf.s9 + 0)
.s300:
160a : 20 20 16 JSR $1620 ; (isinf.s0 + 0)
160d : aa __ __ TAX
160e : a9 01 __ LDA #$01
1610 : 85 58 __ STA T9 + 0 
1612 : 8a __ __ TXA
1613 : d0 03 __ BNE $1618 ; (nformf.s226 + 0)
1615 : 4c 42 11 JMP $1142 ; (nformf.s8 + 0)
.s226:
1618 : a9 01 __ LDA #$01
161a : 85 47 __ STA T0 + 0 
161c : a9 03 __ LDA #$03
161e : d0 bc __ BNE $15dc ; (nformf.s7 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
.s0:
1620 : 06 2f __ ASL P2 ; (f + 2)
1622 : a5 30 __ LDA P3 ; (f + 3)
1624 : 2a __ __ ROL
1625 : c9 ff __ CMP #$ff
1627 : d0 03 __ BNE $162c ; (isinf.s1003 + 0)
.s1002:
1629 : a9 01 __ LDA #$01
162b : 60 __ __ RTS
.s1003:
162c : a9 00 __ LDA #$00
.s1001:
162e : 60 __ __ RTS
--------------------------------------------------------------------
162f : __ __ __ BYT 50 4c 65 61 73 65 20 65 6e 74 65 72 20 79 6f 75 : PLease enter you
163f : __ __ __ BYT 72 20 6e 61 6d 65 3a 0a 00                      : r name:..
--------------------------------------------------------------------
scanf: ; scanf(const u8*)->i16
.s0:
1648 : a0 02 __ LDY #$02
164a : b1 43 __ LDA (SP + 0),y 
164c : 85 31 __ STA P4 
164e : c8 __ __ INY
164f : b1 43 __ LDA (SP + 0),y 
1651 : 85 32 __ STA P5 
1653 : a9 00 __ LDA #$00
1655 : 85 35 __ STA P8 
1657 : 85 36 __ STA P9 
1659 : a9 7f __ LDA #$7f
165b : 85 33 __ STA P6 
165d : a9 21 __ LDA #$21
165f : 85 34 __ STA P7 
1661 : 18 __ __ CLC
1662 : a5 43 __ LDA SP + 0 
1664 : 69 04 __ ADC #$04
1666 : 85 47 __ STA T0 + 0 
1668 : 85 37 __ STA P10 
166a : a5 44 __ LDA SP + 1 
166c : 69 00 __ ADC #$00
166e : 85 48 __ STA T0 + 1 
1670 : 85 38 __ STA P11 
1672 : 4c 75 16 JMP $1675 ; (fpscanf.s1000 + 0)
--------------------------------------------------------------------
fpscanf: ; fpscanf(const u8*,i16(*)(void*)*,void*,void**)->i16
.s1000:
1675 : 38 __ __ SEC
1676 : a5 43 __ LDA SP + 0 
1678 : e9 3f __ SBC #$3f
167a : 85 43 __ STA SP + 0 
167c : b0 02 __ BCS $1680 ; (fpscanf.s1000 + 11)
167e : c6 44 __ DEC SP + 1 
1680 : a0 1c __ LDY #$1c
1682 : a2 18 __ LDX #$18
1684 : b5 67 __ LDA T0 + 0,x 
1686 : 91 43 __ STA (SP + 0),y 
1688 : 88 __ __ DEY
1689 : ca __ __ DEX
168a : 10 f8 __ BPL $1684 ; (fpscanf.s1000 + 15)
.s0:
168c : a5 35 __ LDA P8 ; (fparam + 0)
168e : a0 02 __ LDY #$02
1690 : 91 43 __ STA (SP + 0),y 
1692 : a5 36 __ LDA P9 ; (fparam + 1)
1694 : c8 __ __ INY
1695 : 91 43 __ STA (SP + 0),y 
1697 : a9 00 __ LDA #$00
1699 : 85 75 __ STA T4 + 0 
169b : 85 76 __ STA T4 + 1 
169d : a5 33 __ LDA P6 ; (ffunc + 0)
169f : 85 3b __ STA ACCU + 0 
16a1 : a5 34 __ LDA P7 ; (ffunc + 1)
16a3 : 85 3c __ STA ACCU + 1 
16a5 : 20 78 26 JSR $2678 ; (bcexec + 0)
16a8 : a5 3b __ LDA ACCU + 0 
16aa : f0 56 __ BEQ $1702 ; (fpscanf.s3 + 0)
.s539:
16ac : 85 77 __ STA T5 + 0 
16ae : a9 01 __ LDA #$01
16b0 : 85 78 __ STA T6 + 0 
16b2 : a9 00 __ LDA #$00
16b4 : 85 79 __ STA T6 + 1 
.l4:
16b6 : a5 31 __ LDA P4 ; (fmt + 0)
16b8 : 85 67 __ STA T0 + 0 
16ba : 18 __ __ CLC
16bb : 69 01 __ ADC #$01
16bd : 85 31 __ STA P4 ; (fmt + 0)
16bf : a5 32 __ LDA P5 ; (fmt + 1)
16c1 : 85 68 __ STA T0 + 1 
16c3 : 69 00 __ ADC #$00
16c5 : 85 32 __ STA P5 ; (fmt + 1)
16c7 : a0 00 __ LDY #$00
16c9 : b1 67 __ LDA (T0 + 0),y 
16cb : f0 35 __ BEQ $1702 ; (fpscanf.s3 + 0)
.s2:
16cd : c9 20 __ CMP #$20
16cf : d0 03 __ BNE $16d4 ; (fpscanf.s217 + 0)
16d1 : 4c 56 20 JMP $2056 ; (fpscanf.s220 + 0)
.s217:
16d4 : c9 25 __ CMP #$25
16d6 : f0 4a __ BEQ $1722 ; (fpscanf.s19 + 0)
.s211:
16d8 : a5 77 __ LDA T5 + 0 
16da : d1 67 __ CMP (T0 + 0),y 
16dc : d0 24 __ BNE $1702 ; (fpscanf.s3 + 0)
.s212:
16de : a5 35 __ LDA P8 ; (fparam + 0)
16e0 : a0 02 __ LDY #$02
16e2 : 91 43 __ STA (SP + 0),y 
16e4 : a5 36 __ LDA P9 ; (fparam + 1)
16e6 : c8 __ __ INY
16e7 : 91 43 __ STA (SP + 0),y 
16e9 : a5 33 __ LDA P6 ; (ffunc + 0)
16eb : 85 3b __ STA ACCU + 0 
16ed : a5 34 __ LDA P7 ; (ffunc + 1)
16ef : 85 3c __ STA ACCU + 1 
16f1 : 20 78 26 JSR $2678 ; (bcexec + 0)
16f4 : a5 3b __ LDA ACCU + 0 
16f6 : 85 77 __ STA T5 + 0 
16f8 : e6 78 __ INC T6 + 0 
16fa : d0 02 __ BNE $16fe ; (fpscanf.s1 + 0)
.s1125:
16fc : e6 79 __ INC T6 + 1 
.s1:
16fe : a5 77 __ LDA T5 + 0 
1700 : d0 b4 __ BNE $16b6 ; (fpscanf.l4 + 0)
.s3:
1702 : a5 75 __ LDA T4 + 0 
1704 : 85 3b __ STA ACCU + 0 
1706 : a5 76 __ LDA T4 + 1 
1708 : 85 3c __ STA ACCU + 1 
.s1001:
170a : a0 1c __ LDY #$1c
170c : a2 18 __ LDX #$18
170e : b1 43 __ LDA (SP + 0),y 
1710 : 95 67 __ STA T0 + 0,x 
1712 : 88 __ __ DEY
1713 : ca __ __ DEX
1714 : 10 f8 __ BPL $170e ; (fpscanf.s1001 + 4)
1716 : 18 __ __ CLC
1717 : a5 43 __ LDA SP + 0 
1719 : 69 3f __ ADC #$3f
171b : 85 43 __ STA SP + 0 
171d : 90 02 __ BCC $1721 ; (fpscanf.s1001 + 23)
171f : e6 44 __ INC SP + 1 
1721 : 60 __ __ RTS
.s19:
1722 : 84 7d __ STY T9 + 0 
1724 : a5 67 __ LDA T0 + 0 
1726 : 69 01 __ ADC #$01
1728 : 85 31 __ STA P4 ; (fmt + 0)
172a : a5 68 __ LDA T0 + 1 
172c : 69 00 __ ADC #$00
172e : 85 32 __ STA P5 ; (fmt + 1)
1730 : c8 __ __ INY
1731 : 84 7c __ STY T8 + 0 
1733 : a9 ff __ LDA #$ff
1735 : 85 6f __ STA T2 + 0 
1737 : a9 7f __ LDA #$7f
1739 : 85 70 __ STA T2 + 1 
173b : a9 0a __ LDA #$0a
173d : 85 73 __ STA T3 + 0 
173f : b1 67 __ LDA (T0 + 0),y 
1741 : c9 2a __ CMP #$2a
1743 : d0 03 __ BNE $1748 ; (fpscanf.s22 + 0)
1745 : 4c 39 20 JMP $2039 ; (fpscanf.s20 + 0)
.s22:
1748 : 85 7a __ STA T7 + 0 
174a : b1 67 __ LDA (T0 + 0),y 
174c : c9 30 __ CMP #$30
174e : a9 00 __ LDA #$00
1750 : 85 7e __ STA T10 + 0 
1752 : 90 61 __ BCC $17b5 ; (fpscanf.s1183 + 0)
.s26:
1754 : a5 7a __ LDA T7 + 0 
1756 : c9 3a __ CMP #$3a
1758 : b0 5d __ BCS $17b7 ; (fpscanf.s25 + 0)
.s23:
175a : a0 00 __ LDY #$00
175c : b1 31 __ LDA (P4),y ; (fmt + 0)
175e : a8 __ __ TAY
175f : a5 7a __ LDA T7 + 0 
1761 : e9 2f __ SBC #$2f
1763 : 85 6f __ STA T2 + 0 
1765 : a9 00 __ LDA #$00
1767 : e9 00 __ SBC #$00
1769 : a6 3c __ LDX ACCU + 1 
.l703:
176b : 84 7a __ STY T7 + 0 
176d : 85 70 __ STA T2 + 1 
176f : e6 31 __ INC P4 ; (fmt + 0)
1771 : d0 02 __ BNE $1775 ; (fpscanf.s1124 + 0)
.s1123:
1773 : e6 32 __ INC P5 ; (fmt + 1)
.s1124:
1775 : 98 __ __ TYA
1776 : c0 30 __ CPY #$30
1778 : b0 04 __ BCS $177e ; (fpscanf.s30 + 0)
.s1059:
177a : 86 3c __ STX ACCU + 1 
177c : 90 40 __ BCC $17be ; (fpscanf.s34 + 0)
.s30:
177e : c9 3a __ CMP #$3a
1780 : b0 31 __ BCS $17b3 ; (fpscanf.s1060 + 0)
.s28:
1782 : a0 00 __ LDY #$00
1784 : b1 31 __ LDA (P4),y ; (fmt + 0)
1786 : a8 __ __ TAY
1787 : a5 6f __ LDA T2 + 0 
1789 : 0a __ __ ASL
178a : 85 3b __ STA ACCU + 0 
178c : a5 70 __ LDA T2 + 1 
178e : 2a __ __ ROL
178f : 06 3b __ ASL ACCU + 0 
1791 : 2a __ __ ROL
1792 : aa __ __ TAX
1793 : 18 __ __ CLC
1794 : a5 3b __ LDA ACCU + 0 
1796 : 65 6f __ ADC T2 + 0 
1798 : 85 67 __ STA T0 + 0 
179a : 8a __ __ TXA
179b : 65 70 __ ADC T2 + 1 
179d : 06 67 __ ASL T0 + 0 
179f : 2a __ __ ROL
17a0 : 85 68 __ STA T0 + 1 
17a2 : 38 __ __ SEC
17a3 : a5 7a __ LDA T7 + 0 
17a5 : e9 30 __ SBC #$30
17a7 : 18 __ __ CLC
17a8 : 65 67 __ ADC T0 + 0 
17aa : 85 6f __ STA T2 + 0 
17ac : a9 00 __ LDA #$00
17ae : 65 68 __ ADC T0 + 1 
17b0 : 4c 6b 17 JMP $176b ; (fpscanf.l703 + 0)
.s1060:
17b3 : 86 3c __ STX ACCU + 1 
.s1183:
17b5 : a5 7a __ LDA T7 + 0 
.s25:
17b7 : c9 6c __ CMP #$6c
17b9 : d0 03 __ BNE $17be ; (fpscanf.s34 + 0)
17bb : 4c 21 20 JMP $2021 ; (fpscanf.s31 + 0)
.s34:
17be : c9 4c __ CMP #$4c
17c0 : f0 f9 __ BEQ $17bb ; (fpscanf.s25 + 4)
.s33:
17c2 : a8 __ __ TAY
17c3 : c9 5b __ CMP #$5b
17c5 : d0 03 __ BNE $17ca ; (fpscanf.s179 + 0)
17c7 : 4c 95 1f JMP $1f95 ; (fpscanf.s153 + 0)
.s179:
17ca : c9 5b __ CMP #$5b
17cc : b0 03 __ BCS $17d1 ; (fpscanf.s180 + 0)
17ce : 4c 51 1f JMP $1f51 ; (fpscanf.s181 + 0)
.s180:
17d1 : c9 6e __ CMP #$6e
17d3 : d0 18 __ BNE $17ed ; (fpscanf.s196 + 0)
.s36:
17d5 : a0 00 __ LDY #$00
17d7 : b1 37 __ LDA (P10),y ; (params + 0)
17d9 : 85 6b __ STA T1 + 0 
17db : c8 __ __ INY
17dc : b1 37 __ LDA (P10),y ; (params + 0)
17de : 85 6c __ STA T1 + 1 
17e0 : a5 78 __ LDA T6 + 0 
17e2 : 88 __ __ DEY
17e3 : 91 6b __ STA (T1 + 0),y 
17e5 : a5 79 __ LDA T6 + 1 
17e7 : c8 __ __ INY
17e8 : 91 6b __ STA (T1 + 0),y 
17ea : 4c 71 18 JMP $1871 ; (fpscanf.s741 + 0)
.s196:
17ed : b0 03 __ BCS $17f2 ; (fpscanf.s197 + 0)
17ef : 4c 97 1a JMP $1a97 ; (fpscanf.s198 + 0)
.s197:
17f2 : c9 75 __ CMP #$75
17f4 : d0 03 __ BNE $17f9 ; (fpscanf.s205 + 0)
17f6 : 4c 8d 18 JMP $188d ; (fpscanf.s742 + 0)
.s205:
17f9 : 90 03 __ BCC $17fe ; (fpscanf.s207 + 0)
17fb : 4c 85 18 JMP $1885 ; (fpscanf.s206 + 0)
.s207:
17fe : c9 73 __ CMP #$73
1800 : f0 03 __ BEQ $1805 ; (fpscanf.s133 + 0)
1802 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s133:
1805 : a0 00 __ LDY #$00
1807 : b1 37 __ LDA (P10),y ; (params + 0)
1809 : 85 73 __ STA T3 + 0 
180b : c8 __ __ INY
180c : b1 37 __ LDA (P10),y ; (params + 0)
180e : 85 74 __ STA T3 + 1 
1810 : a5 70 __ LDA T2 + 1 
1812 : 30 56 __ BMI $186a ; (fpscanf.s136 + 0)
.s1002:
1814 : 05 6f __ ORA T2 + 0 
1816 : f0 52 __ BEQ $186a ; (fpscanf.s136 + 0)
.l138:
1818 : a5 77 __ LDA T5 + 0 
181a : f0 4e __ BEQ $186a ; (fpscanf.s136 + 0)
.s137:
181c : c9 20 __ CMP #$20
181e : f0 4a __ BEQ $186a ; (fpscanf.s136 + 0)
.s145:
1820 : c9 09 __ CMP #$09
1822 : f0 46 __ BEQ $186a ; (fpscanf.s136 + 0)
.s144:
1824 : c9 0a __ CMP #$0a
1826 : f0 42 __ BEQ $186a ; (fpscanf.s136 + 0)
.s143:
1828 : c9 0d __ CMP #$0d
182a : f0 3e __ BEQ $186a ; (fpscanf.s136 + 0)
.s141:
182c : a5 35 __ LDA P8 ; (fparam + 0)
182e : a0 02 __ LDY #$02
1830 : 91 43 __ STA (SP + 0),y 
1832 : a5 36 __ LDA P9 ; (fparam + 1)
1834 : c8 __ __ INY
1835 : 91 43 __ STA (SP + 0),y 
1837 : a5 7e __ LDA T10 + 0 
1839 : d0 0c __ BNE $1847 ; (fpscanf.s149 + 0)
.s147:
183b : a5 77 __ LDA T5 + 0 
183d : a0 00 __ LDY #$00
183f : 91 73 __ STA (T3 + 0),y 
1841 : e6 73 __ INC T3 + 0 
1843 : d0 02 __ BNE $1847 ; (fpscanf.s149 + 0)
.s1121:
1845 : e6 74 __ INC T3 + 1 
.s149:
1847 : a5 33 __ LDA P6 ; (ffunc + 0)
1849 : 85 3b __ STA ACCU + 0 
184b : a5 34 __ LDA P7 ; (ffunc + 1)
184d : 85 3c __ STA ACCU + 1 
184f : 20 78 26 JSR $2678 ; (bcexec + 0)
1852 : a5 3b __ LDA ACCU + 0 
1854 : 85 77 __ STA T5 + 0 
1856 : e6 78 __ INC T6 + 0 
1858 : d0 02 __ BNE $185c ; (fpscanf.s1120 + 0)
.s1119:
185a : e6 79 __ INC T6 + 1 
.s1120:
185c : a5 6f __ LDA T2 + 0 
185e : d0 02 __ BNE $1862 ; (fpscanf.s1031 + 0)
.s1030:
1860 : c6 70 __ DEC T2 + 1 
.s1031:
1862 : c6 6f __ DEC T2 + 0 
1864 : d0 b2 __ BNE $1818 ; (fpscanf.l138 + 0)
.s1032:
1866 : a5 70 __ LDA T2 + 1 
1868 : d0 ae __ BNE $1818 ; (fpscanf.l138 + 0)
.s136:
186a : a5 7e __ LDA T10 + 0 
186c : d0 94 __ BNE $1802 ; (fpscanf.s207 + 4)
.s150:
186e : a8 __ __ TAY
186f : 91 73 __ STA (T3 + 0),y 
.s741:
1871 : 18 __ __ CLC
1872 : a5 37 __ LDA P10 ; (params + 0)
1874 : 69 02 __ ADC #$02
1876 : 85 37 __ STA P10 ; (params + 0)
1878 : 90 02 __ BCC $187c ; (fpscanf.s1094 + 0)
.s1093:
187a : e6 38 __ INC P11 ; (params + 1)
.s1094:
187c : e6 75 __ INC T4 + 0 
187e : d0 82 __ BNE $1802 ; (fpscanf.s207 + 4)
.s1095:
1880 : e6 76 __ INC T4 + 1 
1882 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s206:
1885 : c9 78 __ CMP #$78
1887 : d0 f9 __ BNE $1882 ; (fpscanf.s1095 + 2)
.s37:
1889 : a9 10 __ LDA #$10
188b : 85 73 __ STA T3 + 0 
.s742:
188d : c6 7c __ DEC T8 + 0 
.s39:
188f : a5 77 __ LDA T5 + 0 
1891 : c9 2d __ CMP #$2d
1893 : d0 1c __ BNE $18b1 ; (fpscanf.s41 + 0)
.s40:
1895 : a5 35 __ LDA P8 ; (fparam + 0)
1897 : a0 02 __ LDY #$02
1899 : 91 43 __ STA (SP + 0),y 
189b : a5 36 __ LDA P9 ; (fparam + 1)
189d : c8 __ __ INY
189e : 91 43 __ STA (SP + 0),y 
18a0 : a5 33 __ LDA P6 ; (ffunc + 0)
18a2 : 85 3b __ STA ACCU + 0 
18a4 : a5 34 __ LDA P7 ; (ffunc + 1)
18a6 : 85 3c __ STA ACCU + 1 
18a8 : 20 78 26 JSR $2678 ; (bcexec + 0)
18ab : a9 ff __ LDA #$ff
18ad : 85 7a __ STA T7 + 0 
18af : d0 1e __ BNE $18cf ; (fpscanf.s1022 + 0)
.s41:
18b1 : a2 00 __ LDX #$00
18b3 : 86 7a __ STX T7 + 0 
18b5 : c9 2b __ CMP #$2b
18b7 : d0 1e __ BNE $18d7 ; (fpscanf.s42 + 0)
.s43:
18b9 : a5 35 __ LDA P8 ; (fparam + 0)
18bb : a0 02 __ LDY #$02
18bd : 91 43 __ STA (SP + 0),y 
18bf : a5 36 __ LDA P9 ; (fparam + 1)
18c1 : c8 __ __ INY
18c2 : 91 43 __ STA (SP + 0),y 
18c4 : a5 33 __ LDA P6 ; (ffunc + 0)
18c6 : 85 3b __ STA ACCU + 0 
18c8 : a5 34 __ LDA P7 ; (ffunc + 1)
18ca : 85 3c __ STA ACCU + 1 
18cc : 20 78 26 JSR $2678 ; (bcexec + 0)
.s1022:
18cf : e6 78 __ INC T6 + 0 
18d1 : d0 02 __ BNE $18d5 ; (fpscanf.s1104 + 0)
.s1103:
18d3 : e6 79 __ INC T6 + 1 
.s1104:
18d5 : a5 3b __ LDA ACCU + 0 
.s42:
18d7 : 85 2d __ STA P0 
18d9 : 20 95 20 JSR $2095 ; (hexch.s0 + 0)
18dc : a5 3c __ LDA ACCU + 1 
18de : 10 03 __ BPL $18e3 ; (fpscanf.s46 + 0)
18e0 : 4c 02 17 JMP $1702 ; (fpscanf.s3 + 0)
.s46:
18e3 : 85 6c __ STA T1 + 1 
18e5 : a5 3b __ LDA ACCU + 0 
18e7 : 85 6b __ STA T1 + 0 
18e9 : a5 35 __ LDA P8 ; (fparam + 0)
18eb : a0 02 __ LDY #$02
18ed : 91 43 __ STA (SP + 0),y 
18ef : a5 36 __ LDA P9 ; (fparam + 1)
18f1 : c8 __ __ INY
18f2 : 91 43 __ STA (SP + 0),y 
18f4 : a5 33 __ LDA P6 ; (ffunc + 0)
18f6 : 85 3b __ STA ACCU + 0 
18f8 : a5 34 __ LDA P7 ; (ffunc + 1)
18fa : 85 3c __ STA ACCU + 1 
18fc : 20 78 26 JSR $2678 ; (bcexec + 0)
18ff : a5 78 __ LDA T6 + 0 
1901 : 85 6f __ STA T2 + 0 
1903 : 18 __ __ CLC
1904 : 69 01 __ ADC #$01
1906 : 85 78 __ STA T6 + 0 
1908 : a5 79 __ LDA T6 + 1 
190a : 85 70 __ STA T2 + 1 
190c : 69 00 __ ADC #$00
190e : 85 79 __ STA T6 + 1 
1910 : a5 6b __ LDA T1 + 0 
1912 : a6 3b __ LDX ACCU + 0 
1914 : 86 77 __ STX T5 + 0 
1916 : 05 6c __ ORA T1 + 1 
1918 : d0 0b __ BNE $1925 ; (fpscanf.s51 + 0)
.s52:
191a : 85 6b __ STA T1 + 0 
191c : 85 6c __ STA T1 + 1 
191e : e0 78 __ CPX #$78
1920 : d0 03 __ BNE $1925 ; (fpscanf.s51 + 0)
1922 : 4c 62 1a JMP $1a62 ; (fpscanf.s49 + 0)
.s51:
1925 : a5 7d __ LDA T9 + 0 
1927 : f0 09 __ BEQ $1932 ; (fpscanf.l66 + 0)
.s53:
1929 : a9 00 __ LDA #$00
192b : 85 6d __ STA T1 + 2 
192d : 85 6e __ STA T1 + 3 
192f : 4c b4 19 JMP $19b4 ; (fpscanf.l56 + 0)
.l66:
1932 : a5 77 __ LDA T5 + 0 
1934 : 85 2d __ STA P0 
1936 : 20 95 20 JSR $2095 ; (hexch.s0 + 0)
1939 : a5 3c __ LDA ACCU + 1 
193b : 10 34 __ BPL $1971 ; (fpscanf.s67 + 0)
.s68:
193d : a5 7e __ LDA T10 + 0 
193f : f0 03 __ BEQ $1944 ; (fpscanf.s69 + 0)
1941 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s69:
1944 : 24 7a __ BIT T7 + 0 
1946 : 10 11 __ BPL $1959 ; (fpscanf.s807 + 0)
.s75:
1948 : a5 7c __ LDA T8 + 0 
194a : f0 0d __ BEQ $1959 ; (fpscanf.s807 + 0)
.s72:
194c : 38 __ __ SEC
194d : a9 00 __ LDA #$00
194f : e5 6b __ SBC T1 + 0 
1951 : 85 6b __ STA T1 + 0 
1953 : a9 00 __ LDA #$00
1955 : e5 6c __ SBC T1 + 1 
1957 : 85 6c __ STA T1 + 1 
.s807:
1959 : a0 00 __ LDY #$00
195b : b1 37 __ LDA (P10),y ; (params + 0)
195d : 85 67 __ STA T0 + 0 
195f : c8 __ __ INY
1960 : b1 37 __ LDA (P10),y ; (params + 0)
1962 : 85 68 __ STA T0 + 1 
1964 : a5 6b __ LDA T1 + 0 
1966 : 88 __ __ DEY
1967 : 91 67 __ STA (T0 + 0),y 
1969 : a5 6c __ LDA T1 + 1 
196b : c8 __ __ INY
.s1019:
196c : 91 67 __ STA (T0 + 0),y 
196e : 4c 71 18 JMP $1871 ; (fpscanf.s741 + 0)
.s67:
1971 : 85 70 __ STA T2 + 1 
1973 : a5 3b __ LDA ACCU + 0 
1975 : 85 6f __ STA T2 + 0 
1977 : a5 35 __ LDA P8 ; (fparam + 0)
1979 : a0 02 __ LDY #$02
197b : 91 43 __ STA (SP + 0),y 
197d : a5 36 __ LDA P9 ; (fparam + 1)
197f : c8 __ __ INY
1980 : 91 43 __ STA (SP + 0),y 
1982 : a5 33 __ LDA P6 ; (ffunc + 0)
1984 : 85 3b __ STA ACCU + 0 
1986 : a5 34 __ LDA P7 ; (ffunc + 1)
1988 : 85 3c __ STA ACCU + 1 
198a : 20 78 26 JSR $2678 ; (bcexec + 0)
198d : a5 3b __ LDA ACCU + 0 
198f : 85 77 __ STA T5 + 0 
1991 : a5 6b __ LDA T1 + 0 
1993 : 85 3b __ STA ACCU + 0 
1995 : a5 6c __ LDA T1 + 1 
1997 : 85 3c __ STA ACCU + 1 
1999 : a5 73 __ LDA T3 + 0 
199b : 20 dd 21 JSR $21dd ; (mul16by8 + 0)
199e : 18 __ __ CLC
199f : a5 3b __ LDA ACCU + 0 
19a1 : 65 6f __ ADC T2 + 0 
19a3 : 85 6b __ STA T1 + 0 
19a5 : a5 3c __ LDA ACCU + 1 
19a7 : 65 70 __ ADC T2 + 1 
19a9 : 85 6c __ STA T1 + 1 
19ab : e6 78 __ INC T6 + 0 
19ad : d0 83 __ BNE $1932 ; (fpscanf.l66 + 0)
.s1107:
19af : e6 79 __ INC T6 + 1 
19b1 : 4c 32 19 JMP $1932 ; (fpscanf.l66 + 0)
.l56:
19b4 : a5 77 __ LDA T5 + 0 
19b6 : 85 2d __ STA P0 
19b8 : 20 95 20 JSR $2095 ; (hexch.s0 + 0)
19bb : a5 3c __ LDA ACCU + 1 
19bd : 10 49 __ BPL $1a08 ; (fpscanf.s57 + 0)
.s58:
19bf : a5 7e __ LDA T10 + 0 
19c1 : f0 03 __ BEQ $19c6 ; (fpscanf.s59 + 0)
19c3 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s59:
19c6 : 24 7a __ BIT T7 + 0 
19c8 : 10 1d __ BPL $19e7 ; (fpscanf.s806 + 0)
.s65:
19ca : a5 7c __ LDA T8 + 0 
19cc : f0 19 __ BEQ $19e7 ; (fpscanf.s806 + 0)
.s62:
19ce : 38 __ __ SEC
19cf : a9 00 __ LDA #$00
19d1 : e5 6b __ SBC T1 + 0 
19d3 : 85 6b __ STA T1 + 0 
19d5 : a9 00 __ LDA #$00
19d7 : e5 6c __ SBC T1 + 1 
19d9 : 85 6c __ STA T1 + 1 
19db : a9 00 __ LDA #$00
19dd : e5 6d __ SBC T1 + 2 
19df : 85 6d __ STA T1 + 2 
19e1 : a9 00 __ LDA #$00
19e3 : e5 6e __ SBC T1 + 3 
19e5 : 85 6e __ STA T1 + 3 
.s806:
19e7 : a0 00 __ LDY #$00
19e9 : b1 37 __ LDA (P10),y ; (params + 0)
19eb : 85 67 __ STA T0 + 0 
19ed : c8 __ __ INY
19ee : b1 37 __ LDA (P10),y ; (params + 0)
19f0 : 85 68 __ STA T0 + 1 
.s1020:
19f2 : a5 6b __ LDA T1 + 0 
19f4 : a0 00 __ LDY #$00
19f6 : 91 67 __ STA (T0 + 0),y 
19f8 : a5 6c __ LDA T1 + 1 
19fa : c8 __ __ INY
19fb : 91 67 __ STA (T0 + 0),y 
19fd : a5 6d __ LDA T1 + 2 
19ff : c8 __ __ INY
1a00 : 91 67 __ STA (T0 + 0),y 
1a02 : a5 6e __ LDA T1 + 3 
1a04 : c8 __ __ INY
1a05 : 4c 6c 19 JMP $196c ; (fpscanf.s1019 + 0)
.s57:
1a08 : 85 70 __ STA T2 + 1 
1a0a : a5 3b __ LDA ACCU + 0 
1a0c : 85 6f __ STA T2 + 0 
1a0e : a5 35 __ LDA P8 ; (fparam + 0)
1a10 : a0 02 __ LDY #$02
1a12 : 91 43 __ STA (SP + 0),y 
1a14 : a5 36 __ LDA P9 ; (fparam + 1)
1a16 : c8 __ __ INY
1a17 : 91 43 __ STA (SP + 0),y 
1a19 : a5 33 __ LDA P6 ; (ffunc + 0)
1a1b : 85 3b __ STA ACCU + 0 
1a1d : a5 34 __ LDA P7 ; (ffunc + 1)
1a1f : 85 3c __ STA ACCU + 1 
1a21 : 20 78 26 JSR $2678 ; (bcexec + 0)
1a24 : a5 3b __ LDA ACCU + 0 
1a26 : 85 77 __ STA T5 + 0 
1a28 : a5 6b __ LDA T1 + 0 
1a2a : 85 3b __ STA ACCU + 0 
1a2c : a5 6c __ LDA T1 + 1 
1a2e : 85 3c __ STA ACCU + 1 
1a30 : a5 6d __ LDA T1 + 2 
1a32 : 85 3d __ STA ACCU + 2 
1a34 : a5 6e __ LDA T1 + 3 
1a36 : 85 3e __ STA ACCU + 3 
1a38 : a5 73 __ LDA T3 + 0 
1a3a : 20 15 22 JSR $2215 ; (mul32by8 + 0)
1a3d : 18 __ __ CLC
1a3e : a5 6f __ LDA T2 + 0 
1a40 : 65 27 __ ADC WORK + 4 
1a42 : 85 6b __ STA T1 + 0 
1a44 : a5 70 __ LDA T2 + 1 
1a46 : 65 28 __ ADC WORK + 5 
1a48 : 85 6c __ STA T1 + 1 
1a4a : a9 00 __ LDA #$00
1a4c : 65 29 __ ADC WORK + 6 
1a4e : 85 6d __ STA T1 + 2 
1a50 : a9 00 __ LDA #$00
1a52 : 65 2a __ ADC WORK + 7 
1a54 : 85 6e __ STA T1 + 3 
1a56 : e6 78 __ INC T6 + 0 
1a58 : f0 03 __ BEQ $1a5d ; (fpscanf.s1105 + 0)
1a5a : 4c b4 19 JMP $19b4 ; (fpscanf.l56 + 0)
.s1105:
1a5d : e6 79 __ INC T6 + 1 
1a5f : 4c b4 19 JMP $19b4 ; (fpscanf.l56 + 0)
.s49:
1a62 : a5 35 __ LDA P8 ; (fparam + 0)
1a64 : a0 02 __ LDY #$02
1a66 : 91 43 __ STA (SP + 0),y 
1a68 : a5 36 __ LDA P9 ; (fparam + 1)
1a6a : c8 __ __ INY
1a6b : 91 43 __ STA (SP + 0),y 
1a6d : a5 33 __ LDA P6 ; (ffunc + 0)
1a6f : 85 3b __ STA ACCU + 0 
1a71 : a5 34 __ LDA P7 ; (ffunc + 1)
1a73 : 85 3c __ STA ACCU + 1 
1a75 : 20 78 26 JSR $2678 ; (bcexec + 0)
1a78 : a5 3b __ LDA ACCU + 0 
1a7a : 85 77 __ STA T5 + 0 
1a7c : 18 __ __ CLC
1a7d : a5 6f __ LDA T2 + 0 
1a7f : 69 02 __ ADC #$02
1a81 : 85 78 __ STA T6 + 0 
1a83 : a5 70 __ LDA T2 + 1 
1a85 : 69 00 __ ADC #$00
1a87 : 85 79 __ STA T6 + 1 
1a89 : a9 10 __ LDA #$10
1a8b : 85 73 __ STA T3 + 0 
1a8d : a5 7d __ LDA T9 + 0 
1a8f : d0 03 __ BNE $1a94 ; (fpscanf.s49 + 50)
1a91 : 4c 32 19 JMP $1932 ; (fpscanf.l66 + 0)
1a94 : 4c 29 19 JMP $1929 ; (fpscanf.s53 + 0)
.s198:
1a97 : c9 65 __ CMP #$65
1a99 : b0 03 __ BCS $1a9e ; (fpscanf.s199 + 0)
1a9b : 4c c3 1e JMP $1ec3 ; (fpscanf.s201 + 0)
.s199:
1a9e : 98 __ __ TYA
1a9f : c0 68 __ CPY #$68
1aa1 : 90 0a __ BCC $1aad ; (fpscanf.s77 + 0)
.s200:
1aa3 : c9 69 __ CMP #$69
1aa5 : d0 03 __ BNE $1aaa ; (fpscanf.s200 + 7)
1aa7 : 4c 8f 18 JMP $188f ; (fpscanf.s39 + 0)
1aaa : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s77:
1aad : a5 77 __ LDA T5 + 0 
1aaf : c9 2d __ CMP #$2d
1ab1 : d0 11 __ BNE $1ac4 ; (fpscanf.s79 + 0)
.s78:
1ab3 : a5 35 __ LDA P8 ; (fparam + 0)
1ab5 : a0 02 __ LDY #$02
1ab7 : 91 43 __ STA (SP + 0),y 
1ab9 : a5 36 __ LDA P9 ; (fparam + 1)
1abb : c8 __ __ INY
1abc : 91 43 __ STA (SP + 0),y 
1abe : a9 ff __ LDA #$ff
1ac0 : 85 7d __ STA T9 + 0 
1ac2 : d0 13 __ BNE $1ad7 ; (fpscanf.s743 + 0)
.s79:
1ac4 : a2 00 __ LDX #$00
1ac6 : 86 7d __ STX T9 + 0 
1ac8 : c9 2b __ CMP #$2b
1aca : d0 20 __ BNE $1aec ; (fpscanf.s80 + 0)
.s81:
1acc : a5 35 __ LDA P8 ; (fparam + 0)
1ace : a0 02 __ LDY #$02
1ad0 : 91 43 __ STA (SP + 0),y 
1ad2 : a5 36 __ LDA P9 ; (fparam + 1)
1ad4 : c8 __ __ INY
1ad5 : 91 43 __ STA (SP + 0),y 
.s743:
1ad7 : a5 33 __ LDA P6 ; (ffunc + 0)
1ad9 : 85 3b __ STA ACCU + 0 
1adb : a5 34 __ LDA P7 ; (ffunc + 1)
1add : 85 3c __ STA ACCU + 1 
1adf : 20 78 26 JSR $2678 ; (bcexec + 0)
1ae2 : e6 78 __ INC T6 + 0 
1ae4 : d0 02 __ BNE $1ae8 ; (fpscanf.s1110 + 0)
.s1109:
1ae6 : e6 79 __ INC T6 + 1 
.s1110:
1ae8 : a5 3b __ LDA ACCU + 0 
1aea : 85 77 __ STA T5 + 0 
.s80:
1aec : c9 30 __ CMP #$30
1aee : a9 00 __ LDA #$00
1af0 : 2a __ __ ROL
1af1 : 85 67 __ STA T0 + 0 
1af3 : d0 04 __ BNE $1af9 ; (fpscanf.s88 + 0)
.s1182:
1af5 : a5 77 __ LDA T5 + 0 
1af7 : 90 06 __ BCC $1aff ; (fpscanf.s87 + 0)
.s88:
1af9 : a5 77 __ LDA T5 + 0 
1afb : c9 3a __ CMP #$3a
1afd : 90 07 __ BCC $1b06 ; (fpscanf.s84 + 0)
.s87:
1aff : c9 2e __ CMP #$2e
1b01 : f0 03 __ BEQ $1b06 ; (fpscanf.s84 + 0)
1b03 : 4c 02 17 JMP $1702 ; (fpscanf.s3 + 0)
.s84:
1b06 : a9 00 __ LDA #$00
1b08 : 85 6b __ STA T1 + 0 
1b0a : 85 6c __ STA T1 + 1 
1b0c : 85 6d __ STA T1 + 2 
1b0e : 85 6e __ STA T1 + 3 
1b10 : a5 67 __ LDA T0 + 0 
1b12 : f0 17 __ BEQ $1b2b ; (fpscanf.s91 + 0)
.s290:
1b14 : a5 77 __ LDA T5 + 0 
1b16 : 85 6f __ STA T2 + 0 
1b18 : a5 35 __ LDA P8 ; (fparam + 0)
1b1a : 85 73 __ STA T3 + 0 
1b1c : a5 36 __ LDA P9 ; (fparam + 1)
1b1e : 85 74 __ STA T3 + 1 
1b20 : a5 33 __ LDA P6 ; (ffunc + 0)
1b22 : 85 7a __ STA T7 + 0 
1b24 : a5 34 __ LDA P7 ; (ffunc + 1)
1b26 : 85 7b __ STA T7 + 1 
1b28 : 4c 45 1e JMP $1e45 ; (fpscanf.l90 + 0)
.s91:
1b2b : a5 77 __ LDA T5 + 0 
1b2d : c9 2e __ CMP #$2e
1b2f : f0 03 __ BEQ $1b34 ; (fpscanf.s93 + 0)
1b31 : 4c 3e 1c JMP $1c3e ; (fpscanf.s95 + 0)
.s93:
1b34 : a5 35 __ LDA P8 ; (fparam + 0)
1b36 : a0 02 __ LDY #$02
1b38 : 91 43 __ STA (SP + 0),y 
1b3a : a5 36 __ LDA P9 ; (fparam + 1)
1b3c : c8 __ __ INY
1b3d : 91 43 __ STA (SP + 0),y 
1b3f : a9 00 __ LDA #$00
1b41 : 85 6f __ STA T2 + 0 
1b43 : 85 70 __ STA T2 + 1 
1b45 : a5 33 __ LDA P6 ; (ffunc + 0)
1b47 : 85 3b __ STA ACCU + 0 
1b49 : a9 80 __ LDA #$80
1b4b : 85 71 __ STA T2 + 2 
1b4d : a9 3f __ LDA #$3f
1b4f : 85 72 __ STA T2 + 3 
1b51 : a5 34 __ LDA P7 ; (ffunc + 1)
1b53 : 85 3c __ STA ACCU + 1 
1b55 : 20 78 26 JSR $2678 ; (bcexec + 0)
1b58 : a5 3b __ LDA ACCU + 0 
1b5a : 85 77 __ STA T5 + 0 
1b5c : c9 30 __ CMP #$30
1b5e : b0 03 __ BCS $1b63 ; (fpscanf.s289 + 0)
1b60 : 4c 16 1c JMP $1c16 ; (fpscanf.s98 + 0)
.s289:
1b63 : c9 3a __ CMP #$3a
1b65 : b0 f9 __ BCS $1b60 ; (fpscanf.s93 + 44)
.s403:
1b67 : 85 73 __ STA T3 + 0 
1b69 : a5 35 __ LDA P8 ; (fparam + 0)
1b6b : 85 7a __ STA T7 + 0 
1b6d : a5 36 __ LDA P9 ; (fparam + 1)
1b6f : 85 7b __ STA T7 + 1 
1b71 : a5 33 __ LDA P6 ; (ffunc + 0)
1b73 : 85 7c __ STA T8 + 0 
.l97:
1b75 : a5 7a __ LDA T7 + 0 
1b77 : a0 02 __ LDY #$02
1b79 : 91 43 __ STA (SP + 0),y 
1b7b : a5 7b __ LDA T7 + 1 
1b7d : c8 __ __ INY
1b7e : 91 43 __ STA (SP + 0),y 
1b80 : a9 00 __ LDA #$00
1b82 : 85 3b __ STA ACCU + 0 
1b84 : 85 3c __ STA ACCU + 1 
1b86 : a9 20 __ LDA #$20
1b88 : 85 3d __ STA ACCU + 2 
1b8a : a9 41 __ LDA #$41
1b8c : 85 3e __ STA ACCU + 3 
1b8e : a2 6b __ LDX #$6b
1b90 : 20 4f 22 JSR $224f ; (freg + 4)
1b93 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1b96 : a5 3b __ LDA ACCU + 0 
1b98 : 85 67 __ STA T0 + 0 
1b9a : a5 3c __ LDA ACCU + 1 
1b9c : 85 68 __ STA T0 + 1 
1b9e : a5 3d __ LDA ACCU + 2 
1ba0 : 85 69 __ STA T0 + 2 
1ba2 : a5 3e __ LDA ACCU + 3 
1ba4 : 85 6a __ STA T0 + 3 
1ba6 : 38 __ __ SEC
1ba7 : a5 73 __ LDA T3 + 0 
1ba9 : e9 30 __ SBC #$30
1bab : 85 3b __ STA ACCU + 0 
1bad : a9 00 __ LDA #$00
1baf : 85 3c __ STA ACCU + 1 
1bb1 : 20 2d 26 JSR $262d ; (sint16_to_float + 0)
1bb4 : a2 67 __ LDX #$67
1bb6 : 20 4f 22 JSR $224f ; (freg + 4)
1bb9 : 20 96 22 JSR $2296 ; (faddsub + 6)
1bbc : a5 3b __ LDA ACCU + 0 
1bbe : 85 6b __ STA T1 + 0 
1bc0 : a5 3c __ LDA ACCU + 1 
1bc2 : 85 6c __ STA T1 + 1 
1bc4 : a5 3d __ LDA ACCU + 2 
1bc6 : 85 6d __ STA T1 + 2 
1bc8 : a5 3e __ LDA ACCU + 3 
1bca : 85 6e __ STA T1 + 3 
1bcc : a9 00 __ LDA #$00
1bce : 85 3b __ STA ACCU + 0 
1bd0 : 85 3c __ STA ACCU + 1 
1bd2 : a9 20 __ LDA #$20
1bd4 : 85 3d __ STA ACCU + 2 
1bd6 : a9 41 __ LDA #$41
1bd8 : 85 3e __ STA ACCU + 3 
1bda : a2 6f __ LDX #$6f
1bdc : 20 4f 22 JSR $224f ; (freg + 4)
1bdf : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1be2 : a5 3b __ LDA ACCU + 0 
1be4 : 85 6f __ STA T2 + 0 
1be6 : a5 3c __ LDA ACCU + 1 
1be8 : 85 70 __ STA T2 + 1 
1bea : a5 3d __ LDA ACCU + 2 
1bec : 85 71 __ STA T2 + 2 
1bee : a5 3e __ LDA ACCU + 3 
1bf0 : 85 72 __ STA T2 + 3 
1bf2 : e6 78 __ INC T6 + 0 
1bf4 : d0 02 __ BNE $1bf8 ; (fpscanf.s1118 + 0)
.s1117:
1bf6 : e6 79 __ INC T6 + 1 
.s1118:
1bf8 : a5 7c __ LDA T8 + 0 
1bfa : 85 3b __ STA ACCU + 0 
1bfc : a5 34 __ LDA P7 ; (ffunc + 1)
1bfe : 85 3c __ STA ACCU + 1 
1c00 : 20 78 26 JSR $2678 ; (bcexec + 0)
1c03 : a5 3b __ LDA ACCU + 0 
1c05 : 85 77 __ STA T5 + 0 
1c07 : c9 30 __ CMP #$30
1c09 : 90 0b __ BCC $1c16 ; (fpscanf.s98 + 0)
.s99:
1c0b : 85 73 __ STA T3 + 0 
1c0d : a9 39 __ LDA #$39
1c0f : c5 3b __ CMP ACCU + 0 
1c11 : 90 03 __ BCC $1c16 ; (fpscanf.s98 + 0)
1c13 : 4c 75 1b JMP $1b75 ; (fpscanf.l97 + 0)
.s98:
1c16 : a5 6b __ LDA T1 + 0 
1c18 : 85 3b __ STA ACCU + 0 
1c1a : a5 6c __ LDA T1 + 1 
1c1c : 85 3c __ STA ACCU + 1 
1c1e : a5 6d __ LDA T1 + 2 
1c20 : 85 3d __ STA ACCU + 2 
1c22 : a5 6e __ LDA T1 + 3 
1c24 : 85 3e __ STA ACCU + 3 
1c26 : a2 6f __ LDX #$6f
1c28 : 20 4f 22 JSR $224f ; (freg + 4)
1c2b : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
1c2e : a5 3b __ LDA ACCU + 0 
1c30 : 85 6b __ STA T1 + 0 
1c32 : a5 3c __ LDA ACCU + 1 
1c34 : 85 6c __ STA T1 + 1 
1c36 : a5 3d __ LDA ACCU + 2 
1c38 : 85 6d __ STA T1 + 2 
1c3a : a5 3e __ LDA ACCU + 3 
1c3c : 85 6e __ STA T1 + 3 
.s95:
1c3e : a9 00 __ LDA #$00
1c40 : 85 6f __ STA T2 + 0 
1c42 : 85 7f __ STA T11 + 0 
1c44 : a5 77 __ LDA T5 + 0 
1c46 : c9 65 __ CMP #$65
1c48 : f0 07 __ BEQ $1c51 ; (fpscanf.s100 + 0)
.s103:
1c4a : c9 45 __ CMP #$45
1c4c : f0 03 __ BEQ $1c51 ; (fpscanf.s100 + 0)
1c4e : 4c 00 1d JMP $1d00 ; (fpscanf.s102 + 0)
.s100:
1c51 : a5 35 __ LDA P8 ; (fparam + 0)
1c53 : a0 02 __ LDY #$02
1c55 : 91 43 __ STA (SP + 0),y 
1c57 : a5 36 __ LDA P9 ; (fparam + 1)
1c59 : c8 __ __ INY
1c5a : 91 43 __ STA (SP + 0),y 
1c5c : a5 33 __ LDA P6 ; (ffunc + 0)
1c5e : 85 3b __ STA ACCU + 0 
1c60 : a5 34 __ LDA P7 ; (ffunc + 1)
1c62 : 85 3c __ STA ACCU + 1 
1c64 : 20 78 26 JSR $2678 ; (bcexec + 0)
1c67 : a5 3b __ LDA ACCU + 0 
1c69 : c9 2d __ CMP #$2d
1c6b : d0 03 __ BNE $1c70 ; (fpscanf.s105 + 0)
1c6d : 4c 1f 1e JMP $1e1f ; (fpscanf.s104 + 0)
.s105:
1c70 : 85 77 __ STA T5 + 0 
1c72 : a5 78 __ LDA T6 + 0 
1c74 : 85 73 __ STA T3 + 0 
1c76 : 18 __ __ CLC
1c77 : 69 01 __ ADC #$01
1c79 : 85 78 __ STA T6 + 0 
1c7b : a5 79 __ LDA T6 + 1 
1c7d : 85 74 __ STA T3 + 1 
1c7f : 69 00 __ ADC #$00
1c81 : 85 79 __ STA T6 + 1 
1c83 : a5 3b __ LDA ACCU + 0 
1c85 : c9 2b __ CMP #$2b
1c87 : d0 27 __ BNE $1cb0 ; (fpscanf.s227 + 0)
.s107:
1c89 : a5 35 __ LDA P8 ; (fparam + 0)
1c8b : a0 02 __ LDY #$02
1c8d : 91 43 __ STA (SP + 0),y 
1c8f : a5 36 __ LDA P9 ; (fparam + 1)
1c91 : c8 __ __ INY
1c92 : 91 43 __ STA (SP + 0),y 
1c94 : a5 33 __ LDA P6 ; (ffunc + 0)
1c96 : 85 3b __ STA ACCU + 0 
1c98 : a5 34 __ LDA P7 ; (ffunc + 1)
1c9a : 85 3c __ STA ACCU + 1 
1c9c : 20 78 26 JSR $2678 ; (bcexec + 0)
1c9f : 18 __ __ CLC
1ca0 : a5 73 __ LDA T3 + 0 
1ca2 : 69 02 __ ADC #$02
1ca4 : 85 78 __ STA T6 + 0 
1ca6 : a5 74 __ LDA T3 + 1 
1ca8 : 69 00 __ ADC #$00
1caa : 85 79 __ STA T6 + 1 
.s1023:
1cac : a5 3b __ LDA ACCU + 0 
1cae : 85 77 __ STA T5 + 0 
.s227:
1cb0 : c9 30 __ CMP #$30
1cb2 : 90 4c __ BCC $1d00 ; (fpscanf.s102 + 0)
.s288:
1cb4 : c9 3a __ CMP #$3a
1cb6 : b0 48 __ BCS $1d00 ; (fpscanf.s102 + 0)
.s402:
1cb8 : a5 35 __ LDA P8 ; (fparam + 0)
1cba : 85 73 __ STA T3 + 0 
1cbc : a5 36 __ LDA P9 ; (fparam + 1)
1cbe : 85 74 __ STA T3 + 1 
1cc0 : a5 33 __ LDA P6 ; (ffunc + 0)
1cc2 : 85 7a __ STA T7 + 0 
1cc4 : a5 34 __ LDA P7 ; (ffunc + 1)
1cc6 : 85 7b __ STA T7 + 1 
.l111:
1cc8 : a5 73 __ LDA T3 + 0 
1cca : a0 02 __ LDY #$02
1ccc : 91 43 __ STA (SP + 0),y 
1cce : a5 74 __ LDA T3 + 1 
1cd0 : c8 __ __ INY
1cd1 : 91 43 __ STA (SP + 0),y 
1cd3 : a5 6f __ LDA T2 + 0 
1cd5 : 0a __ __ ASL
1cd6 : 0a __ __ ASL
1cd7 : 18 __ __ CLC
1cd8 : 65 6f __ ADC T2 + 0 
1cda : 0a __ __ ASL
1cdb : 18 __ __ CLC
1cdc : 65 3b __ ADC ACCU + 0 
1cde : 38 __ __ SEC
1cdf : e9 30 __ SBC #$30
1ce1 : 85 6f __ STA T2 + 0 
1ce3 : e6 78 __ INC T6 + 0 
1ce5 : d0 02 __ BNE $1ce9 ; (fpscanf.s1116 + 0)
.s1115:
1ce7 : e6 79 __ INC T6 + 1 
.s1116:
1ce9 : a5 7a __ LDA T7 + 0 
1ceb : 85 3b __ STA ACCU + 0 
1ced : a5 7b __ LDA T7 + 1 
1cef : 85 3c __ STA ACCU + 1 
1cf1 : 20 78 26 JSR $2678 ; (bcexec + 0)
1cf4 : a5 3b __ LDA ACCU + 0 
1cf6 : 85 77 __ STA T5 + 0 
1cf8 : c9 30 __ CMP #$30
1cfa : 90 04 __ BCC $1d00 ; (fpscanf.s102 + 0)
.s113:
1cfc : c9 3a __ CMP #$3a
1cfe : 90 c8 __ BCC $1cc8 ; (fpscanf.l111 + 0)
.s102:
1d00 : a5 7e __ LDA T10 + 0 
1d02 : f0 03 __ BEQ $1d07 ; (fpscanf.s114 + 0)
1d04 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s114:
1d07 : a5 6f __ LDA T2 + 0 
1d09 : d0 03 __ BNE $1d0e ; (fpscanf.s117 + 0)
1d0b : 4c 8c 1d JMP $1d8c ; (fpscanf.s119 + 0)
.s117:
1d0e : a5 7f __ LDA T11 + 0 
1d10 : f0 03 __ BEQ $1d15 ; (fpscanf.s226 + 0)
1d12 : 4c a7 1d JMP $1da7 ; (fpscanf.s225 + 0)
.s226:
1d15 : a5 6f __ LDA T2 + 0 
1d17 : c9 07 __ CMP #$07
1d19 : 90 33 __ BCC $1d4e ; (fpscanf.s128 + 0)
.l127:
1d1b : a9 00 __ LDA #$00
1d1d : 85 3b __ STA ACCU + 0 
1d1f : a9 49 __ LDA #$49
1d21 : 85 3e __ STA ACCU + 3 
1d23 : a9 24 __ LDA #$24
1d25 : 85 3c __ STA ACCU + 1 
1d27 : a9 74 __ LDA #$74
1d29 : 85 3d __ STA ACCU + 2 
1d2b : a2 6b __ LDX #$6b
1d2d : 20 4f 22 JSR $224f ; (freg + 4)
1d30 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1d33 : a5 3b __ LDA ACCU + 0 
1d35 : 85 6b __ STA T1 + 0 
1d37 : a5 3c __ LDA ACCU + 1 
1d39 : 85 6c __ STA T1 + 1 
1d3b : a5 3d __ LDA ACCU + 2 
1d3d : 85 6d __ STA T1 + 2 
1d3f : a5 3e __ LDA ACCU + 3 
1d41 : 85 6e __ STA T1 + 3 
1d43 : 38 __ __ SEC
1d44 : a5 6f __ LDA T2 + 0 
1d46 : e9 06 __ SBC #$06
1d48 : 85 6f __ STA T2 + 0 
1d4a : c9 07 __ CMP #$07
1d4c : b0 cd __ BCS $1d1b ; (fpscanf.l127 + 0)
.s128:
1d4e : 0a __ __ ASL
1d4f : 0a __ __ ASL
1d50 : aa __ __ TAX
1d51 : bd 71 27 LDA $2771,x ; (tpow10 + 1)
1d54 : 85 68 __ STA T0 + 1 
1d56 : a9 00 __ LDA #$00
1d58 : 85 67 __ STA T0 + 0 
1d5a : bd 72 27 LDA $2772,x ; (tpow10 + 2)
1d5d : 85 69 __ STA T0 + 2 
1d5f : bd 73 27 LDA $2773,x ; (tpow10 + 3)
1d62 : 85 6a __ STA T0 + 3 
1d64 : a5 6b __ LDA T1 + 0 
1d66 : 85 3b __ STA ACCU + 0 
1d68 : a5 6c __ LDA T1 + 1 
1d6a : 85 3c __ STA ACCU + 1 
1d6c : a5 6d __ LDA T1 + 2 
1d6e : 85 3d __ STA ACCU + 2 
1d70 : a5 6e __ LDA T1 + 3 
1d72 : 85 3e __ STA ACCU + 3 
1d74 : a2 67 __ LDX #$67
1d76 : 20 4f 22 JSR $224f ; (freg + 4)
1d79 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
.s1021:
1d7c : a5 3b __ LDA ACCU + 0 
1d7e : 85 6b __ STA T1 + 0 
1d80 : a5 3c __ LDA ACCU + 1 
1d82 : 85 6c __ STA T1 + 1 
1d84 : a5 3d __ LDA ACCU + 2 
1d86 : 85 6d __ STA T1 + 2 
1d88 : a5 3e __ LDA ACCU + 3 
1d8a : 85 6e __ STA T1 + 3 
.s119:
1d8c : a0 00 __ LDY #$00
1d8e : b1 37 __ LDA (P10),y ; (params + 0)
1d90 : 85 67 __ STA T0 + 0 
1d92 : c8 __ __ INY
1d93 : b1 37 __ LDA (P10),y ; (params + 0)
1d95 : 85 68 __ STA T0 + 1 
1d97 : 24 7d __ BIT T9 + 0 
1d99 : 30 03 __ BMI $1d9e ; (fpscanf.s129 + 0)
1d9b : 4c f2 19 JMP $19f2 ; (fpscanf.s1020 + 0)
.s129:
1d9e : a5 6e __ LDA T1 + 3 
1da0 : 49 80 __ EOR #$80
1da2 : 85 6e __ STA T1 + 3 
1da4 : 4c f2 19 JMP $19f2 ; (fpscanf.s1020 + 0)
.s225:
1da7 : a5 6f __ LDA T2 + 0 
1da9 : c9 07 __ CMP #$07
1dab : 90 41 __ BCC $1dee ; (fpscanf.s125 + 0)
.s124:
1dad : a5 6b __ LDA T1 + 0 
1daf : 85 3b __ STA ACCU + 0 
1db1 : a5 6c __ LDA T1 + 1 
1db3 : 85 3c __ STA ACCU + 1 
1db5 : a5 6d __ LDA T1 + 2 
1db7 : 85 3d __ STA ACCU + 2 
1db9 : a5 6e __ LDA T1 + 3 
1dbb : 85 3e __ STA ACCU + 3 
.l1017:
1dbd : a9 00 __ LDA #$00
1dbf : 85 23 __ STA WORK + 0 
1dc1 : a9 49 __ LDA #$49
1dc3 : 85 26 __ STA WORK + 3 
1dc5 : a9 24 __ LDA #$24
1dc7 : 85 24 __ STA WORK + 1 
1dc9 : a9 74 __ LDA #$74
1dcb : 85 25 __ STA WORK + 2 
1dcd : 20 5f 22 JSR $225f ; (freg + 20)
1dd0 : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
1dd3 : 38 __ __ SEC
1dd4 : a5 6f __ LDA T2 + 0 
1dd6 : e9 06 __ SBC #$06
1dd8 : 85 6f __ STA T2 + 0 
1dda : c9 07 __ CMP #$07
1ddc : b0 df __ BCS $1dbd ; (fpscanf.l1017 + 0)
.s1018:
1dde : a6 3e __ LDX ACCU + 3 
1de0 : 86 6e __ STX T1 + 3 
1de2 : a6 3d __ LDX ACCU + 2 
1de4 : 86 6d __ STX T1 + 2 
1de6 : a6 3c __ LDX ACCU + 1 
1de8 : 86 6c __ STX T1 + 1 
1dea : a6 3b __ LDX ACCU + 0 
1dec : 86 6b __ STX T1 + 0 
.s125:
1dee : 0a __ __ ASL
1def : 0a __ __ ASL
1df0 : aa __ __ TAX
1df1 : bd 71 27 LDA $2771,x ; (tpow10 + 1)
1df4 : 85 68 __ STA T0 + 1 
1df6 : a9 00 __ LDA #$00
1df8 : 85 67 __ STA T0 + 0 
1dfa : bd 72 27 LDA $2772,x ; (tpow10 + 2)
1dfd : 85 69 __ STA T0 + 2 
1dff : bd 73 27 LDA $2773,x ; (tpow10 + 3)
1e02 : 85 6a __ STA T0 + 3 
1e04 : a5 6b __ LDA T1 + 0 
1e06 : 85 3b __ STA ACCU + 0 
1e08 : a5 6c __ LDA T1 + 1 
1e0a : 85 3c __ STA ACCU + 1 
1e0c : a5 6d __ LDA T1 + 2 
1e0e : 85 3d __ STA ACCU + 2 
1e10 : a5 6e __ LDA T1 + 3 
1e12 : 85 3e __ STA ACCU + 3 
1e14 : a2 67 __ LDX #$67
1e16 : 20 4f 22 JSR $224f ; (freg + 4)
1e19 : 20 45 24 JSR $2445 ; (crt_fdiv + 0)
1e1c : 4c 7c 1d JMP $1d7c ; (fpscanf.s1021 + 0)
.s104:
1e1f : a5 35 __ LDA P8 ; (fparam + 0)
1e21 : a0 02 __ LDY #$02
1e23 : 91 43 __ STA (SP + 0),y 
1e25 : a5 36 __ LDA P9 ; (fparam + 1)
1e27 : c8 __ __ INY
1e28 : 91 43 __ STA (SP + 0),y 
1e2a : a5 33 __ LDA P6 ; (ffunc + 0)
1e2c : 85 3b __ STA ACCU + 0 
1e2e : a5 34 __ LDA P7 ; (ffunc + 1)
1e30 : 85 3c __ STA ACCU + 1 
1e32 : 20 78 26 JSR $2678 ; (bcexec + 0)
1e35 : 18 __ __ CLC
1e36 : a5 78 __ LDA T6 + 0 
1e38 : 69 02 __ ADC #$02
1e3a : 85 78 __ STA T6 + 0 
1e3c : 90 02 __ BCC $1e40 ; (fpscanf.s1114 + 0)
.s1113:
1e3e : e6 79 __ INC T6 + 1 
.s1114:
1e40 : e6 7f __ INC T11 + 0 
1e42 : 4c ac 1c JMP $1cac ; (fpscanf.s1023 + 0)
.l90:
1e45 : a5 73 __ LDA T3 + 0 
1e47 : a0 02 __ LDY #$02
1e49 : 91 43 __ STA (SP + 0),y 
1e4b : a5 74 __ LDA T3 + 1 
1e4d : c8 __ __ INY
1e4e : 91 43 __ STA (SP + 0),y 
1e50 : a9 00 __ LDA #$00
1e52 : 85 3b __ STA ACCU + 0 
1e54 : 85 3c __ STA ACCU + 1 
1e56 : a9 20 __ LDA #$20
1e58 : 85 3d __ STA ACCU + 2 
1e5a : a9 41 __ LDA #$41
1e5c : 85 3e __ STA ACCU + 3 
1e5e : a2 6b __ LDX #$6b
1e60 : 20 4f 22 JSR $224f ; (freg + 4)
1e63 : 20 7d 23 JSR $237d ; (crt_fmul + 0)
1e66 : a5 3b __ LDA ACCU + 0 
1e68 : 85 67 __ STA T0 + 0 
1e6a : a5 3c __ LDA ACCU + 1 
1e6c : 85 68 __ STA T0 + 1 
1e6e : a5 3d __ LDA ACCU + 2 
1e70 : 85 69 __ STA T0 + 2 
1e72 : a5 3e __ LDA ACCU + 3 
1e74 : 85 6a __ STA T0 + 3 
1e76 : 38 __ __ SEC
1e77 : a5 6f __ LDA T2 + 0 
1e79 : e9 30 __ SBC #$30
1e7b : 85 3b __ STA ACCU + 0 
1e7d : a9 00 __ LDA #$00
1e7f : 85 3c __ STA ACCU + 1 
1e81 : 20 2d 26 JSR $262d ; (sint16_to_float + 0)
1e84 : a2 67 __ LDX #$67
1e86 : 20 4f 22 JSR $224f ; (freg + 4)
1e89 : 20 96 22 JSR $2296 ; (faddsub + 6)
1e8c : a5 3b __ LDA ACCU + 0 
1e8e : 85 6b __ STA T1 + 0 
1e90 : a5 3c __ LDA ACCU + 1 
1e92 : 85 6c __ STA T1 + 1 
1e94 : a5 3d __ LDA ACCU + 2 
1e96 : 85 6d __ STA T1 + 2 
1e98 : a5 3e __ LDA ACCU + 3 
1e9a : 85 6e __ STA T1 + 3 
1e9c : e6 78 __ INC T6 + 0 
1e9e : d0 02 __ BNE $1ea2 ; (fpscanf.s1112 + 0)
.s1111:
1ea0 : e6 79 __ INC T6 + 1 
.s1112:
1ea2 : a5 7a __ LDA T7 + 0 
1ea4 : 85 3b __ STA ACCU + 0 
1ea6 : a5 7b __ LDA T7 + 1 
1ea8 : 85 3c __ STA ACCU + 1 
1eaa : 20 78 26 JSR $2678 ; (bcexec + 0)
1ead : a5 3b __ LDA ACCU + 0 
1eaf : 85 77 __ STA T5 + 0 
1eb1 : c9 30 __ CMP #$30
1eb3 : b0 03 __ BCS $1eb8 ; (fpscanf.s92 + 0)
1eb5 : 4c 2b 1b JMP $1b2b ; (fpscanf.s91 + 0)
.s92:
1eb8 : 85 6f __ STA T2 + 0 
1eba : a9 39 __ LDA #$39
1ebc : c5 3b __ CMP ACCU + 0 
1ebe : b0 85 __ BCS $1e45 ; (fpscanf.l90 + 0)
1ec0 : 4c 2b 1b JMP $1b2b ; (fpscanf.s91 + 0)
.s201:
1ec3 : c9 63 __ CMP #$63
1ec5 : f0 0a __ BEQ $1ed1 ; (fpscanf.s164 + 0)
.s202:
1ec7 : c9 64 __ CMP #$64
1ec9 : d0 03 __ BNE $1ece ; (fpscanf.s202 + 7)
1ecb : 4c 8f 18 JMP $188f ; (fpscanf.s39 + 0)
1ece : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s164:
1ed1 : a0 00 __ LDY #$00
1ed3 : b1 37 __ LDA (P10),y ; (params + 0)
1ed5 : 85 67 __ STA T0 + 0 
1ed7 : c8 __ __ INY
1ed8 : b1 37 __ LDA (P10),y ; (params + 0)
1eda : 85 68 __ STA T0 + 1 
1edc : a5 70 __ LDA T2 + 1 
1ede : c9 7f __ CMP #$7f
1ee0 : d0 0c __ BNE $1eee ; (fpscanf.s222 + 0)
.s1007:
1ee2 : a6 6f __ LDX T2 + 0 
1ee4 : e8 __ __ INX
1ee5 : d0 07 __ BNE $1eee ; (fpscanf.s222 + 0)
.s165:
1ee7 : 86 70 __ STX T2 + 1 
1ee9 : 84 6f __ STY T2 + 0 
1eeb : 4c f5 1e JMP $1ef5 ; (fpscanf.s283 + 0)
.s222:
1eee : aa __ __ TAX
1eef : 30 59 __ BMI $1f4a ; (fpscanf.s170 + 0)
.s1006:
1ef1 : 05 6f __ ORA T2 + 0 
1ef3 : f0 55 __ BEQ $1f4a ; (fpscanf.s170 + 0)
.s283:
1ef5 : a5 77 __ LDA T5 + 0 
1ef7 : f0 51 __ BEQ $1f4a ; (fpscanf.s170 + 0)
.s397:
1ef9 : a5 35 __ LDA P8 ; (fparam + 0)
1efb : 85 6b __ STA T1 + 0 
1efd : a5 36 __ LDA P9 ; (fparam + 1)
1eff : 85 6c __ STA T1 + 1 
1f01 : a5 33 __ LDA P6 ; (ffunc + 0)
1f03 : 85 73 __ STA T3 + 0 
1f05 : a5 34 __ LDA P7 ; (ffunc + 1)
1f07 : 85 74 __ STA T3 + 1 
.l169:
1f09 : a5 6b __ LDA T1 + 0 
1f0b : a0 02 __ LDY #$02
1f0d : 91 43 __ STA (SP + 0),y 
1f0f : a5 6c __ LDA T1 + 1 
1f11 : c8 __ __ INY
1f12 : 91 43 __ STA (SP + 0),y 
1f14 : a5 7e __ LDA T10 + 0 
1f16 : d0 0c __ BNE $1f24 ; (fpscanf.s174 + 0)
.s172:
1f18 : a5 77 __ LDA T5 + 0 
1f1a : a0 00 __ LDY #$00
1f1c : 91 67 __ STA (T0 + 0),y 
1f1e : e6 67 __ INC T0 + 0 
1f20 : d0 02 __ BNE $1f24 ; (fpscanf.s174 + 0)
.s1101:
1f22 : e6 68 __ INC T0 + 1 
.s174:
1f24 : a5 73 __ LDA T3 + 0 
1f26 : 85 3b __ STA ACCU + 0 
1f28 : a5 74 __ LDA T3 + 1 
1f2a : 85 3c __ STA ACCU + 1 
1f2c : 20 78 26 JSR $2678 ; (bcexec + 0)
1f2f : a6 3b __ LDX ACCU + 0 
1f31 : 86 77 __ STX T5 + 0 
1f33 : e6 78 __ INC T6 + 0 
1f35 : d0 02 __ BNE $1f39 ; (fpscanf.s1100 + 0)
.s1099:
1f37 : e6 79 __ INC T6 + 1 
.s1100:
1f39 : a5 6f __ LDA T2 + 0 
1f3b : d0 02 __ BNE $1f3f ; (fpscanf.s1028 + 0)
.s1027:
1f3d : c6 70 __ DEC T2 + 1 
.s1028:
1f3f : c6 6f __ DEC T2 + 0 
1f41 : d0 04 __ BNE $1f47 ; (fpscanf.s171 + 0)
.s1029:
1f43 : a5 70 __ LDA T2 + 1 
1f45 : f0 03 __ BEQ $1f4a ; (fpscanf.s170 + 0)
.s171:
1f47 : 8a __ __ TXA
1f48 : d0 bf __ BNE $1f09 ; (fpscanf.l169 + 0)
.s170:
1f4a : a5 7e __ LDA T10 + 0 
1f4c : d0 80 __ BNE $1ece ; (fpscanf.s202 + 7)
1f4e : 4c 71 18 JMP $1871 ; (fpscanf.s741 + 0)
.s181:
1f51 : c9 4e __ CMP #$4e
1f53 : d0 03 __ BNE $1f58 ; (fpscanf.s182 + 0)
1f55 : 4c d5 17 JMP $17d5 ; (fpscanf.s36 + 0)
.s182:
1f58 : 90 1a __ BCC $1f74 ; (fpscanf.s184 + 0)
.s183:
1f5a : c9 55 __ CMP #$55
1f5c : d0 03 __ BNE $1f61 ; (fpscanf.s191 + 0)
1f5e : 4c 8d 18 JMP $188d ; (fpscanf.s742 + 0)
.s191:
1f61 : b0 0a __ BCS $1f6d ; (fpscanf.s192 + 0)
.s193:
1f63 : c9 53 __ CMP #$53
1f65 : d0 03 __ BNE $1f6a ; (fpscanf.s193 + 7)
1f67 : 4c 05 18 JMP $1805 ; (fpscanf.s133 + 0)
1f6a : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s192:
1f6d : c9 58 __ CMP #$58
1f6f : d0 f9 __ BNE $1f6a ; (fpscanf.s193 + 7)
1f71 : 4c 89 18 JMP $1889 ; (fpscanf.s37 + 0)
.s184:
1f74 : c9 45 __ CMP #$45
1f76 : b0 0e __ BCS $1f86 ; (fpscanf.s185 + 0)
.s187:
1f78 : c9 43 __ CMP #$43
1f7a : d0 03 __ BNE $1f7f ; (fpscanf.s188 + 0)
1f7c : 4c d1 1e JMP $1ed1 ; (fpscanf.s164 + 0)
.s188:
1f7f : c9 44 __ CMP #$44
1f81 : d0 e7 __ BNE $1f6a ; (fpscanf.s193 + 7)
1f83 : 4c 8f 18 JMP $188f ; (fpscanf.s39 + 0)
.s185:
1f86 : 98 __ __ TYA
1f87 : c0 48 __ CPY #$48
1f89 : b0 03 __ BCS $1f8e ; (fpscanf.s186 + 0)
1f8b : 4c ad 1a JMP $1aad ; (fpscanf.s77 + 0)
.s186:
1f8e : c9 49 __ CMP #$49
1f90 : f0 f1 __ BEQ $1f83 ; (fpscanf.s188 + 4)
1f92 : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s153:
1f95 : a5 31 __ LDA P4 ; (fmt + 0)
1f97 : 85 2d __ STA P0 
1f99 : a5 32 __ LDA P5 ; (fmt + 1)
1f9b : 85 2e __ STA P1 
1f9d : 18 __ __ CLC
1f9e : a5 43 __ LDA SP + 0 
1fa0 : 69 1f __ ADC #$1f
1fa2 : 85 2f __ STA P2 
1fa4 : a5 44 __ LDA SP + 1 
1fa6 : 69 00 __ ADC #$00
1fa8 : 85 30 __ STA P3 
1faa : 20 d2 20 JSR $20d2 ; (scanpat.s0 + 0)
1fad : a5 3b __ LDA ACCU + 0 
1faf : 85 31 __ STA P4 ; (fmt + 0)
1fb1 : a5 3c __ LDA ACCU + 1 
1fb3 : 85 32 __ STA P5 ; (fmt + 1)
1fb5 : a0 00 __ LDY #$00
1fb7 : b1 37 __ LDA (P10),y ; (params + 0)
1fb9 : 85 73 __ STA T3 + 0 
1fbb : c8 __ __ INY
1fbc : b1 37 __ LDA (P10),y ; (params + 0)
1fbe : 85 74 __ STA T3 + 1 
1fc0 : a5 70 __ LDA T2 + 1 
1fc2 : 10 03 __ BPL $1fc7 ; (fpscanf.s1010 + 0)
1fc4 : 4c 6a 18 JMP $186a ; (fpscanf.s136 + 0)
.s1010:
1fc7 : 05 6f __ ORA T2 + 0 
1fc9 : f0 f9 __ BEQ $1fc4 ; (fpscanf.s153 + 47)
.l157:
1fcb : a5 77 __ LDA T5 + 0 
1fcd : 29 07 __ AND #$07
1fcf : aa __ __ TAX
1fd0 : a5 77 __ LDA T5 + 0 
1fd2 : 4a __ __ LSR
1fd3 : 4a __ __ LSR
1fd4 : 4a __ __ LSR
1fd5 : 18 __ __ CLC
1fd6 : 69 1f __ ADC #$1f
1fd8 : a8 __ __ TAY
1fd9 : b1 43 __ LDA (SP + 0),y 
1fdb : 3d 94 27 AND $2794,x ; (bitshift + 8)
1fde : f0 e4 __ BEQ $1fc4 ; (fpscanf.s153 + 47)
.s155:
1fe0 : a5 35 __ LDA P8 ; (fparam + 0)
1fe2 : a0 02 __ LDY #$02
1fe4 : 91 43 __ STA (SP + 0),y 
1fe6 : a5 36 __ LDA P9 ; (fparam + 1)
1fe8 : c8 __ __ INY
1fe9 : 91 43 __ STA (SP + 0),y 
1feb : a5 7e __ LDA T10 + 0 
1fed : d0 0c __ BNE $1ffb ; (fpscanf.s160 + 0)
.s158:
1fef : a5 77 __ LDA T5 + 0 
1ff1 : a0 00 __ LDY #$00
1ff3 : 91 73 __ STA (T3 + 0),y 
1ff5 : e6 73 __ INC T3 + 0 
1ff7 : d0 02 __ BNE $1ffb ; (fpscanf.s160 + 0)
.s1097:
1ff9 : e6 74 __ INC T3 + 1 
.s160:
1ffb : a5 33 __ LDA P6 ; (ffunc + 0)
1ffd : 85 3b __ STA ACCU + 0 
1fff : a5 34 __ LDA P7 ; (ffunc + 1)
2001 : 85 3c __ STA ACCU + 1 
2003 : 20 78 26 JSR $2678 ; (bcexec + 0)
2006 : a5 3b __ LDA ACCU + 0 
2008 : 85 77 __ STA T5 + 0 
200a : e6 78 __ INC T6 + 0 
200c : d0 02 __ BNE $2010 ; (fpscanf.s1092 + 0)
.s1091:
200e : e6 79 __ INC T6 + 1 
.s1092:
2010 : a5 6f __ LDA T2 + 0 
2012 : d0 02 __ BNE $2016 ; (fpscanf.s1025 + 0)
.s1024:
2014 : c6 70 __ DEC T2 + 1 
.s1025:
2016 : c6 6f __ DEC T2 + 0 
2018 : d0 b1 __ BNE $1fcb ; (fpscanf.l157 + 0)
.s1026:
201a : a5 70 __ LDA T2 + 1 
201c : d0 ad __ BNE $1fcb ; (fpscanf.l157 + 0)
201e : 4c 6a 18 JMP $186a ; (fpscanf.s136 + 0)
.s31:
2021 : a0 00 __ LDY #$00
2023 : b1 31 __ LDA (P4),y ; (fmt + 0)
2025 : a8 __ __ TAY
2026 : aa __ __ TAX
2027 : e6 31 __ INC P4 ; (fmt + 0)
2029 : d0 02 __ BNE $202d ; (fpscanf.s1090 + 0)
.s1089:
202b : e6 32 __ INC P5 ; (fmt + 1)
.s1090:
202d : e0 5b __ CPX #$5b
202f : d0 03 __ BNE $2034 ; (fpscanf.s540 + 0)
2031 : 4c 95 1f JMP $1f95 ; (fpscanf.s153 + 0)
.s540:
2034 : e6 7d __ INC T9 + 0 
2036 : 4c ca 17 JMP $17ca ; (fpscanf.s179 + 0)
.s20:
2039 : 84 7e __ STY T10 + 0 
203b : a5 67 __ LDA T0 + 0 
203d : 69 02 __ ADC #$02
203f : 85 31 __ STA P4 ; (fmt + 0)
2041 : a5 68 __ LDA T0 + 1 
2043 : 69 00 __ ADC #$00
2045 : 85 32 __ STA P5 ; (fmt + 1)
2047 : c8 __ __ INY
2048 : b1 67 __ LDA (T0 + 0),y 
204a : 85 7a __ STA T7 + 0 
204c : c9 30 __ CMP #$30
204e : b0 03 __ BCS $2053 ; (fpscanf.s20 + 26)
2050 : 4c be 17 JMP $17be ; (fpscanf.s34 + 0)
2053 : 4c 54 17 JMP $1754 ; (fpscanf.s26 + 0)
.s220:
2056 : a5 77 __ LDA T5 + 0 
2058 : d0 03 __ BNE $205d ; (fpscanf.l10 + 0)
205a : 4c 02 17 JMP $1702 ; (fpscanf.s3 + 0)
.l10:
205d : c9 20 __ CMP #$20
205f : f0 0f __ BEQ $2070 ; (fpscanf.s12 + 0)
.s17:
2061 : c9 09 __ CMP #$09
2063 : f0 0b __ BEQ $2070 ; (fpscanf.s12 + 0)
.s16:
2065 : c9 0a __ CMP #$0a
2067 : f0 07 __ BEQ $2070 ; (fpscanf.s12 + 0)
.s15:
2069 : c9 0d __ CMP #$0d
206b : f0 03 __ BEQ $2070 ; (fpscanf.s12 + 0)
206d : 4c fe 16 JMP $16fe ; (fpscanf.s1 + 0)
.s12:
2070 : a5 35 __ LDA P8 ; (fparam + 0)
2072 : a0 02 __ LDY #$02
2074 : 91 43 __ STA (SP + 0),y 
2076 : a5 36 __ LDA P9 ; (fparam + 1)
2078 : c8 __ __ INY
2079 : 91 43 __ STA (SP + 0),y 
207b : a5 33 __ LDA P6 ; (ffunc + 0)
207d : 85 3b __ STA ACCU + 0 
207f : a5 34 __ LDA P7 ; (ffunc + 1)
2081 : 85 3c __ STA ACCU + 1 
2083 : 20 78 26 JSR $2678 ; (bcexec + 0)
2086 : e6 78 __ INC T6 + 0 
2088 : d0 02 __ BNE $208c ; (fpscanf.s1088 + 0)
.s1087:
208a : e6 79 __ INC T6 + 1 
.s1088:
208c : a5 3b __ LDA ACCU + 0 
208e : 85 77 __ STA T5 + 0 
2090 : d0 cb __ BNE $205d ; (fpscanf.l10 + 0)
2092 : 4c 02 17 JMP $1702 ; (fpscanf.s3 + 0)
--------------------------------------------------------------------
hexch: ; hexch(u8)->i16
.s0:
2095 : c9 30 __ CMP #$30
2097 : 90 2f __ BCC $20c8 ; (hexch.s12 + 0)
.s4:
2099 : c9 3a __ CMP #$3a
209b : b0 0b __ BCS $20a8 ; (hexch.s2 + 0)
.s1:
209d : e9 2f __ SBC #$2f
209f : 85 3b __ STA ACCU + 0 
20a1 : a9 00 __ LDA #$00
20a3 : e9 00 __ SBC #$00
.s1001:
20a5 : 85 3c __ STA ACCU + 1 
20a7 : 60 __ __ RTS
.s2:
20a8 : 85 3b __ STA ACCU + 0 
20aa : c9 61 __ CMP #$61
20ac : 90 12 __ BCC $20c0 ; (hexch.s7 + 0)
.s9:
20ae : c9 67 __ CMP #$67
20b0 : b0 0e __ BCS $20c0 ; (hexch.s7 + 0)
.s6:
20b2 : a9 a9 __ LDA #$a9
.s1002:
20b4 : 18 __ __ CLC
20b5 : 65 3b __ ADC ACCU + 0 
20b7 : 85 3b __ STA ACCU + 0 
20b9 : a9 00 __ LDA #$00
20bb : 69 ff __ ADC #$ff
20bd : 4c a5 20 JMP $20a5 ; (hexch.s1001 + 0)
.s7:
20c0 : c9 41 __ CMP #$41
20c2 : 90 04 __ BCC $20c8 ; (hexch.s12 + 0)
.s14:
20c4 : c9 47 __ CMP #$47
20c6 : 90 06 __ BCC $20ce ; (hexch.s11 + 0)
.s12:
20c8 : a9 ff __ LDA #$ff
20ca : 85 3b __ STA ACCU + 0 
20cc : d0 d7 __ BNE $20a5 ; (hexch.s1001 + 0)
.s11:
20ce : a9 c9 __ LDA #$c9
20d0 : 90 e2 __ BCC $20b4 ; (hexch.s1002 + 0)
--------------------------------------------------------------------
scanpat: ; scanpat(const u8*,u8*)->const u8*
.s0:
20d2 : a9 00 __ LDA #$00
20d4 : a0 1f __ LDY #$1f
.l1002:
20d6 : 91 2f __ STA (P2),y ; (mask + 0)
20d8 : 88 __ __ DEY
20d9 : 10 fb __ BPL $20d6 ; (scanpat.l1002 + 0)
.s1003:
20db : a5 2d __ LDA P0 ; (fmt + 0)
20dd : 85 3b __ STA ACCU + 0 
20df : 18 __ __ CLC
20e0 : 69 01 __ ADC #$01
20e2 : 85 2d __ STA P0 ; (fmt + 0)
20e4 : a5 2e __ LDA P1 ; (fmt + 1)
20e6 : 85 3c __ STA ACCU + 1 
20e8 : 69 00 __ ADC #$00
20ea : 85 2e __ STA P1 ; (fmt + 1)
20ec : a0 00 __ LDY #$00
20ee : b1 3b __ LDA (ACCU + 0),y 
20f0 : c9 5e __ CMP #$5e
20f2 : d0 0f __ BNE $2103 ; (scanpat.s1010 + 0)
.s5:
20f4 : a5 3b __ LDA ACCU + 0 
20f6 : 69 01 __ ADC #$01
20f8 : 85 2d __ STA P0 ; (fmt + 0)
20fa : a5 3c __ LDA ACCU + 1 
20fc : 69 00 __ ADC #$00
20fe : 85 2e __ STA P1 ; (fmt + 1)
2100 : c8 __ __ INY
2101 : b1 3b __ LDA (ACCU + 0),y 
.s1010:
2103 : 84 3e __ STY ACCU + 3 
.l8:
2105 : 85 3d __ STA ACCU + 2 
2107 : 85 47 __ STA T6 + 0 
2109 : a5 2d __ LDA P0 ; (fmt + 0)
210b : 85 3b __ STA ACCU + 0 
210d : 18 __ __ CLC
210e : 69 01 __ ADC #$01
2110 : 85 2d __ STA P0 ; (fmt + 0)
2112 : a5 2e __ LDA P1 ; (fmt + 1)
2114 : 85 3c __ STA ACCU + 1 
2116 : 69 00 __ ADC #$00
2118 : 85 2e __ STA P1 ; (fmt + 1)
211a : a0 00 __ LDY #$00
211c : b1 3b __ LDA (ACCU + 0),y 
211e : c9 2d __ CMP #$2d
2120 : d0 19 __ BNE $213b ; (scanpat.s29 + 0)
.s10:
2122 : c8 __ __ INY
2123 : b1 3b __ LDA (ACCU + 0),y 
2125 : c9 5d __ CMP #$5d
2127 : f0 12 __ BEQ $213b ; (scanpat.s29 + 0)
.s13:
2129 : 85 47 __ STA T6 + 0 
212b : 18 __ __ CLC
212c : a5 3b __ LDA ACCU + 0 
212e : 69 03 __ ADC #$03
2130 : 85 2d __ STA P0 ; (fmt + 0)
2132 : a5 3c __ LDA ACCU + 1 
2134 : 69 00 __ ADC #$00
2136 : 85 2e __ STA P1 ; (fmt + 1)
2138 : c8 __ __ INY
2139 : b1 3b __ LDA (ACCU + 0),y 
.s29:
213b : 85 3b __ STA ACCU + 0 
213d : a5 47 __ LDA T6 + 0 
213f : c5 3d __ CMP ACCU + 2 
2141 : 90 1a __ BCC $215d ; (scanpat.s18 + 0)
.l17:
2143 : a5 3d __ LDA ACCU + 2 
2145 : 29 07 __ AND #$07
2147 : aa __ __ TAX
2148 : a5 3d __ LDA ACCU + 2 
214a : 4a __ __ LSR
214b : 4a __ __ LSR
214c : 4a __ __ LSR
214d : a8 __ __ TAY
214e : b1 2f __ LDA (P2),y ; (mask + 0)
2150 : 1d 94 27 ORA $2794,x ; (bitshift + 8)
2153 : 91 2f __ STA (P2),y ; (mask + 0)
2155 : e6 3d __ INC ACCU + 2 
2157 : a5 47 __ LDA T6 + 0 
2159 : c5 3d __ CMP ACCU + 2 
215b : b0 e6 __ BCS $2143 ; (scanpat.l17 + 0)
.s18:
215d : a5 3b __ LDA ACCU + 0 
215f : f0 04 __ BEQ $2165 ; (scanpat.s9 + 0)
.s19:
2161 : c9 5d __ CMP #$5d
2163 : d0 a0 __ BNE $2105 ; (scanpat.l8 + 0)
.s9:
2165 : a5 3e __ LDA ACCU + 3 
2167 : f0 0d __ BEQ $2176 ; (scanpat.s22 + 0)
.s24:
2169 : a0 04 __ LDY #$04
.l1004:
216b : b1 2f __ LDA (P2),y ; (mask + 0)
216d : 49 ff __ EOR #$ff
216f : 91 2f __ STA (P2),y ; (mask + 0)
2171 : c8 __ __ INY
2172 : c0 20 __ CPY #$20
2174 : 90 f5 __ BCC $216b ; (scanpat.l1004 + 0)
.s22:
2176 : a5 2d __ LDA P0 ; (fmt + 0)
2178 : 85 3b __ STA ACCU + 0 
217a : a5 2e __ LDA P1 ; (fmt + 1)
217c : 85 3c __ STA ACCU + 1 
.s1001:
217e : 60 __ __ RTS
--------------------------------------------------------------------
scanf_func: ; scanf_func(void*)->i16
.s0:
217f : 20 89 21 JSR $2189 ; (getpch.s0 + 0)
2182 : 85 3b __ STA ACCU + 0 
2184 : a9 00 __ LDA #$00
2186 : 85 3c __ STA ACCU + 1 
.s1001:
2188 : 60 __ __ RTS
--------------------------------------------------------------------
getpch: ; getpch()->u8
.s0:
2189 : 20 cf ff JSR $ffcf 
218c : 85 3b __ STA ACCU + 0 
218e : a5 3b __ LDA ACCU + 0 
2190 : 4c 93 21 JMP $2193 ; (convch.s0 + 0)
--------------------------------------------------------------------
convch: ; convch(u8)->u8
.s0:
2193 : a8 __ __ TAY
2194 : ad 53 27 LDA $2753 ; (giocharmap + 0)
2197 : f0 27 __ BEQ $21c0 ; (convch.s3 + 0)
.s1:
2199 : c0 0d __ CPY #$0d
219b : d0 03 __ BNE $21a0 ; (convch.s5 + 0)
.s4:
219d : a9 0a __ LDA #$0a
.s1001:
219f : 60 __ __ RTS
.s5:
21a0 : c9 02 __ CMP #$02
21a2 : 90 1c __ BCC $21c0 ; (convch.s3 + 0)
.s7:
21a4 : 98 __ __ TYA
21a5 : c0 41 __ CPY #$41
21a7 : 90 17 __ BCC $21c0 ; (convch.s3 + 0)
.s13:
21a9 : c9 db __ CMP #$db
21ab : b0 13 __ BCS $21c0 ; (convch.s3 + 0)
.s10:
21ad : c9 c1 __ CMP #$c1
21af : 90 03 __ BCC $21b4 ; (convch.s16 + 0)
.s14:
21b1 : 49 a0 __ EOR #$a0
21b3 : a8 __ __ TAY
.s16:
21b4 : c9 7b __ CMP #$7b
21b6 : b0 08 __ BCS $21c0 ; (convch.s3 + 0)
.s20:
21b8 : c9 61 __ CMP #$61
21ba : b0 06 __ BCS $21c2 ; (convch.s17 + 0)
.s21:
21bc : c9 5b __ CMP #$5b
21be : 90 02 __ BCC $21c2 ; (convch.s17 + 0)
.s3:
21c0 : 98 __ __ TYA
21c1 : 60 __ __ RTS
.s17:
21c2 : 49 20 __ EOR #$20
21c4 : 60 __ __ RTS
--------------------------------------------------------------------
21c5 : __ __ __ BYT 25 34 30 5b 61 2d 7a 41 2d 5a 5d 00             : %40[a-zA-Z].
--------------------------------------------------------------------
21d1 : __ __ __ BYT 0a 0a 48 65 6c 6c 6f 20 25 73 21 00             : ..Hello %s!.
--------------------------------------------------------------------
mul16by8: ; mul16by8
21dd : 4a __ __ LSR
21de : f0 2e __ BEQ $220e ; (mul16by8 + 49)
21e0 : a2 00 __ LDX #$00
21e2 : a0 00 __ LDY #$00
21e4 : 90 13 __ BCC $21f9 ; (mul16by8 + 28)
21e6 : a4 3b __ LDY ACCU + 0 
21e8 : a6 3c __ LDX ACCU + 1 
21ea : b0 0d __ BCS $21f9 ; (mul16by8 + 28)
21ec : 85 22 __ STA $22 
21ee : 18 __ __ CLC
21ef : 98 __ __ TYA
21f0 : 65 3b __ ADC ACCU + 0 
21f2 : a8 __ __ TAY
21f3 : 8a __ __ TXA
21f4 : 65 3c __ ADC ACCU + 1 
21f6 : aa __ __ TAX
21f7 : a5 22 __ LDA $22 
21f9 : 06 3b __ ASL ACCU + 0 
21fb : 26 3c __ ROL ACCU + 1 
21fd : 4a __ __ LSR
21fe : 90 f9 __ BCC $21f9 ; (mul16by8 + 28)
2200 : d0 ea __ BNE $21ec ; (mul16by8 + 15)
2202 : 18 __ __ CLC
2203 : 98 __ __ TYA
2204 : 65 3b __ ADC ACCU + 0 
2206 : 85 3b __ STA ACCU + 0 
2208 : 8a __ __ TXA
2209 : 65 3c __ ADC ACCU + 1 
220b : 85 3c __ STA ACCU + 1 
220d : 60 __ __ RTS
220e : b0 04 __ BCS $2214 ; (mul16by8 + 55)
2210 : 85 3b __ STA ACCU + 0 
2212 : 85 3c __ STA ACCU + 1 
2214 : 60 __ __ RTS
--------------------------------------------------------------------
mul32by8: ; mul32by8
2215 : a0 00 __ LDY #$00
2217 : 84 27 __ STY WORK + 4 
2219 : 84 28 __ STY WORK + 5 
221b : 84 29 __ STY WORK + 6 
221d : 4a __ __ LSR
221e : b0 0d __ BCS $222d ; (mul32by8 + 24)
2220 : f0 26 __ BEQ $2248 ; (mul32by8 + 51)
2222 : 06 3b __ ASL ACCU + 0 
2224 : 26 3c __ ROL ACCU + 1 
2226 : 26 3d __ ROL ACCU + 2 
2228 : 26 3e __ ROL ACCU + 3 
222a : 4a __ __ LSR
222b : 90 f5 __ BCC $2222 ; (mul32by8 + 13)
222d : aa __ __ TAX
222e : 18 __ __ CLC
222f : a5 27 __ LDA WORK + 4 
2231 : 65 3b __ ADC ACCU + 0 
2233 : 85 27 __ STA WORK + 4 
2235 : a5 28 __ LDA WORK + 5 
2237 : 65 3c __ ADC ACCU + 1 
2239 : 85 28 __ STA WORK + 5 
223b : a5 29 __ LDA WORK + 6 
223d : 65 3d __ ADC ACCU + 2 
223f : 85 29 __ STA WORK + 6 
2241 : 98 __ __ TYA
2242 : 65 3e __ ADC ACCU + 3 
2244 : a8 __ __ TAY
2245 : 8a __ __ TXA
2246 : d0 da __ BNE $2222 ; (mul32by8 + 13)
2248 : 84 2a __ STY WORK + 7 
224a : 60 __ __ RTS
--------------------------------------------------------------------
freg: ; freg
224b : b1 39 __ LDA (IP + 0),y 
224d : c8 __ __ INY
224e : aa __ __ TAX
224f : b5 00 __ LDA $00,x 
2251 : 85 23 __ STA WORK + 0 
2253 : b5 01 __ LDA $01,x 
2255 : 85 24 __ STA WORK + 1 
2257 : b5 02 __ LDA $02,x 
2259 : 85 25 __ STA WORK + 2 
225b : b5 03 __ LDA $03,x 
225d : 85 26 __ STA WORK + 3 
225f : a5 25 __ LDA WORK + 2 
2261 : 0a __ __ ASL
2262 : a5 26 __ LDA WORK + 3 
2264 : 2a __ __ ROL
2265 : 85 28 __ STA WORK + 5 
2267 : f0 06 __ BEQ $226f ; (freg + 36)
2269 : a5 25 __ LDA WORK + 2 
226b : 09 80 __ ORA #$80
226d : 85 25 __ STA WORK + 2 
226f : a5 3d __ LDA ACCU + 2 
2271 : 0a __ __ ASL
2272 : a5 3e __ LDA ACCU + 3 
2274 : 2a __ __ ROL
2275 : 85 27 __ STA WORK + 4 
2277 : f0 06 __ BEQ $227f ; (freg + 52)
2279 : a5 3d __ LDA ACCU + 2 
227b : 09 80 __ ORA #$80
227d : 85 3d __ STA ACCU + 2 
227f : 60 __ __ RTS
2280 : 06 3e __ ASL ACCU + 3 
2282 : a5 27 __ LDA WORK + 4 
2284 : 6a __ __ ROR
2285 : 85 3e __ STA ACCU + 3 
2287 : b0 06 __ BCS $228f ; (freg + 68)
2289 : a5 3d __ LDA ACCU + 2 
228b : 29 7f __ AND #$7f
228d : 85 3d __ STA ACCU + 2 
228f : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
2290 : a5 26 __ LDA WORK + 3 
2292 : 49 80 __ EOR #$80
2294 : 85 26 __ STA WORK + 3 
2296 : a9 ff __ LDA #$ff
2298 : c5 27 __ CMP WORK + 4 
229a : f0 04 __ BEQ $22a0 ; (faddsub + 16)
229c : c5 28 __ CMP WORK + 5 
229e : d0 11 __ BNE $22b1 ; (faddsub + 33)
22a0 : a5 3e __ LDA ACCU + 3 
22a2 : 09 7f __ ORA #$7f
22a4 : 85 3e __ STA ACCU + 3 
22a6 : a9 80 __ LDA #$80
22a8 : 85 3d __ STA ACCU + 2 
22aa : a9 00 __ LDA #$00
22ac : 85 3b __ STA ACCU + 0 
22ae : 85 3c __ STA ACCU + 1 
22b0 : 60 __ __ RTS
22b1 : 38 __ __ SEC
22b2 : a5 27 __ LDA WORK + 4 
22b4 : e5 28 __ SBC WORK + 5 
22b6 : f0 38 __ BEQ $22f0 ; (faddsub + 96)
22b8 : aa __ __ TAX
22b9 : b0 25 __ BCS $22e0 ; (faddsub + 80)
22bb : e0 e9 __ CPX #$e9
22bd : b0 0e __ BCS $22cd ; (faddsub + 61)
22bf : a5 28 __ LDA WORK + 5 
22c1 : 85 27 __ STA WORK + 4 
22c3 : a9 00 __ LDA #$00
22c5 : 85 3b __ STA ACCU + 0 
22c7 : 85 3c __ STA ACCU + 1 
22c9 : 85 3d __ STA ACCU + 2 
22cb : f0 23 __ BEQ $22f0 ; (faddsub + 96)
22cd : a5 3d __ LDA ACCU + 2 
22cf : 4a __ __ LSR
22d0 : 66 3c __ ROR ACCU + 1 
22d2 : 66 3b __ ROR ACCU + 0 
22d4 : e8 __ __ INX
22d5 : d0 f8 __ BNE $22cf ; (faddsub + 63)
22d7 : 85 3d __ STA ACCU + 2 
22d9 : a5 28 __ LDA WORK + 5 
22db : 85 27 __ STA WORK + 4 
22dd : 4c f0 22 JMP $22f0 ; (faddsub + 96)
22e0 : e0 18 __ CPX #$18
22e2 : b0 33 __ BCS $2317 ; (faddsub + 135)
22e4 : a5 25 __ LDA WORK + 2 
22e6 : 4a __ __ LSR
22e7 : 66 24 __ ROR WORK + 1 
22e9 : 66 23 __ ROR WORK + 0 
22eb : ca __ __ DEX
22ec : d0 f8 __ BNE $22e6 ; (faddsub + 86)
22ee : 85 25 __ STA WORK + 2 
22f0 : a5 3e __ LDA ACCU + 3 
22f2 : 29 80 __ AND #$80
22f4 : 85 3e __ STA ACCU + 3 
22f6 : 45 26 __ EOR WORK + 3 
22f8 : 30 31 __ BMI $232b ; (faddsub + 155)
22fa : 18 __ __ CLC
22fb : a5 3b __ LDA ACCU + 0 
22fd : 65 23 __ ADC WORK + 0 
22ff : 85 3b __ STA ACCU + 0 
2301 : a5 3c __ LDA ACCU + 1 
2303 : 65 24 __ ADC WORK + 1 
2305 : 85 3c __ STA ACCU + 1 
2307 : a5 3d __ LDA ACCU + 2 
2309 : 65 25 __ ADC WORK + 2 
230b : 85 3d __ STA ACCU + 2 
230d : 90 08 __ BCC $2317 ; (faddsub + 135)
230f : 66 3d __ ROR ACCU + 2 
2311 : 66 3c __ ROR ACCU + 1 
2313 : 66 3b __ ROR ACCU + 0 
2315 : e6 27 __ INC WORK + 4 
2317 : a5 27 __ LDA WORK + 4 
2319 : c9 ff __ CMP #$ff
231b : f0 83 __ BEQ $22a0 ; (faddsub + 16)
231d : 4a __ __ LSR
231e : 05 3e __ ORA ACCU + 3 
2320 : 85 3e __ STA ACCU + 3 
2322 : b0 06 __ BCS $232a ; (faddsub + 154)
2324 : a5 3d __ LDA ACCU + 2 
2326 : 29 7f __ AND #$7f
2328 : 85 3d __ STA ACCU + 2 
232a : 60 __ __ RTS
232b : 38 __ __ SEC
232c : a5 3b __ LDA ACCU + 0 
232e : e5 23 __ SBC WORK + 0 
2330 : 85 3b __ STA ACCU + 0 
2332 : a5 3c __ LDA ACCU + 1 
2334 : e5 24 __ SBC WORK + 1 
2336 : 85 3c __ STA ACCU + 1 
2338 : a5 3d __ LDA ACCU + 2 
233a : e5 25 __ SBC WORK + 2 
233c : 85 3d __ STA ACCU + 2 
233e : b0 19 __ BCS $2359 ; (faddsub + 201)
2340 : 38 __ __ SEC
2341 : a9 00 __ LDA #$00
2343 : e5 3b __ SBC ACCU + 0 
2345 : 85 3b __ STA ACCU + 0 
2347 : a9 00 __ LDA #$00
2349 : e5 3c __ SBC ACCU + 1 
234b : 85 3c __ STA ACCU + 1 
234d : a9 00 __ LDA #$00
234f : e5 3d __ SBC ACCU + 2 
2351 : 85 3d __ STA ACCU + 2 
2353 : a5 3e __ LDA ACCU + 3 
2355 : 49 80 __ EOR #$80
2357 : 85 3e __ STA ACCU + 3 
2359 : a5 3d __ LDA ACCU + 2 
235b : 30 ba __ BMI $2317 ; (faddsub + 135)
235d : 05 3c __ ORA ACCU + 1 
235f : 05 3b __ ORA ACCU + 0 
2361 : f0 0f __ BEQ $2372 ; (faddsub + 226)
2363 : c6 27 __ DEC WORK + 4 
2365 : f0 0b __ BEQ $2372 ; (faddsub + 226)
2367 : 06 3b __ ASL ACCU + 0 
2369 : 26 3c __ ROL ACCU + 1 
236b : 26 3d __ ROL ACCU + 2 
236d : 10 f4 __ BPL $2363 ; (faddsub + 211)
236f : 4c 17 23 JMP $2317 ; (faddsub + 135)
2372 : a9 00 __ LDA #$00
2374 : 85 3b __ STA ACCU + 0 
2376 : 85 3c __ STA ACCU + 1 
2378 : 85 3d __ STA ACCU + 2 
237a : 85 3e __ STA ACCU + 3 
237c : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
237d : a5 3b __ LDA ACCU + 0 
237f : 05 3c __ ORA ACCU + 1 
2381 : 05 3d __ ORA ACCU + 2 
2383 : f0 0e __ BEQ $2393 ; (crt_fmul + 22)
2385 : a5 23 __ LDA WORK + 0 
2387 : 05 24 __ ORA WORK + 1 
2389 : 05 25 __ ORA WORK + 2 
238b : d0 09 __ BNE $2396 ; (crt_fmul + 25)
238d : 85 3b __ STA ACCU + 0 
238f : 85 3c __ STA ACCU + 1 
2391 : 85 3d __ STA ACCU + 2 
2393 : 85 3e __ STA ACCU + 3 
2395 : 60 __ __ RTS
2396 : a5 3e __ LDA ACCU + 3 
2398 : 45 26 __ EOR WORK + 3 
239a : 29 80 __ AND #$80
239c : 85 3e __ STA ACCU + 3 
239e : a9 ff __ LDA #$ff
23a0 : c5 27 __ CMP WORK + 4 
23a2 : f0 42 __ BEQ $23e6 ; (crt_fmul + 105)
23a4 : c5 28 __ CMP WORK + 5 
23a6 : f0 3e __ BEQ $23e6 ; (crt_fmul + 105)
23a8 : a9 00 __ LDA #$00
23aa : 85 29 __ STA WORK + 6 
23ac : 85 2a __ STA WORK + 7 
23ae : 85 2b __ STA WORK + 8 
23b0 : a4 3b __ LDY ACCU + 0 
23b2 : a5 23 __ LDA WORK + 0 
23b4 : d0 06 __ BNE $23bc ; (crt_fmul + 63)
23b6 : a5 24 __ LDA WORK + 1 
23b8 : f0 0a __ BEQ $23c4 ; (crt_fmul + 71)
23ba : d0 05 __ BNE $23c1 ; (crt_fmul + 68)
23bc : 20 17 24 JSR $2417 ; (crt_fmul8 + 0)
23bf : a5 24 __ LDA WORK + 1 
23c1 : 20 17 24 JSR $2417 ; (crt_fmul8 + 0)
23c4 : a5 25 __ LDA WORK + 2 
23c6 : 20 17 24 JSR $2417 ; (crt_fmul8 + 0)
23c9 : 38 __ __ SEC
23ca : a5 2b __ LDA WORK + 8 
23cc : 30 06 __ BMI $23d4 ; (crt_fmul + 87)
23ce : 06 29 __ ASL WORK + 6 
23d0 : 26 2a __ ROL WORK + 7 
23d2 : 2a __ __ ROL
23d3 : 18 __ __ CLC
23d4 : 29 7f __ AND #$7f
23d6 : 85 2b __ STA WORK + 8 
23d8 : a5 27 __ LDA WORK + 4 
23da : 65 28 __ ADC WORK + 5 
23dc : 90 19 __ BCC $23f7 ; (crt_fmul + 122)
23de : e9 7f __ SBC #$7f
23e0 : b0 04 __ BCS $23e6 ; (crt_fmul + 105)
23e2 : c9 ff __ CMP #$ff
23e4 : d0 15 __ BNE $23fb ; (crt_fmul + 126)
23e6 : a5 3e __ LDA ACCU + 3 
23e8 : 09 7f __ ORA #$7f
23ea : 85 3e __ STA ACCU + 3 
23ec : a9 80 __ LDA #$80
23ee : 85 3d __ STA ACCU + 2 
23f0 : a9 00 __ LDA #$00
23f2 : 85 3b __ STA ACCU + 0 
23f4 : 85 3c __ STA ACCU + 1 
23f6 : 60 __ __ RTS
23f7 : e9 7e __ SBC #$7e
23f9 : 90 15 __ BCC $2410 ; (crt_fmul + 147)
23fb : 4a __ __ LSR
23fc : 05 3e __ ORA ACCU + 3 
23fe : 85 3e __ STA ACCU + 3 
2400 : a9 00 __ LDA #$00
2402 : 6a __ __ ROR
2403 : 05 2b __ ORA WORK + 8 
2405 : 85 3d __ STA ACCU + 2 
2407 : a5 2a __ LDA WORK + 7 
2409 : 85 3c __ STA ACCU + 1 
240b : a5 29 __ LDA WORK + 6 
240d : 85 3b __ STA ACCU + 0 
240f : 60 __ __ RTS
2410 : a9 00 __ LDA #$00
2412 : 85 3e __ STA ACCU + 3 
2414 : f0 d8 __ BEQ $23ee ; (crt_fmul + 113)
2416 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
2417 : 38 __ __ SEC
2418 : 6a __ __ ROR
2419 : 90 1e __ BCC $2439 ; (crt_fmul8 + 34)
241b : aa __ __ TAX
241c : 18 __ __ CLC
241d : 98 __ __ TYA
241e : 65 29 __ ADC WORK + 6 
2420 : 85 29 __ STA WORK + 6 
2422 : a5 2a __ LDA WORK + 7 
2424 : 65 3c __ ADC ACCU + 1 
2426 : 85 2a __ STA WORK + 7 
2428 : a5 2b __ LDA WORK + 8 
242a : 65 3d __ ADC ACCU + 2 
242c : 6a __ __ ROR
242d : 85 2b __ STA WORK + 8 
242f : 8a __ __ TXA
2430 : 66 2a __ ROR WORK + 7 
2432 : 66 29 __ ROR WORK + 6 
2434 : 4a __ __ LSR
2435 : f0 0d __ BEQ $2444 ; (crt_fmul8 + 45)
2437 : b0 e2 __ BCS $241b ; (crt_fmul8 + 4)
2439 : 66 2b __ ROR WORK + 8 
243b : 66 2a __ ROR WORK + 7 
243d : 66 29 __ ROR WORK + 6 
243f : 4a __ __ LSR
2440 : 90 f7 __ BCC $2439 ; (crt_fmul8 + 34)
2442 : d0 d7 __ BNE $241b ; (crt_fmul8 + 4)
2444 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
2445 : a5 3b __ LDA ACCU + 0 
2447 : 05 3c __ ORA ACCU + 1 
2449 : 05 3d __ ORA ACCU + 2 
244b : d0 03 __ BNE $2450 ; (crt_fdiv + 11)
244d : 85 3e __ STA ACCU + 3 
244f : 60 __ __ RTS
2450 : a5 3e __ LDA ACCU + 3 
2452 : 45 26 __ EOR WORK + 3 
2454 : 29 80 __ AND #$80
2456 : 85 3e __ STA ACCU + 3 
2458 : a5 28 __ LDA WORK + 5 
245a : f0 62 __ BEQ $24be ; (crt_fdiv + 121)
245c : a5 27 __ LDA WORK + 4 
245e : c9 ff __ CMP #$ff
2460 : f0 5c __ BEQ $24be ; (crt_fdiv + 121)
2462 : a9 00 __ LDA #$00
2464 : 85 29 __ STA WORK + 6 
2466 : 85 2a __ STA WORK + 7 
2468 : 85 2b __ STA WORK + 8 
246a : a2 18 __ LDX #$18
246c : a5 3b __ LDA ACCU + 0 
246e : c5 23 __ CMP WORK + 0 
2470 : a5 3c __ LDA ACCU + 1 
2472 : e5 24 __ SBC WORK + 1 
2474 : a5 3d __ LDA ACCU + 2 
2476 : e5 25 __ SBC WORK + 2 
2478 : 90 13 __ BCC $248d ; (crt_fdiv + 72)
247a : a5 3b __ LDA ACCU + 0 
247c : e5 23 __ SBC WORK + 0 
247e : 85 3b __ STA ACCU + 0 
2480 : a5 3c __ LDA ACCU + 1 
2482 : e5 24 __ SBC WORK + 1 
2484 : 85 3c __ STA ACCU + 1 
2486 : a5 3d __ LDA ACCU + 2 
2488 : e5 25 __ SBC WORK + 2 
248a : 85 3d __ STA ACCU + 2 
248c : 38 __ __ SEC
248d : 26 29 __ ROL WORK + 6 
248f : 26 2a __ ROL WORK + 7 
2491 : 26 2b __ ROL WORK + 8 
2493 : ca __ __ DEX
2494 : f0 0a __ BEQ $24a0 ; (crt_fdiv + 91)
2496 : 06 3b __ ASL ACCU + 0 
2498 : 26 3c __ ROL ACCU + 1 
249a : 26 3d __ ROL ACCU + 2 
249c : b0 dc __ BCS $247a ; (crt_fdiv + 53)
249e : 90 cc __ BCC $246c ; (crt_fdiv + 39)
24a0 : 38 __ __ SEC
24a1 : a5 2b __ LDA WORK + 8 
24a3 : 30 06 __ BMI $24ab ; (crt_fdiv + 102)
24a5 : 06 29 __ ASL WORK + 6 
24a7 : 26 2a __ ROL WORK + 7 
24a9 : 2a __ __ ROL
24aa : 18 __ __ CLC
24ab : 29 7f __ AND #$7f
24ad : 85 2b __ STA WORK + 8 
24af : a5 27 __ LDA WORK + 4 
24b1 : e5 28 __ SBC WORK + 5 
24b3 : 90 1a __ BCC $24cf ; (crt_fdiv + 138)
24b5 : 18 __ __ CLC
24b6 : 69 7f __ ADC #$7f
24b8 : b0 04 __ BCS $24be ; (crt_fdiv + 121)
24ba : c9 ff __ CMP #$ff
24bc : d0 15 __ BNE $24d3 ; (crt_fdiv + 142)
24be : a5 3e __ LDA ACCU + 3 
24c0 : 09 7f __ ORA #$7f
24c2 : 85 3e __ STA ACCU + 3 
24c4 : a9 80 __ LDA #$80
24c6 : 85 3d __ STA ACCU + 2 
24c8 : a9 00 __ LDA #$00
24ca : 85 3c __ STA ACCU + 1 
24cc : 85 3b __ STA ACCU + 0 
24ce : 60 __ __ RTS
24cf : 69 7f __ ADC #$7f
24d1 : 90 15 __ BCC $24e8 ; (crt_fdiv + 163)
24d3 : 4a __ __ LSR
24d4 : 05 3e __ ORA ACCU + 3 
24d6 : 85 3e __ STA ACCU + 3 
24d8 : a9 00 __ LDA #$00
24da : 6a __ __ ROR
24db : 05 2b __ ORA WORK + 8 
24dd : 85 3d __ STA ACCU + 2 
24df : a5 2a __ LDA WORK + 7 
24e1 : 85 3c __ STA ACCU + 1 
24e3 : a5 29 __ LDA WORK + 6 
24e5 : 85 3b __ STA ACCU + 0 
24e7 : 60 __ __ RTS
24e8 : a9 00 __ LDA #$00
24ea : 85 3e __ STA ACCU + 3 
24ec : 85 3d __ STA ACCU + 2 
24ee : 85 3c __ STA ACCU + 1 
24f0 : 85 3b __ STA ACCU + 0 
24f2 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
24f3 : 24 3c __ BIT ACCU + 1 
24f5 : 10 0d __ BPL $2504 ; (divs16 + 17)
24f7 : 20 11 25 JSR $2511 ; (negaccu + 0)
24fa : 24 24 __ BIT WORK + 1 
24fc : 10 0d __ BPL $250b ; (divs16 + 24)
24fe : 20 1f 25 JSR $251f ; (negtmp + 0)
2501 : 4c 2d 25 JMP $252d ; (divmod + 0)
2504 : 24 24 __ BIT WORK + 1 
2506 : 10 f9 __ BPL $2501 ; (divs16 + 14)
2508 : 20 1f 25 JSR $251f ; (negtmp + 0)
250b : 20 2d 25 JSR $252d ; (divmod + 0)
250e : 4c 11 25 JMP $2511 ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
2511 : 38 __ __ SEC
2512 : a9 00 __ LDA #$00
2514 : e5 3b __ SBC ACCU + 0 
2516 : 85 3b __ STA ACCU + 0 
2518 : a9 00 __ LDA #$00
251a : e5 3c __ SBC ACCU + 1 
251c : 85 3c __ STA ACCU + 1 
251e : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
251f : 38 __ __ SEC
2520 : a9 00 __ LDA #$00
2522 : e5 23 __ SBC WORK + 0 
2524 : 85 23 __ STA WORK + 0 
2526 : a9 00 __ LDA #$00
2528 : e5 24 __ SBC WORK + 1 
252a : 85 24 __ STA WORK + 1 
252c : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
252d : a5 3c __ LDA ACCU + 1 
252f : d0 31 __ BNE $2562 ; (divmod + 53)
2531 : a5 24 __ LDA WORK + 1 
2533 : d0 1e __ BNE $2553 ; (divmod + 38)
2535 : 85 26 __ STA WORK + 3 
2537 : a2 04 __ LDX #$04
2539 : 06 3b __ ASL ACCU + 0 
253b : 2a __ __ ROL
253c : c5 23 __ CMP WORK + 0 
253e : 90 02 __ BCC $2542 ; (divmod + 21)
2540 : e5 23 __ SBC WORK + 0 
2542 : 26 3b __ ROL ACCU + 0 
2544 : 2a __ __ ROL
2545 : c5 23 __ CMP WORK + 0 
2547 : 90 02 __ BCC $254b ; (divmod + 30)
2549 : e5 23 __ SBC WORK + 0 
254b : 26 3b __ ROL ACCU + 0 
254d : ca __ __ DEX
254e : d0 eb __ BNE $253b ; (divmod + 14)
2550 : 85 25 __ STA WORK + 2 
2552 : 60 __ __ RTS
2553 : a5 3b __ LDA ACCU + 0 
2555 : 85 25 __ STA WORK + 2 
2557 : a5 3c __ LDA ACCU + 1 
2559 : 85 26 __ STA WORK + 3 
255b : a9 00 __ LDA #$00
255d : 85 3b __ STA ACCU + 0 
255f : 85 3c __ STA ACCU + 1 
2561 : 60 __ __ RTS
2562 : a5 24 __ LDA WORK + 1 
2564 : d0 1f __ BNE $2585 ; (divmod + 88)
2566 : a5 23 __ LDA WORK + 0 
2568 : 30 1b __ BMI $2585 ; (divmod + 88)
256a : a9 00 __ LDA #$00
256c : 85 26 __ STA WORK + 3 
256e : a2 10 __ LDX #$10
2570 : 06 3b __ ASL ACCU + 0 
2572 : 26 3c __ ROL ACCU + 1 
2574 : 2a __ __ ROL
2575 : c5 23 __ CMP WORK + 0 
2577 : 90 02 __ BCC $257b ; (divmod + 78)
2579 : e5 23 __ SBC WORK + 0 
257b : 26 3b __ ROL ACCU + 0 
257d : 26 3c __ ROL ACCU + 1 
257f : ca __ __ DEX
2580 : d0 f2 __ BNE $2574 ; (divmod + 71)
2582 : 85 25 __ STA WORK + 2 
2584 : 60 __ __ RTS
2585 : a9 00 __ LDA #$00
2587 : 85 25 __ STA WORK + 2 
2589 : 85 26 __ STA WORK + 3 
258b : 84 22 __ STY $22 
258d : a0 10 __ LDY #$10
258f : 18 __ __ CLC
2590 : 26 3b __ ROL ACCU + 0 
2592 : 26 3c __ ROL ACCU + 1 
2594 : 26 25 __ ROL WORK + 2 
2596 : 26 26 __ ROL WORK + 3 
2598 : 38 __ __ SEC
2599 : a5 25 __ LDA WORK + 2 
259b : e5 23 __ SBC WORK + 0 
259d : aa __ __ TAX
259e : a5 26 __ LDA WORK + 3 
25a0 : e5 24 __ SBC WORK + 1 
25a2 : 90 04 __ BCC $25a8 ; (divmod + 123)
25a4 : 86 25 __ STX WORK + 2 
25a6 : 85 26 __ STA WORK + 3 
25a8 : 88 __ __ DEY
25a9 : d0 e5 __ BNE $2590 ; (divmod + 99)
25ab : 26 3b __ ROL ACCU + 0 
25ad : 26 3c __ ROL ACCU + 1 
25af : a4 22 __ LDY $22 
25b1 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
25b2 : 24 3c __ BIT ACCU + 1 
25b4 : 10 10 __ BPL $25c6 ; (mods16 + 20)
25b6 : 20 11 25 JSR $2511 ; (negaccu + 0)
25b9 : 24 24 __ BIT WORK + 1 
25bb : 10 03 __ BPL $25c0 ; (mods16 + 14)
25bd : 20 1f 25 JSR $251f ; (negtmp + 0)
25c0 : 20 2d 25 JSR $252d ; (divmod + 0)
25c3 : 4c d1 25 JMP $25d1 ; (negtmpb + 0)
25c6 : 24 24 __ BIT WORK + 1 
25c8 : 10 03 __ BPL $25cd ; (mods16 + 27)
25ca : 20 1f 25 JSR $251f ; (negtmp + 0)
25cd : 4c 2d 25 JMP $252d ; (divmod + 0)
25d0 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
25d1 : 38 __ __ SEC
25d2 : a9 00 __ LDA #$00
25d4 : e5 25 __ SBC WORK + 2 
25d6 : 85 25 __ STA WORK + 2 
25d8 : a9 00 __ LDA #$00
25da : e5 26 __ SBC WORK + 3 
25dc : 85 26 __ STA WORK + 3 
25de : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
25df : 20 6f 22 JSR $226f ; (freg + 36)
25e2 : a5 27 __ LDA WORK + 4 
25e4 : c9 7f __ CMP #$7f
25e6 : b0 07 __ BCS $25ef ; (f32_to_i16 + 16)
25e8 : a9 00 __ LDA #$00
25ea : 85 3b __ STA ACCU + 0 
25ec : 85 3c __ STA ACCU + 1 
25ee : 60 __ __ RTS
25ef : 38 __ __ SEC
25f0 : e9 8e __ SBC #$8e
25f2 : 90 16 __ BCC $260a ; (f32_to_i16 + 43)
25f4 : 24 3e __ BIT ACCU + 3 
25f6 : 30 09 __ BMI $2601 ; (f32_to_i16 + 34)
25f8 : a9 ff __ LDA #$ff
25fa : 85 3b __ STA ACCU + 0 
25fc : a9 7f __ LDA #$7f
25fe : 85 3c __ STA ACCU + 1 
2600 : 60 __ __ RTS
2601 : a9 00 __ LDA #$00
2603 : 85 3b __ STA ACCU + 0 
2605 : a9 80 __ LDA #$80
2607 : 85 3c __ STA ACCU + 1 
2609 : 60 __ __ RTS
260a : aa __ __ TAX
260b : 46 3d __ LSR ACCU + 2 
260d : 66 3c __ ROR ACCU + 1 
260f : e8 __ __ INX
2610 : d0 f9 __ BNE $260b ; (f32_to_i16 + 44)
2612 : 24 3e __ BIT ACCU + 3 
2614 : 10 0e __ BPL $2624 ; (f32_to_i16 + 69)
2616 : 38 __ __ SEC
2617 : a9 00 __ LDA #$00
2619 : e5 3c __ SBC ACCU + 1 
261b : 85 3b __ STA ACCU + 0 
261d : a9 00 __ LDA #$00
261f : e5 3d __ SBC ACCU + 2 
2621 : 85 3c __ STA ACCU + 1 
2623 : 60 __ __ RTS
2624 : a5 3c __ LDA ACCU + 1 
2626 : 85 3b __ STA ACCU + 0 
2628 : a5 3d __ LDA ACCU + 2 
262a : 85 3c __ STA ACCU + 1 
262c : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
262d : 24 3c __ BIT ACCU + 1 
262f : 30 03 __ BMI $2634 ; (sint16_to_float + 7)
2631 : 4c 4b 26 JMP $264b ; (uint16_to_float + 0)
2634 : 38 __ __ SEC
2635 : a9 00 __ LDA #$00
2637 : e5 3b __ SBC ACCU + 0 
2639 : 85 3b __ STA ACCU + 0 
263b : a9 00 __ LDA #$00
263d : e5 3c __ SBC ACCU + 1 
263f : 85 3c __ STA ACCU + 1 
2641 : 20 4b 26 JSR $264b ; (uint16_to_float + 0)
2644 : a5 3e __ LDA ACCU + 3 
2646 : 09 80 __ ORA #$80
2648 : 85 3e __ STA ACCU + 3 
264a : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
264b : a5 3b __ LDA ACCU + 0 
264d : 05 3c __ ORA ACCU + 1 
264f : d0 05 __ BNE $2656 ; (uint16_to_float + 11)
2651 : 85 3d __ STA ACCU + 2 
2653 : 85 3e __ STA ACCU + 3 
2655 : 60 __ __ RTS
2656 : a2 8e __ LDX #$8e
2658 : a5 3c __ LDA ACCU + 1 
265a : 30 06 __ BMI $2662 ; (uint16_to_float + 23)
265c : ca __ __ DEX
265d : 06 3b __ ASL ACCU + 0 
265f : 2a __ __ ROL
2660 : 10 fa __ BPL $265c ; (uint16_to_float + 17)
2662 : 29 7f __ AND #$7f
2664 : 85 3d __ STA ACCU + 2 
2666 : a5 3b __ LDA ACCU + 0 
2668 : 85 3c __ STA ACCU + 1 
266a : 8a __ __ TXA
266b : 4a __ __ LSR
266c : 85 3e __ STA ACCU + 3 
266e : a9 00 __ LDA #$00
2670 : 85 3b __ STA ACCU + 0 
2672 : 6a __ __ ROR
2673 : 05 3d __ ORA ACCU + 2 
2675 : 85 3d __ STA ACCU + 2 
2677 : 60 __ __ RTS
--------------------------------------------------------------------
bcexec: ; bcexec
2678 : 6c 3b 00 JMP ($003b)
--------------------------------------------------------------------
divmod32: ; divmod32
267b : 84 22 __ STY $22 
267d : a0 20 __ LDY #$20
267f : a9 00 __ LDA #$00
2681 : 85 27 __ STA WORK + 4 
2683 : 85 28 __ STA WORK + 5 
2685 : 85 29 __ STA WORK + 6 
2687 : 85 2a __ STA WORK + 7 
2689 : a5 25 __ LDA WORK + 2 
268b : 05 26 __ ORA WORK + 3 
268d : d0 78 __ BNE $2707 ; (divmod32 + 140)
268f : a5 24 __ LDA WORK + 1 
2691 : d0 27 __ BNE $26ba ; (divmod32 + 63)
2693 : 18 __ __ CLC
2694 : 26 3b __ ROL ACCU + 0 
2696 : 26 3c __ ROL ACCU + 1 
2698 : 26 3d __ ROL ACCU + 2 
269a : 26 3e __ ROL ACCU + 3 
269c : 2a __ __ ROL
269d : 90 05 __ BCC $26a4 ; (divmod32 + 41)
269f : e5 23 __ SBC WORK + 0 
26a1 : 38 __ __ SEC
26a2 : b0 06 __ BCS $26aa ; (divmod32 + 47)
26a4 : c5 23 __ CMP WORK + 0 
26a6 : 90 02 __ BCC $26aa ; (divmod32 + 47)
26a8 : e5 23 __ SBC WORK + 0 
26aa : 88 __ __ DEY
26ab : d0 e7 __ BNE $2694 ; (divmod32 + 25)
26ad : 85 27 __ STA WORK + 4 
26af : 26 3b __ ROL ACCU + 0 
26b1 : 26 3c __ ROL ACCU + 1 
26b3 : 26 3d __ ROL ACCU + 2 
26b5 : 26 3e __ ROL ACCU + 3 
26b7 : a4 22 __ LDY $22 
26b9 : 60 __ __ RTS
26ba : a5 3e __ LDA ACCU + 3 
26bc : d0 10 __ BNE $26ce ; (divmod32 + 83)
26be : a6 3d __ LDX ACCU + 2 
26c0 : 86 3e __ STX ACCU + 3 
26c2 : a6 3c __ LDX ACCU + 1 
26c4 : 86 3d __ STX ACCU + 2 
26c6 : a6 3b __ LDX ACCU + 0 
26c8 : 86 3c __ STX ACCU + 1 
26ca : 85 3b __ STA ACCU + 0 
26cc : a0 18 __ LDY #$18
26ce : 18 __ __ CLC
26cf : 26 3b __ ROL ACCU + 0 
26d1 : 26 3c __ ROL ACCU + 1 
26d3 : 26 3d __ ROL ACCU + 2 
26d5 : 26 3e __ ROL ACCU + 3 
26d7 : 26 27 __ ROL WORK + 4 
26d9 : 26 28 __ ROL WORK + 5 
26db : 90 0c __ BCC $26e9 ; (divmod32 + 110)
26dd : a5 27 __ LDA WORK + 4 
26df : e5 23 __ SBC WORK + 0 
26e1 : aa __ __ TAX
26e2 : a5 28 __ LDA WORK + 5 
26e4 : e5 24 __ SBC WORK + 1 
26e6 : 38 __ __ SEC
26e7 : b0 0c __ BCS $26f5 ; (divmod32 + 122)
26e9 : 38 __ __ SEC
26ea : a5 27 __ LDA WORK + 4 
26ec : e5 23 __ SBC WORK + 0 
26ee : aa __ __ TAX
26ef : a5 28 __ LDA WORK + 5 
26f1 : e5 24 __ SBC WORK + 1 
26f3 : 90 04 __ BCC $26f9 ; (divmod32 + 126)
26f5 : 86 27 __ STX WORK + 4 
26f7 : 85 28 __ STA WORK + 5 
26f9 : 88 __ __ DEY
26fa : d0 d3 __ BNE $26cf ; (divmod32 + 84)
26fc : 26 3b __ ROL ACCU + 0 
26fe : 26 3c __ ROL ACCU + 1 
2700 : 26 3d __ ROL ACCU + 2 
2702 : 26 3e __ ROL ACCU + 3 
2704 : a4 22 __ LDY $22 
2706 : 60 __ __ RTS
2707 : a0 10 __ LDY #$10
2709 : a5 3e __ LDA ACCU + 3 
270b : 85 28 __ STA WORK + 5 
270d : a5 3d __ LDA ACCU + 2 
270f : 85 27 __ STA WORK + 4 
2711 : a9 00 __ LDA #$00
2713 : 85 3d __ STA ACCU + 2 
2715 : 85 3e __ STA ACCU + 3 
2717 : 18 __ __ CLC
2718 : 26 3b __ ROL ACCU + 0 
271a : 26 3c __ ROL ACCU + 1 
271c : 26 27 __ ROL WORK + 4 
271e : 26 28 __ ROL WORK + 5 
2720 : 26 29 __ ROL WORK + 6 
2722 : 26 2a __ ROL WORK + 7 
2724 : a5 27 __ LDA WORK + 4 
2726 : c5 23 __ CMP WORK + 0 
2728 : a5 28 __ LDA WORK + 5 
272a : e5 24 __ SBC WORK + 1 
272c : a5 29 __ LDA WORK + 6 
272e : e5 25 __ SBC WORK + 2 
2730 : aa __ __ TAX
2731 : a5 2a __ LDA WORK + 7 
2733 : e5 26 __ SBC WORK + 3 
2735 : 90 11 __ BCC $2748 ; (divmod32 + 205)
2737 : 86 29 __ STX WORK + 6 
2739 : 85 2a __ STA WORK + 7 
273b : a5 27 __ LDA WORK + 4 
273d : e5 23 __ SBC WORK + 0 
273f : 85 27 __ STA WORK + 4 
2741 : a5 28 __ LDA WORK + 5 
2743 : e5 24 __ SBC WORK + 1 
2745 : 85 28 __ STA WORK + 5 
2747 : 38 __ __ SEC
2748 : 88 __ __ DEY
2749 : d0 cd __ BNE $2718 ; (divmod32 + 157)
274b : 26 3b __ ROL ACCU + 0 
274d : 26 3c __ ROL ACCU + 1 
274f : a4 22 __ LDY $22 
2751 : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
2752 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
2753 : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
fround5:
2754 : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
2764 : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
--------------------------------------------------------------------
tpow10:
2770 : __ __ __ BYT 00 00 80 3f 00 00 20 41 00 00 c8 42 00 00 7a 44 : ...?.. A...B..zD
2780 : __ __ __ BYT 00 40 1c 46 00 50 c3 47 00 24 74 49             : .@.F.P.G.$tI
--------------------------------------------------------------------
bitshift:
278c : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
279c : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
27ac : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
27bc : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
