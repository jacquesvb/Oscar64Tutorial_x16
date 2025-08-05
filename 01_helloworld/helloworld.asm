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
080e : 8e eb 1a STX $1aeb ; (spentry + 0)
0811 : a2 1b __ LDX #$1b
0813 : a0 1c __ LDY #$1c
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
082a : c0 1c __ CPY #$1c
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
088b : a9 da __ LDA #$da
088d : a0 02 __ LDY #$02
088f : 91 43 __ STA (SP + 0),y 
0891 : a9 15 __ LDA #$15
0893 : c8 __ __ INY
0894 : 91 43 __ STA (SP + 0),y 
0896 : 20 ab 08 JSR $08ab ; (printf.s0 + 0)
0899 : a9 00 __ LDA #$00
089b : 85 3b __ STA ACCU + 0 
089d : 85 3c __ STA ACCU + 1 
.s1001:
089f : 18 __ __ CLC
08a0 : a5 43 __ LDA SP + 0 
08a2 : 69 04 __ ADC #$04
08a4 : 85 43 __ STA SP + 0 
08a6 : 90 02 __ BCC $08aa ; (main.s1001 + 11)
08a8 : e6 44 __ INC SP + 1 
08aa : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
.s0:
08ab : a9 01 __ LDA #$01
08ad : 8d ff 9e STA $9eff ; (sstack + 7)
08b0 : a9 ac __ LDA #$ac
08b2 : 8d f9 9e STA $9ef9 ; (sstack + 1)
08b5 : a9 9e __ LDA #$9e
08b7 : 8d fa 9e STA $9efa ; (sstack + 2)
08ba : a0 02 __ LDY #$02
08bc : b1 43 __ LDA (SP + 0),y 
08be : 8d fb 9e STA $9efb ; (sstack + 3)
08c1 : c8 __ __ INY
08c2 : b1 43 __ LDA (SP + 0),y 
08c4 : 8d fc 9e STA $9efc ; (sstack + 4)
08c7 : 18 __ __ CLC
08c8 : a5 43 __ LDA SP + 0 
08ca : 69 04 __ ADC #$04
08cc : 8d fd 9e STA $9efd ; (sstack + 5)
08cf : a5 44 __ LDA SP + 1 
08d1 : 69 00 __ ADC #$00
08d3 : 8d fe 9e STA $9efe ; (sstack + 6)
08d6 : 4c d9 08 JMP $08d9 ; (sformat.s0 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
.s0:
08d9 : ad fb 9e LDA $9efb ; (sstack + 3)
08dc : 85 5f __ STA T3 + 0 
08de : a9 00 __ LDA #$00
08e0 : 85 5d __ STA T2 + 0 
08e2 : ad fc 9e LDA $9efc ; (sstack + 4)
08e5 : 85 60 __ STA T3 + 1 
08e7 : ad f9 9e LDA $9ef9 ; (sstack + 1)
08ea : 85 61 __ STA T4 + 0 
08ec : ad fa 9e LDA $9efa ; (sstack + 2)
08ef : 85 62 __ STA T4 + 1 
.l1:
08f1 : a0 00 __ LDY #$00
08f3 : b1 5f __ LDA (T3 + 0),y 
08f5 : d0 2c __ BNE $0923 ; (sformat.s2 + 0)
.s3:
08f7 : a4 5d __ LDY T2 + 0 
08f9 : 91 61 __ STA (T4 + 0),y 
08fb : 98 __ __ TYA
08fc : f0 1e __ BEQ $091c ; (sformat.s1007 + 0)
.s92:
08fe : ad ff 9e LDA $9eff ; (sstack + 7)
0901 : d0 0e __ BNE $0911 ; (sformat.s94 + 0)
.s95:
0903 : 98 __ __ TYA
0904 : 18 __ __ CLC
0905 : 65 61 __ ADC T4 + 0 
0907 : aa __ __ TAX
0908 : a5 62 __ LDA T4 + 1 
090a : 69 00 __ ADC #$00
.s1001:
090c : 86 3b __ STX ACCU + 0 ; (buff + 1)
090e : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0910 : 60 __ __ RTS
.s94:
0911 : a5 61 __ LDA T4 + 0 
0913 : 85 2e __ STA P1 
0915 : a5 62 __ LDA T4 + 1 
0917 : 85 2f __ STA P2 
0919 : 20 37 0d JSR $0d37 ; (puts.l1 + 0)
.s1007:
091c : a5 62 __ LDA T4 + 1 
091e : a6 61 __ LDX T4 + 0 
0920 : 4c 0c 09 JMP $090c ; (sformat.s1001 + 0)
.s2:
0923 : c9 25 __ CMP #$25
0925 : f0 3e __ BEQ $0965 ; (sformat.s4 + 0)
.s5:
0927 : a4 5d __ LDY T2 + 0 
0929 : 91 61 __ STA (T4 + 0),y 
092b : e6 5f __ INC T3 + 0 
092d : d0 02 __ BNE $0931 ; (sformat.s1040 + 0)
.s1039:
092f : e6 60 __ INC T3 + 1 
.s1040:
0931 : c8 __ __ INY
0932 : 84 5d __ STY T2 + 0 
0934 : 98 __ __ TYA
0935 : c0 28 __ CPY #$28
0937 : 90 b8 __ BCC $08f1 ; (sformat.l1 + 0)
.s89:
0939 : 85 47 __ STA T0 + 0 
093b : a9 00 __ LDA #$00
093d : 85 5d __ STA T2 + 0 
093f : ad ff 9e LDA $9eff ; (sstack + 7)
0942 : f0 14 __ BEQ $0958 ; (sformat.s91 + 0)
.s90:
0944 : a5 61 __ LDA T4 + 0 
0946 : 85 2e __ STA P1 
0948 : a5 62 __ LDA T4 + 1 
094a : 85 2f __ STA P2 
094c : a9 00 __ LDA #$00
094e : a4 47 __ LDY T0 + 0 
0950 : 91 2e __ STA (P1),y 
0952 : 20 37 0d JSR $0d37 ; (puts.l1 + 0)
0955 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s91:
0958 : 18 __ __ CLC
0959 : a5 61 __ LDA T4 + 0 
095b : 65 47 __ ADC T0 + 0 
095d : 85 61 __ STA T4 + 0 
095f : 90 90 __ BCC $08f1 ; (sformat.l1 + 0)
.s1042:
0961 : e6 62 __ INC T4 + 1 
0963 : b0 8c __ BCS $08f1 ; (sformat.l1 + 0)
.s4:
0965 : a5 5d __ LDA T2 + 0 
0967 : f0 27 __ BEQ $0990 ; (sformat.s7 + 0)
.s6:
0969 : 84 5d __ STY T2 + 0 
096b : 85 47 __ STA T0 + 0 
096d : ad ff 9e LDA $9eff ; (sstack + 7)
0970 : f0 13 __ BEQ $0985 ; (sformat.s9 + 0)
.s8:
0972 : a5 61 __ LDA T4 + 0 
0974 : 85 2e __ STA P1 
0976 : a5 62 __ LDA T4 + 1 
0978 : 85 2f __ STA P2 
097a : 98 __ __ TYA
097b : a4 47 __ LDY T0 + 0 
097d : 91 2e __ STA (P1),y 
097f : 20 37 0d JSR $0d37 ; (puts.l1 + 0)
0982 : 4c 90 09 JMP $0990 ; (sformat.s7 + 0)
.s9:
0985 : 18 __ __ CLC
0986 : a5 61 __ LDA T4 + 0 
0988 : 65 47 __ ADC T0 + 0 
098a : 85 61 __ STA T4 + 0 
098c : 90 02 __ BCC $0990 ; (sformat.s7 + 0)
.s1037:
098e : e6 62 __ INC T4 + 1 
.s7:
0990 : a9 00 __ LDA #$00
0992 : 8d e3 9e STA $9ee3 ; (si + 5)
0995 : 8d e4 9e STA $9ee4 ; (si + 6)
0998 : 8d e5 9e STA $9ee5 ; (si + 7)
099b : 8d e6 9e STA $9ee6 ; (si + 8)
099e : a9 0a __ LDA #$0a
09a0 : 8d e2 9e STA $9ee2 ; (si + 4)
09a3 : a0 01 __ LDY #$01
09a5 : b1 5f __ LDA (T3 + 0),y 
09a7 : a2 20 __ LDX #$20
09a9 : 8e de 9e STX $9ede ; (si + 0)
09ac : a2 00 __ LDX #$00
09ae : 8e df 9e STX $9edf ; (si + 1)
09b1 : ca __ __ DEX
09b2 : 8e e0 9e STX $9ee0 ; (si + 2)
09b5 : aa __ __ TAX
09b6 : a9 02 __ LDA #$02
09b8 : d0 07 __ BNE $09c1 ; (sformat.l10 + 0)
.s392:
09ba : a0 00 __ LDY #$00
09bc : b1 5f __ LDA (T3 + 0),y 
09be : aa __ __ TAX
09bf : a9 01 __ LDA #$01
.l10:
09c1 : 18 __ __ CLC
09c2 : 65 5f __ ADC T3 + 0 
09c4 : 85 5f __ STA T3 + 0 
09c6 : 90 02 __ BCC $09ca ; (sformat.s1026 + 0)
.s1025:
09c8 : e6 60 __ INC T3 + 1 
.s1026:
09ca : 8a __ __ TXA
09cb : e0 2b __ CPX #$2b
09cd : d0 07 __ BNE $09d6 ; (sformat.s13 + 0)
.s12:
09cf : a9 01 __ LDA #$01
09d1 : 8d e4 9e STA $9ee4 ; (si + 6)
09d4 : d0 e4 __ BNE $09ba ; (sformat.s392 + 0)
.s13:
09d6 : c9 30 __ CMP #$30
09d8 : d0 06 __ BNE $09e0 ; (sformat.s15 + 0)
.s14:
09da : 8d de 9e STA $9ede ; (si + 0)
09dd : 4c ba 09 JMP $09ba ; (sformat.s392 + 0)
.s15:
09e0 : c9 23 __ CMP #$23
09e2 : d0 07 __ BNE $09eb ; (sformat.s17 + 0)
.s16:
09e4 : a9 01 __ LDA #$01
09e6 : 8d e6 9e STA $9ee6 ; (si + 8)
09e9 : d0 cf __ BNE $09ba ; (sformat.s392 + 0)
.s17:
09eb : c9 2d __ CMP #$2d
09ed : d0 07 __ BNE $09f6 ; (sformat.s11 + 0)
.s18:
09ef : a9 01 __ LDA #$01
09f1 : 8d e5 9e STA $9ee5 ; (si + 7)
09f4 : d0 c4 __ BNE $09ba ; (sformat.s392 + 0)
.s11:
09f6 : 85 63 __ STA T5 + 0 
09f8 : c9 30 __ CMP #$30
09fa : 90 3c __ BCC $0a38 ; (sformat.s20 + 0)
.s21:
09fc : c9 3a __ CMP #$3a
09fe : b0 38 __ BCS $0a38 ; (sformat.s20 + 0)
.s19:
0a00 : a9 00 __ LDA #$00
0a02 : 85 5b __ STA T1 + 0 
.l23:
0a04 : a5 5b __ LDA T1 + 0 
0a06 : 0a __ __ ASL
0a07 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a09 : a9 00 __ LDA #$00
0a0b : 2a __ __ ROL
0a0c : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a0e : 2a __ __ ROL
0a0f : aa __ __ TAX
0a10 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a12 : 65 5b __ ADC T1 + 0 
0a14 : 0a __ __ ASL
0a15 : 18 __ __ CLC
0a16 : 65 63 __ ADC T5 + 0 
0a18 : 38 __ __ SEC
0a19 : e9 30 __ SBC #$30
0a1b : 85 5b __ STA T1 + 0 
0a1d : a0 00 __ LDY #$00
0a1f : b1 5f __ LDA (T3 + 0),y 
0a21 : 85 63 __ STA T5 + 0 
0a23 : e6 5f __ INC T3 + 0 
0a25 : d0 02 __ BNE $0a29 ; (sformat.s1036 + 0)
.s1035:
0a27 : e6 60 __ INC T3 + 1 
.s1036:
0a29 : c9 30 __ CMP #$30
0a2b : 90 04 __ BCC $0a31 ; (sformat.s1023 + 0)
.s25:
0a2d : c9 3a __ CMP #$3a
0a2f : 90 d3 __ BCC $0a04 ; (sformat.l23 + 0)
.s1023:
0a31 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0a33 : a6 5b __ LDX T1 + 0 
0a35 : 8e df 9e STX $9edf ; (si + 1)
.s20:
0a38 : c9 2e __ CMP #$2e
0a3a : d0 3b __ BNE $0a77 ; (sformat.s27 + 0)
.s26:
0a3c : a9 00 __ LDA #$00
0a3e : a6 3c __ LDX ACCU + 1 ; (fmt + 0)
0a40 : 4c 5a 0a JMP $0a5a ; (sformat.l366 + 0)
.s29:
0a43 : a5 47 __ LDA T0 + 0 
0a45 : 0a __ __ ASL
0a46 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a48 : 98 __ __ TYA
0a49 : 2a __ __ ROL
0a4a : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a4c : 2a __ __ ROL
0a4d : aa __ __ TAX
0a4e : 18 __ __ CLC
0a4f : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a51 : 65 47 __ ADC T0 + 0 
0a53 : 0a __ __ ASL
0a54 : 18 __ __ CLC
0a55 : 65 63 __ ADC T5 + 0 
0a57 : 38 __ __ SEC
0a58 : e9 30 __ SBC #$30
.l366:
0a5a : 85 47 __ STA T0 + 0 
0a5c : a0 00 __ LDY #$00
0a5e : b1 5f __ LDA (T3 + 0),y 
0a60 : 85 63 __ STA T5 + 0 
0a62 : e6 5f __ INC T3 + 0 
0a64 : d0 02 __ BNE $0a68 ; (sformat.s1028 + 0)
.s1027:
0a66 : e6 60 __ INC T3 + 1 
.s1028:
0a68 : c9 30 __ CMP #$30
0a6a : 90 04 __ BCC $0a70 ; (sformat.s1021 + 0)
.s31:
0a6c : c9 3a __ CMP #$3a
0a6e : 90 d3 __ BCC $0a43 ; (sformat.s29 + 0)
.s1021:
0a70 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0a72 : a6 47 __ LDX T0 + 0 
0a74 : 8e e0 9e STX $9ee0 ; (si + 2)
.s27:
0a77 : c9 64 __ CMP #$64
0a79 : f0 0c __ BEQ $0a87 ; (sformat.s32 + 0)
.s36:
0a7b : c9 44 __ CMP #$44
0a7d : f0 08 __ BEQ $0a87 ; (sformat.s32 + 0)
.s35:
0a7f : c9 69 __ CMP #$69
0a81 : f0 04 __ BEQ $0a87 ; (sformat.s32 + 0)
.s34:
0a83 : c9 49 __ CMP #$49
0a85 : d0 07 __ BNE $0a8e ; (sformat.s33 + 0)
.s32:
0a87 : a9 01 __ LDA #$01
.s1005:
0a89 : 85 33 __ STA P6 
0a8b : 4c fd 0c JMP $0cfd ; (sformat.s389 + 0)
.s33:
0a8e : c9 75 __ CMP #$75
0a90 : f0 04 __ BEQ $0a96 ; (sformat.s37 + 0)
.s39:
0a92 : c9 55 __ CMP #$55
0a94 : d0 04 __ BNE $0a9a ; (sformat.s38 + 0)
.s37:
0a96 : a9 00 __ LDA #$00
0a98 : f0 ef __ BEQ $0a89 ; (sformat.s1005 + 0)
.s38:
0a9a : c9 78 __ CMP #$78
0a9c : f0 04 __ BEQ $0aa2 ; (sformat.s40 + 0)
.s43:
0a9e : c9 58 __ CMP #$58
0aa0 : d0 18 __ BNE $0aba ; (sformat.s41 + 0)
.s40:
0aa2 : a9 00 __ LDA #$00
0aa4 : 8d e3 9e STA $9ee3 ; (si + 5)
0aa7 : 85 33 __ STA P6 
0aa9 : a9 10 __ LDA #$10
0aab : 8d e2 9e STA $9ee2 ; (si + 4)
0aae : a5 63 __ LDA T5 + 0 
0ab0 : 29 e0 __ AND #$e0
0ab2 : 09 01 __ ORA #$01
0ab4 : 8d e1 9e STA $9ee1 ; (si + 3)
0ab7 : 4c fd 0c JMP $0cfd ; (sformat.s389 + 0)
.s41:
0aba : c9 6c __ CMP #$6c
0abc : d0 03 __ BNE $0ac1 ; (sformat.s46 + 0)
0abe : 4c 63 0c JMP $0c63 ; (sformat.s44 + 0)
.s46:
0ac1 : c9 4c __ CMP #$4c
0ac3 : f0 f9 __ BEQ $0abe ; (sformat.s41 + 4)
.s45:
0ac5 : 85 5b __ STA T1 + 0 
0ac7 : a2 00 __ LDX #$00
0ac9 : 86 5c __ STX T1 + 1 
0acb : c9 66 __ CMP #$66
0acd : d0 03 __ BNE $0ad2 ; (sformat.s67 + 0)
0acf : 4c f6 0b JMP $0bf6 ; (sformat.s58 + 0)
.s67:
0ad2 : c9 67 __ CMP #$67
0ad4 : f0 f9 __ BEQ $0acf ; (sformat.s45 + 10)
.s66:
0ad6 : c9 65 __ CMP #$65
0ad8 : f0 f5 __ BEQ $0acf ; (sformat.s45 + 10)
.s65:
0ada : c9 46 __ CMP #$46
0adc : f0 f1 __ BEQ $0acf ; (sformat.s45 + 10)
.s64:
0ade : c9 47 __ CMP #$47
0ae0 : f0 ed __ BEQ $0acf ; (sformat.s45 + 10)
.s63:
0ae2 : c9 45 __ CMP #$45
0ae4 : f0 e9 __ BEQ $0acf ; (sformat.s45 + 10)
.s59:
0ae6 : c9 73 __ CMP #$73
0ae8 : f0 3e __ BEQ $0b28 ; (sformat.s68 + 0)
.s70:
0aea : c9 53 __ CMP #$53
0aec : f0 3a __ BEQ $0b28 ; (sformat.s68 + 0)
.s69:
0aee : c9 63 __ CMP #$63
0af0 : f0 15 __ BEQ $0b07 ; (sformat.s85 + 0)
.s87:
0af2 : c9 43 __ CMP #$43
0af4 : f0 11 __ BEQ $0b07 ; (sformat.s85 + 0)
.s86:
0af6 : aa __ __ TAX
0af7 : d0 03 __ BNE $0afc ; (sformat.s88 + 0)
0af9 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s88:
0afc : a0 00 __ LDY #$00
0afe : 91 61 __ STA (T4 + 0),y 
.s391:
0b00 : a9 01 __ LDA #$01
.s1008:
0b02 : 85 5d __ STA T2 + 0 
0b04 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s85:
0b07 : ad fd 9e LDA $9efd ; (sstack + 5)
0b0a : 85 47 __ STA T0 + 0 
0b0c : ad fe 9e LDA $9efe ; (sstack + 6)
0b0f : 85 48 __ STA T0 + 1 
0b11 : a0 00 __ LDY #$00
0b13 : b1 47 __ LDA (T0 + 0),y 
0b15 : 91 61 __ STA (T4 + 0),y 
0b17 : a5 47 __ LDA T0 + 0 
0b19 : 69 01 __ ADC #$01
0b1b : 8d fd 9e STA $9efd ; (sstack + 5)
0b1e : a5 48 __ LDA T0 + 1 
0b20 : 69 00 __ ADC #$00
0b22 : 8d fe 9e STA $9efe ; (sstack + 6)
0b25 : 4c 00 0b JMP $0b00 ; (sformat.s391 + 0)
.s68:
0b28 : ad fd 9e LDA $9efd ; (sstack + 5)
0b2b : 85 47 __ STA T0 + 0 
0b2d : 69 01 __ ADC #$01
0b2f : 8d fd 9e STA $9efd ; (sstack + 5)
0b32 : ad fe 9e LDA $9efe ; (sstack + 6)
0b35 : 85 48 __ STA T0 + 1 
0b37 : 69 00 __ ADC #$00
0b39 : 8d fe 9e STA $9efe ; (sstack + 6)
0b3c : a0 00 __ LDY #$00
0b3e : 84 65 __ STY T7 + 0 
0b40 : b1 47 __ LDA (T0 + 0),y 
0b42 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0b44 : 85 5b __ STA T1 + 0 
0b46 : c8 __ __ INY
0b47 : b1 47 __ LDA (T0 + 0),y 
0b49 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0b4b : 85 5c __ STA T1 + 1 
0b4d : ad df 9e LDA $9edf ; (si + 1)
0b50 : f0 0c __ BEQ $0b5e ; (sformat.s71 + 0)
.s1017:
0b52 : 88 __ __ DEY
0b53 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0b55 : f0 05 __ BEQ $0b5c ; (sformat.s1018 + 0)
.l73:
0b57 : c8 __ __ INY
0b58 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0b5a : d0 fb __ BNE $0b57 ; (sformat.l73 + 0)
.s1018:
0b5c : 84 65 __ STY T7 + 0 
.s71:
0b5e : ad e5 9e LDA $9ee5 ; (si + 7)
0b61 : 85 4b __ STA T6 + 0 
0b63 : d0 19 __ BNE $0b7e ; (sformat.s74 + 0)
.s1015:
0b65 : a6 65 __ LDX T7 + 0 
0b67 : ec df 9e CPX $9edf ; (si + 1)
0b6a : a0 00 __ LDY #$00
0b6c : b0 0c __ BCS $0b7a ; (sformat.s1016 + 0)
.l76:
0b6e : ad de 9e LDA $9ede ; (si + 0)
0b71 : 91 61 __ STA (T4 + 0),y 
0b73 : c8 __ __ INY
0b74 : e8 __ __ INX
0b75 : ec df 9e CPX $9edf ; (si + 1)
0b78 : 90 f4 __ BCC $0b6e ; (sformat.l76 + 0)
.s1016:
0b7a : 86 65 __ STX T7 + 0 
0b7c : 84 5d __ STY T2 + 0 
.s74:
0b7e : ac ff 9e LDY $9eff ; (sstack + 7)
0b81 : d0 4a __ BNE $0bcd ; (sformat.s77 + 0)
.s125:
0b83 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0b85 : f0 23 __ BEQ $0baa ; (sformat.s78 + 0)
.s182:
0b87 : 18 __ __ CLC
0b88 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0b8a : 69 01 __ ADC #$01
0b8c : 85 47 __ STA T0 + 0 
0b8e : a5 3c __ LDA ACCU + 1 ; (fmt + 0)
0b90 : 69 00 __ ADC #$00
0b92 : 85 48 __ STA T0 + 1 
0b94 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
.l1002:
0b96 : a4 5d __ LDY T2 + 0 
0b98 : 91 61 __ STA (T4 + 0),y 
0b9a : e6 5d __ INC T2 + 0 
0b9c : a0 00 __ LDY #$00
0b9e : b1 47 __ LDA (T0 + 0),y 
0ba0 : a8 __ __ TAY
0ba1 : e6 47 __ INC T0 + 0 
0ba3 : d0 02 __ BNE $0ba7 ; (sformat.s1034 + 0)
.s1033:
0ba5 : e6 48 __ INC T0 + 1 
.s1034:
0ba7 : 98 __ __ TYA
0ba8 : d0 ec __ BNE $0b96 ; (sformat.l1002 + 0)
.s78:
0baa : a5 4b __ LDA T6 + 0 
0bac : d0 03 __ BNE $0bb1 ; (sformat.s1012 + 0)
0bae : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s1012:
0bb1 : a6 65 __ LDX T7 + 0 
0bb3 : ec df 9e CPX $9edf ; (si + 1)
0bb6 : a4 5d __ LDY T2 + 0 
0bb8 : b0 0c __ BCS $0bc6 ; (sformat.s1013 + 0)
.l84:
0bba : ad de 9e LDA $9ede ; (si + 0)
0bbd : 91 61 __ STA (T4 + 0),y 
0bbf : c8 __ __ INY
0bc0 : e8 __ __ INX
0bc1 : ec df 9e CPX $9edf ; (si + 1)
0bc4 : 90 f4 __ BCC $0bba ; (sformat.l84 + 0)
.s1013:
0bc6 : 86 65 __ STX T7 + 0 
0bc8 : 84 5d __ STY T2 + 0 
0bca : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s77:
0bcd : a5 5d __ LDA T2 + 0 
0bcf : f0 12 __ BEQ $0be3 ; (sformat.s378 + 0)
.s79:
0bd1 : a6 61 __ LDX T4 + 0 
0bd3 : 86 2e __ STX P1 
0bd5 : a6 62 __ LDX T4 + 1 
0bd7 : 86 2f __ STX P2 
0bd9 : a8 __ __ TAY
0bda : a9 00 __ LDA #$00
0bdc : 85 5d __ STA T2 + 0 
0bde : 91 61 __ STA (T4 + 0),y 
0be0 : 20 37 0d JSR $0d37 ; (puts.l1 + 0)
.s378:
0be3 : a5 5b __ LDA T1 + 0 
0be5 : 85 2e __ STA P1 
0be7 : a5 5c __ LDA T1 + 1 
0be9 : 85 2f __ STA P2 
0beb : 20 37 0d JSR $0d37 ; (puts.l1 + 0)
0bee : ad e5 9e LDA $9ee5 ; (si + 7)
0bf1 : d0 be __ BNE $0bb1 ; (sformat.s1012 + 0)
0bf3 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s58:
0bf6 : a5 61 __ LDA T4 + 0 
0bf8 : 85 33 __ STA P6 
0bfa : a5 62 __ LDA T4 + 1 
0bfc : 85 34 __ STA P7 
0bfe : a5 63 __ LDA T5 + 0 
0c00 : 29 e0 __ AND #$e0
0c02 : 09 01 __ ORA #$01
0c04 : 85 5d __ STA T2 + 0 
0c06 : 8d e1 9e STA $9ee1 ; (si + 3)
0c09 : ad fd 9e LDA $9efd ; (sstack + 5)
0c0c : 85 63 __ STA T5 + 0 
0c0e : a9 de __ LDA #$de
0c10 : 85 31 __ STA P4 
0c12 : a9 9e __ LDA #$9e
0c14 : 85 32 __ STA P5 
0c16 : ad fe 9e LDA $9efe ; (sstack + 6)
0c19 : 85 64 __ STA T5 + 1 
0c1b : a0 00 __ LDY #$00
0c1d : 84 5e __ STY T2 + 1 
0c1f : b1 63 __ LDA (T5 + 0),y 
0c21 : 85 35 __ STA P8 
0c23 : c8 __ __ INY
0c24 : b1 63 __ LDA (T5 + 0),y 
0c26 : 85 36 __ STA P9 
0c28 : c8 __ __ INY
0c29 : b1 63 __ LDA (T5 + 0),y 
0c2b : 85 37 __ STA P10 
0c2d : c8 __ __ INY
0c2e : b1 63 __ LDA (T5 + 0),y 
0c30 : 85 38 __ STA P11 
0c32 : a5 5b __ LDA T1 + 0 
0c34 : e5 5d __ SBC T2 + 0 
0c36 : aa __ __ TAX
0c37 : a9 00 __ LDA #$00
0c39 : e9 00 __ SBC #$00
0c3b : a8 __ __ TAY
0c3c : 8a __ __ TXA
0c3d : 18 __ __ CLC
0c3e : 69 61 __ ADC #$61
0c40 : 85 47 __ STA T0 + 0 
0c42 : 8d f8 9e STA $9ef8 ; (sstack + 0)
0c45 : 90 01 __ BCC $0c48 ; (sformat.s1032 + 0)
.s1031:
0c47 : c8 __ __ INY
.s1032:
0c48 : 84 48 __ STY T0 + 1 
0c4a : 20 85 10 JSR $1085 ; (nformf.s0 + 0)
0c4d : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0c4f : 85 5d __ STA T2 + 0 
0c51 : 18 __ __ CLC
0c52 : a5 63 __ LDA T5 + 0 
0c54 : 69 04 __ ADC #$04
0c56 : 8d fd 9e STA $9efd ; (sstack + 5)
0c59 : a5 64 __ LDA T5 + 1 
0c5b : 69 00 __ ADC #$00
0c5d : 8d fe 9e STA $9efe ; (sstack + 6)
0c60 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s44:
0c63 : ad fd 9e LDA $9efd ; (sstack + 5)
0c66 : 85 47 __ STA T0 + 0 
0c68 : 69 03 __ ADC #$03
0c6a : 8d fd 9e STA $9efd ; (sstack + 5)
0c6d : ad fe 9e LDA $9efe ; (sstack + 6)
0c70 : 85 48 __ STA T0 + 1 
0c72 : 69 00 __ ADC #$00
0c74 : 8d fe 9e STA $9efe ; (sstack + 6)
0c77 : a0 00 __ LDY #$00
0c79 : b1 5f __ LDA (T3 + 0),y 
0c7b : aa __ __ TAX
0c7c : e6 5f __ INC T3 + 0 
0c7e : d0 02 __ BNE $0c82 ; (sformat.s1030 + 0)
.s1029:
0c80 : e6 60 __ INC T3 + 1 
.s1030:
0c82 : b1 47 __ LDA (T0 + 0),y 
0c84 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0c86 : 85 31 __ STA P4 
0c88 : a0 01 __ LDY #$01
0c8a : b1 47 __ LDA (T0 + 0),y 
0c8c : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0c8e : 85 32 __ STA P5 
0c90 : c8 __ __ INY
0c91 : b1 47 __ LDA (T0 + 0),y 
0c93 : 85 3d __ STA ACCU + 2 ; (fmt + 1)
0c95 : 85 33 __ STA P6 
0c97 : 85 49 __ STA T0 + 2 
0c99 : c8 __ __ INY
0c9a : b1 47 __ LDA (T0 + 0),y 
0c9c : 85 3e __ STA ACCU + 3 ; (fps + 0)
0c9e : 85 34 __ STA P7 
0ca0 : 85 4a __ STA T0 + 3 
0ca2 : 8a __ __ TXA
0ca3 : e0 64 __ CPX #$64
0ca5 : f0 0c __ BEQ $0cb3 ; (sformat.s47 + 0)
.s51:
0ca7 : c9 44 __ CMP #$44
0ca9 : f0 08 __ BEQ $0cb3 ; (sformat.s47 + 0)
.s50:
0cab : c9 69 __ CMP #$69
0cad : f0 04 __ BEQ $0cb3 ; (sformat.s47 + 0)
.s49:
0caf : c9 49 __ CMP #$49
0cb1 : d0 1c __ BNE $0ccf ; (sformat.s48 + 0)
.s47:
0cb3 : a9 01 __ LDA #$01
.s1006:
0cb5 : 85 35 __ STA P8 
.s390:
0cb7 : a5 61 __ LDA T4 + 0 
0cb9 : 85 2f __ STA P2 
0cbb : a5 62 __ LDA T4 + 1 
0cbd : 85 30 __ STA P3 
0cbf : a9 de __ LDA #$de
0cc1 : 85 2d __ STA P0 
0cc3 : a9 9e __ LDA #$9e
0cc5 : 85 2e __ STA P1 
0cc7 : 20 fe 0e JSR $0efe ; (nforml.s0 + 0)
.s1009:
0cca : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0ccc : 4c 02 0b JMP $0b02 ; (sformat.s1008 + 0)
.s48:
0ccf : c9 75 __ CMP #$75
0cd1 : f0 04 __ BEQ $0cd7 ; (sformat.s52 + 0)
.s54:
0cd3 : c9 55 __ CMP #$55
0cd5 : d0 04 __ BNE $0cdb ; (sformat.s53 + 0)
.s52:
0cd7 : a9 00 __ LDA #$00
0cd9 : f0 da __ BEQ $0cb5 ; (sformat.s1006 + 0)
.s53:
0cdb : c9 78 __ CMP #$78
0cdd : f0 07 __ BEQ $0ce6 ; (sformat.s55 + 0)
.s57:
0cdf : c9 58 __ CMP #$58
0ce1 : f0 03 __ BEQ $0ce6 ; (sformat.s55 + 0)
0ce3 : 4c f1 08 JMP $08f1 ; (sformat.l1 + 0)
.s55:
0ce6 : a9 10 __ LDA #$10
0ce8 : 8d e2 9e STA $9ee2 ; (si + 4)
0ceb : a9 00 __ LDA #$00
0ced : 8d e3 9e STA $9ee3 ; (si + 5)
0cf0 : 85 35 __ STA P8 
0cf2 : 8a __ __ TXA
0cf3 : 29 e0 __ AND #$e0
0cf5 : 09 01 __ ORA #$01
0cf7 : 8d e1 9e STA $9ee1 ; (si + 3)
0cfa : 4c b7 0c JMP $0cb7 ; (sformat.s390 + 0)
.s389:
0cfd : a5 61 __ LDA T4 + 0 
0cff : 85 2f __ STA P2 
0d01 : a5 62 __ LDA T4 + 1 
0d03 : 85 30 __ STA P3 
0d05 : ad fd 9e LDA $9efd ; (sstack + 5)
0d08 : 85 47 __ STA T0 + 0 
0d0a : ad fe 9e LDA $9efe ; (sstack + 6)
0d0d : 85 48 __ STA T0 + 1 
0d0f : a0 00 __ LDY #$00
0d11 : b1 47 __ LDA (T0 + 0),y 
0d13 : 85 31 __ STA P4 
0d15 : c8 __ __ INY
0d16 : b1 47 __ LDA (T0 + 0),y 
0d18 : 85 32 __ STA P5 
0d1a : 18 __ __ CLC
0d1b : a5 47 __ LDA T0 + 0 
0d1d : 69 02 __ ADC #$02
0d1f : 8d fd 9e STA $9efd ; (sstack + 5)
0d22 : a5 48 __ LDA T0 + 1 
0d24 : 69 00 __ ADC #$00
0d26 : 8d fe 9e STA $9efe ; (sstack + 6)
0d29 : a9 de __ LDA #$de
0d2b : 85 2d __ STA P0 
0d2d : a9 9e __ LDA #$9e
0d2f : 85 2e __ STA P1 
0d31 : 20 af 0d JSR $0daf ; (nformi.s0 + 0)
0d34 : 4c ca 0c JMP $0cca ; (sformat.s1009 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
.l1:
0d37 : a0 00 __ LDY #$00
0d39 : b1 2e __ LDA (P1),y ; (str + 0)
0d3b : a8 __ __ TAY
0d3c : e6 2e __ INC P1 ; (str + 0)
0d3e : d0 02 __ BNE $0d42 ; (puts.s1003 + 0)
.s1002:
0d40 : e6 2f __ INC P2 ; (str + 1)
.s1003:
0d42 : 98 __ __ TYA
0d43 : f0 06 __ BEQ $0d4b ; (puts.s1001 + 0)
.s2:
0d45 : 20 4c 0d JSR $0d4c ; (putpch.s0 + 0)
0d48 : 4c 37 0d JMP $0d37 ; (puts.l1 + 0)
.s1001:
0d4b : 60 __ __ RTS
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
.s0:
0d4c : 85 2d __ STA P0 ; (c + 0)
0d4e : ad ec 1a LDA $1aec ; (giocharmap + 0)
0d51 : f0 32 __ BEQ $0d85 ; (putpch.s3 + 0)
.s1:
0d53 : a5 2d __ LDA P0 ; (c + 0)
0d55 : c9 0a __ CMP #$0a
0d57 : d0 04 __ BNE $0d5d ; (putpch.s5 + 0)
.s4:
0d59 : a9 0d __ LDA #$0d
0d5b : d0 32 __ BNE $0d8f ; (putpch.s55 + 0)
.s5:
0d5d : c9 09 __ CMP #$09
0d5f : f0 36 __ BEQ $0d97 ; (putpch.s7 + 0)
.s8:
0d61 : ad ec 1a LDA $1aec ; (giocharmap + 0)
0d64 : c9 02 __ CMP #$02
0d66 : 90 1d __ BCC $0d85 ; (putpch.s3 + 0)
.s16:
0d68 : a5 2d __ LDA P0 ; (c + 0)
0d6a : c9 41 __ CMP #$41
0d6c : 90 17 __ BCC $0d85 ; (putpch.s3 + 0)
.s22:
0d6e : c9 7b __ CMP #$7b
0d70 : b0 13 __ BCS $0d85 ; (putpch.s3 + 0)
.s19:
0d72 : c9 61 __ CMP #$61
0d74 : b0 04 __ BCS $0d7a ; (putpch.s23 + 0)
.s26:
0d76 : c9 5b __ CMP #$5b
0d78 : b0 0b __ BCS $0d85 ; (putpch.s3 + 0)
.s23:
0d7a : 49 20 __ EOR #$20
0d7c : 85 2d __ STA P0 ; (c + 0)
0d7e : ad ec 1a LDA $1aec ; (giocharmap + 0)
0d81 : c9 02 __ CMP #$02
0d83 : f0 06 __ BEQ $0d8b ; (putpch.s27 + 0)
.s3:
0d85 : a5 2d __ LDA P0 ; (c + 0)
0d87 : 20 d2 ff JSR $ffd2 
.s1001:
0d8a : 60 __ __ RTS
.s27:
0d8b : a5 2d __ LDA P0 ; (c + 0)
0d8d : 29 5f __ AND #$5f
.s55:
0d8f : 85 47 __ STA T0 + 0 
0d91 : a5 47 __ LDA T0 + 0 
0d93 : 20 d2 ff JSR $ffd2 
0d96 : 60 __ __ RTS
.s7:
0d97 : a5 d3 __ LDA $d3 
0d99 : 29 03 __ AND #$03
0d9b : 85 47 __ STA T0 + 0 
0d9d : a9 20 __ LDA #$20
0d9f : 85 48 __ STA T1 + 0 
.l12:
0da1 : a5 48 __ LDA T1 + 0 
0da3 : 20 d2 ff JSR $ffd2 
0da6 : e6 47 __ INC T0 + 0 
0da8 : a5 47 __ LDA T0 + 0 
0daa : c9 04 __ CMP #$04
0dac : 90 f3 __ BCC $0da1 ; (putpch.l12 + 0)
0dae : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->i16
.s0:
0daf : a9 00 __ LDA #$00
0db1 : 85 49 __ STA T5 + 0 
0db3 : a5 33 __ LDA P6 ; (s + 0)
0db5 : f0 13 __ BEQ $0dca ; (nformi.s42 + 0)
.s4:
0db7 : 24 32 __ BIT P5 ; (v + 1)
0db9 : 10 0f __ BPL $0dca ; (nformi.s42 + 0)
.s1:
0dbb : 38 __ __ SEC
0dbc : a9 00 __ LDA #$00
0dbe : e5 31 __ SBC P4 ; (v + 0)
0dc0 : 85 31 __ STA P4 ; (v + 0)
0dc2 : a9 00 __ LDA #$00
0dc4 : e5 32 __ SBC P5 ; (v + 1)
0dc6 : 85 32 __ STA P5 ; (v + 1)
0dc8 : e6 49 __ INC T5 + 0 
.s42:
0dca : a9 10 __ LDA #$10
0dcc : 85 4a __ STA T6 + 0 
0dce : a5 31 __ LDA P4 ; (v + 0)
0dd0 : 05 32 __ ORA P5 ; (v + 1)
0dd2 : f0 4b __ BEQ $0e1f ; (nformi.s7 + 0)
.s58:
0dd4 : a0 04 __ LDY #$04
0dd6 : b1 2d __ LDA (P0),y ; (si + 0)
0dd8 : 85 47 __ STA T2 + 0 
0dda : c8 __ __ INY
0ddb : b1 2d __ LDA (P0),y ; (si + 0)
0ddd : 85 48 __ STA T2 + 1 
.l6:
0ddf : a5 31 __ LDA P4 ; (v + 0)
0de1 : 85 3b __ STA ACCU + 0 
0de3 : a5 32 __ LDA P5 ; (v + 1)
0de5 : 85 3c __ STA ACCU + 1 
0de7 : a5 47 __ LDA T2 + 0 
0de9 : 85 23 __ STA WORK + 0 
0deb : a5 48 __ LDA T2 + 1 
0ded : 85 24 __ STA WORK + 1 
0def : 20 c9 18 JSR $18c9 ; (divmod + 0)
0df2 : a5 26 __ LDA WORK + 3 
0df4 : 30 08 __ BMI $0dfe ; (nformi.s131 + 0)
.s1005:
0df6 : d0 0a __ BNE $0e02 ; (nformi.s130 + 0)
.s1004:
0df8 : a5 25 __ LDA WORK + 2 
0dfa : c9 0a __ CMP #$0a
0dfc : b0 04 __ BCS $0e02 ; (nformi.s130 + 0)
.s131:
0dfe : a9 30 __ LDA #$30
0e00 : d0 07 __ BNE $0e09 ; (nformi.s132 + 0)
.s130:
0e02 : a0 03 __ LDY #$03
0e04 : b1 2d __ LDA (P0),y ; (si + 0)
0e06 : 38 __ __ SEC
0e07 : e9 0a __ SBC #$0a
.s132:
0e09 : c6 4a __ DEC T6 + 0 
0e0b : 18 __ __ CLC
0e0c : 65 25 __ ADC WORK + 2 
0e0e : a6 4a __ LDX T6 + 0 
0e10 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e13 : a5 3b __ LDA ACCU + 0 
0e15 : 85 31 __ STA P4 ; (v + 0)
0e17 : a5 3c __ LDA ACCU + 1 
0e19 : 85 32 __ STA P5 ; (v + 1)
0e1b : 05 31 __ ORA P4 ; (v + 0)
0e1d : d0 c0 __ BNE $0ddf ; (nformi.l6 + 0)
.s7:
0e1f : a0 02 __ LDY #$02
0e21 : b1 2d __ LDA (P0),y ; (si + 0)
0e23 : c9 ff __ CMP #$ff
0e25 : d0 04 __ BNE $0e2b ; (nformi.s133 + 0)
.s134:
0e27 : a9 0f __ LDA #$0f
0e29 : d0 05 __ BNE $0e30 ; (nformi.s1012 + 0)
.s133:
0e2b : 38 __ __ SEC
0e2c : a9 10 __ LDA #$10
0e2e : f1 2d __ SBC (P0),y ; (si + 0)
.s1012:
0e30 : a8 __ __ TAY
0e31 : c4 4a __ CPY T6 + 0 
0e33 : b0 0d __ BCS $0e42 ; (nformi.s10 + 0)
.s9:
0e35 : a9 30 __ LDA #$30
.l1021:
0e37 : c6 4a __ DEC T6 + 0 
0e39 : a6 4a __ LDX T6 + 0 
0e3b : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e3e : c4 4a __ CPY T6 + 0 
0e40 : 90 f5 __ BCC $0e37 ; (nformi.l1021 + 0)
.s10:
0e42 : a0 08 __ LDY #$08
0e44 : b1 2d __ LDA (P0),y ; (si + 0)
0e46 : f0 23 __ BEQ $0e6b ; (nformi.s13 + 0)
.s14:
0e48 : a0 05 __ LDY #$05
0e4a : b1 2d __ LDA (P0),y ; (si + 0)
0e4c : d0 1d __ BNE $0e6b ; (nformi.s13 + 0)
.s1003:
0e4e : 88 __ __ DEY
0e4f : b1 2d __ LDA (P0),y ; (si + 0)
0e51 : c9 10 __ CMP #$10
0e53 : d0 16 __ BNE $0e6b ; (nformi.s13 + 0)
.s11:
0e55 : 88 __ __ DEY
0e56 : b1 2d __ LDA (P0),y ; (si + 0)
0e58 : 69 16 __ ADC #$16
0e5a : a6 4a __ LDX T6 + 0 
0e5c : 9d e7 9e STA $9ee7,x 
0e5f : 8a __ __ TXA
0e60 : 18 __ __ CLC
0e61 : 69 fe __ ADC #$fe
0e63 : 85 4a __ STA T6 + 0 
0e65 : aa __ __ TAX
0e66 : a9 30 __ LDA #$30
0e68 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0e6b : a9 00 __ LDA #$00
0e6d : 85 3c __ STA ACCU + 1 
0e6f : a5 49 __ LDA T5 + 0 
0e71 : f0 0c __ BEQ $0e7f ; (nformi.s16 + 0)
.s15:
0e73 : c6 4a __ DEC T6 + 0 
0e75 : a9 2d __ LDA #$2d
.s1011:
0e77 : a6 4a __ LDX T6 + 0 
0e79 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e7c : 4c 8b 0e JMP $0e8b ; (nformi.s246 + 0)
.s16:
0e7f : a0 06 __ LDY #$06
0e81 : b1 2d __ LDA (P0),y ; (si + 0)
0e83 : f0 06 __ BEQ $0e8b ; (nformi.s246 + 0)
.s18:
0e85 : c6 4a __ DEC T6 + 0 
0e87 : a9 2b __ LDA #$2b
0e89 : d0 ec __ BNE $0e77 ; (nformi.s1011 + 0)
.s246:
0e8b : a0 07 __ LDY #$07
0e8d : b1 2d __ LDA (P0),y ; (si + 0)
0e8f : d0 43 __ BNE $0ed4 ; (nformi.s38 + 0)
.l30:
0e91 : a0 01 __ LDY #$01
0e93 : b1 2d __ LDA (P0),y ; (si + 0)
0e95 : 18 __ __ CLC
0e96 : 65 4a __ ADC T6 + 0 
0e98 : 85 3b __ STA ACCU + 0 
0e9a : a5 4a __ LDA T6 + 0 
0e9c : 2a __ __ ROL
0e9d : 29 01 __ AND #$01
0e9f : e9 00 __ SBC #$00
0ea1 : f0 06 __ BEQ $0ea9 ; (nformi.s31 + 0)
.s1002:
0ea3 : a9 10 __ LDA #$10
0ea5 : c5 3b __ CMP ACCU + 0 
0ea7 : b0 0e __ BCS $0eb7 ; (nformi.s39 + 0)
.s31:
0ea9 : c6 4a __ DEC T6 + 0 
0eab : a0 00 __ LDY #$00
0ead : b1 2d __ LDA (P0),y ; (si + 0)
0eaf : a6 4a __ LDX T6 + 0 
0eb1 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0eb4 : 4c 91 0e JMP $0e91 ; (nformi.l30 + 0)
.s39:
0eb7 : a6 4a __ LDX T6 + 0 
0eb9 : e0 10 __ CPX #$10
0ebb : b0 0e __ BCS $0ecb ; (nformi.s1025 + 0)
.s34:
0ebd : 88 __ __ DEY
.l1008:
0ebe : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0ec1 : 91 2f __ STA (P2),y ; (str + 0)
0ec3 : c8 __ __ INY
0ec4 : e8 __ __ INX
0ec5 : e0 10 __ CPX #$10
0ec7 : 90 f5 __ BCC $0ebe ; (nformi.l1008 + 0)
.s1009:
0ec9 : 84 3c __ STY ACCU + 1 
.s1025:
0ecb : a5 3c __ LDA ACCU + 1 
.s23:
0ecd : 85 3b __ STA ACCU + 0 
0ecf : a9 00 __ LDA #$00
0ed1 : 85 3c __ STA ACCU + 1 
.s1001:
0ed3 : 60 __ __ RTS
.s38:
0ed4 : a6 4a __ LDX T6 + 0 
0ed6 : e0 10 __ CPX #$10
0ed8 : b0 1a __ BCS $0ef4 ; (nformi.l27 + 0)
.s25:
0eda : a0 00 __ LDY #$00
.l1006:
0edc : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0edf : 91 2f __ STA (P2),y ; (str + 0)
0ee1 : c8 __ __ INY
0ee2 : e8 __ __ INX
0ee3 : e0 10 __ CPX #$10
0ee5 : 90 f5 __ BCC $0edc ; (nformi.l1006 + 0)
.s1007:
0ee7 : 84 3c __ STY ACCU + 1 
0ee9 : b0 09 __ BCS $0ef4 ; (nformi.l27 + 0)
.s28:
0eeb : 88 __ __ DEY
0eec : b1 2d __ LDA (P0),y ; (si + 0)
0eee : a4 3c __ LDY ACCU + 1 
0ef0 : 91 2f __ STA (P2),y ; (str + 0)
0ef2 : e6 3c __ INC ACCU + 1 
.l27:
0ef4 : a5 3c __ LDA ACCU + 1 
0ef6 : a0 01 __ LDY #$01
0ef8 : d1 2d __ CMP (P0),y ; (si + 0)
0efa : 90 ef __ BCC $0eeb ; (nformi.s28 + 0)
0efc : b0 cf __ BCS $0ecd ; (nformi.s23 + 0)
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->i16
.s0:
0efe : a9 00 __ LDA #$00
0f00 : 85 49 __ STA T5 + 0 
0f02 : a5 35 __ LDA P8 ; (s + 0)
0f04 : f0 1f __ BEQ $0f25 ; (nforml.s42 + 0)
.s4:
0f06 : 24 34 __ BIT P7 ; (v + 3)
0f08 : 10 1b __ BPL $0f25 ; (nforml.s42 + 0)
.s1:
0f0a : 38 __ __ SEC
0f0b : a9 00 __ LDA #$00
0f0d : e5 31 __ SBC P4 ; (v + 0)
0f0f : 85 31 __ STA P4 ; (v + 0)
0f11 : a9 00 __ LDA #$00
0f13 : e5 32 __ SBC P5 ; (v + 1)
0f15 : 85 32 __ STA P5 ; (v + 1)
0f17 : a9 00 __ LDA #$00
0f19 : e5 33 __ SBC P6 ; (v + 2)
0f1b : 85 33 __ STA P6 ; (v + 2)
0f1d : a9 00 __ LDA #$00
0f1f : e5 34 __ SBC P7 ; (v + 3)
0f21 : 85 34 __ STA P7 ; (v + 3)
0f23 : e6 49 __ INC T5 + 0 
.s42:
0f25 : a9 10 __ LDA #$10
0f27 : 85 4a __ STA T6 + 0 
0f29 : a5 34 __ LDA P7 ; (v + 3)
0f2b : d0 0c __ BNE $0f39 ; (nforml.s58 + 0)
.s1011:
0f2d : a5 33 __ LDA P6 ; (v + 2)
0f2f : d0 08 __ BNE $0f39 ; (nforml.s58 + 0)
.s1012:
0f31 : a5 32 __ LDA P5 ; (v + 1)
0f33 : d0 04 __ BNE $0f39 ; (nforml.s58 + 0)
.s1013:
0f35 : c5 31 __ CMP P4 ; (v + 0)
0f37 : b0 0e __ BCS $0f47 ; (nforml.s7 + 0)
.s58:
0f39 : a0 04 __ LDY #$04
0f3b : b1 2d __ LDA (P0),y ; (si + 0)
0f3d : 85 47 __ STA T1 + 0 
0f3f : c8 __ __ INY
0f40 : b1 2d __ LDA (P0),y ; (si + 0)
0f42 : 85 48 __ STA T1 + 1 
0f44 : 4c 22 10 JMP $1022 ; (nforml.l6 + 0)
.s7:
0f47 : a0 02 __ LDY #$02
0f49 : b1 2d __ LDA (P0),y ; (si + 0)
0f4b : c9 ff __ CMP #$ff
0f4d : d0 04 __ BNE $0f53 ; (nforml.s133 + 0)
.s134:
0f4f : a9 0f __ LDA #$0f
0f51 : d0 05 __ BNE $0f58 ; (nforml.s1026 + 0)
.s133:
0f53 : 38 __ __ SEC
0f54 : a9 10 __ LDA #$10
0f56 : f1 2d __ SBC (P0),y ; (si + 0)
.s1026:
0f58 : a8 __ __ TAY
0f59 : c4 4a __ CPY T6 + 0 
0f5b : b0 0d __ BCS $0f6a ; (nforml.s10 + 0)
.s9:
0f5d : a9 30 __ LDA #$30
.l1035:
0f5f : c6 4a __ DEC T6 + 0 
0f61 : a6 4a __ LDX T6 + 0 
0f63 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0f66 : c4 4a __ CPY T6 + 0 
0f68 : 90 f5 __ BCC $0f5f ; (nforml.l1035 + 0)
.s10:
0f6a : a0 08 __ LDY #$08
0f6c : b1 2d __ LDA (P0),y ; (si + 0)
0f6e : f0 23 __ BEQ $0f93 ; (nforml.s13 + 0)
.s14:
0f70 : a0 05 __ LDY #$05
0f72 : b1 2d __ LDA (P0),y ; (si + 0)
0f74 : d0 1d __ BNE $0f93 ; (nforml.s13 + 0)
.s1003:
0f76 : 88 __ __ DEY
0f77 : b1 2d __ LDA (P0),y ; (si + 0)
0f79 : c9 10 __ CMP #$10
0f7b : d0 16 __ BNE $0f93 ; (nforml.s13 + 0)
.s11:
0f7d : 88 __ __ DEY
0f7e : b1 2d __ LDA (P0),y ; (si + 0)
0f80 : 69 16 __ ADC #$16
0f82 : a6 4a __ LDX T6 + 0 
0f84 : 9d e7 9e STA $9ee7,x 
0f87 : 8a __ __ TXA
0f88 : 18 __ __ CLC
0f89 : 69 fe __ ADC #$fe
0f8b : 85 4a __ STA T6 + 0 
0f8d : aa __ __ TAX
0f8e : a9 30 __ LDA #$30
0f90 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0f93 : a9 00 __ LDA #$00
0f95 : 85 3b __ STA ACCU + 0 
0f97 : a5 49 __ LDA T5 + 0 
0f99 : f0 0c __ BEQ $0fa7 ; (nforml.s16 + 0)
.s15:
0f9b : c6 4a __ DEC T6 + 0 
0f9d : a9 2d __ LDA #$2d
.s1025:
0f9f : a6 4a __ LDX T6 + 0 
0fa1 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0fa4 : 4c b3 0f JMP $0fb3 ; (nforml.s246 + 0)
.s16:
0fa7 : a0 06 __ LDY #$06
0fa9 : b1 2d __ LDA (P0),y ; (si + 0)
0fab : f0 06 __ BEQ $0fb3 ; (nforml.s246 + 0)
.s18:
0fad : c6 4a __ DEC T6 + 0 
0faf : a9 2b __ LDA #$2b
0fb1 : d0 ec __ BNE $0f9f ; (nforml.s1025 + 0)
.s246:
0fb3 : a0 07 __ LDY #$07
0fb5 : b1 2d __ LDA (P0),y ; (si + 0)
0fb7 : d0 3f __ BNE $0ff8 ; (nforml.s38 + 0)
.l30:
0fb9 : a0 01 __ LDY #$01
0fbb : b1 2d __ LDA (P0),y ; (si + 0)
0fbd : 18 __ __ CLC
0fbe : 65 4a __ ADC T6 + 0 
0fc0 : 85 47 __ STA T1 + 0 
0fc2 : a5 4a __ LDA T6 + 0 
0fc4 : 2a __ __ ROL
0fc5 : 29 01 __ AND #$01
0fc7 : e9 00 __ SBC #$00
0fc9 : f0 06 __ BEQ $0fd1 ; (nforml.s31 + 0)
.s1002:
0fcb : a9 10 __ LDA #$10
0fcd : c5 47 __ CMP T1 + 0 
0fcf : b0 0e __ BCS $0fdf ; (nforml.s39 + 0)
.s31:
0fd1 : c6 4a __ DEC T6 + 0 
0fd3 : a0 00 __ LDY #$00
0fd5 : b1 2d __ LDA (P0),y ; (si + 0)
0fd7 : a6 4a __ LDX T6 + 0 
0fd9 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0fdc : 4c b9 0f JMP $0fb9 ; (nforml.l30 + 0)
.s39:
0fdf : a6 4a __ LDX T6 + 0 
0fe1 : e0 10 __ CPX #$10
0fe3 : b0 0e __ BCS $0ff3 ; (nforml.s23 + 0)
.s34:
0fe5 : 88 __ __ DEY
.l1022:
0fe6 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0fe9 : 91 2f __ STA (P2),y ; (str + 0)
0feb : c8 __ __ INY
0fec : e8 __ __ INX
0fed : e0 10 __ CPX #$10
0fef : 90 f5 __ BCC $0fe6 ; (nforml.l1022 + 0)
.s1023:
0ff1 : 84 3b __ STY ACCU + 0 
.s23:
0ff3 : a9 00 __ LDA #$00
0ff5 : 85 3c __ STA ACCU + 1 
.s1001:
0ff7 : 60 __ __ RTS
.s38:
0ff8 : a6 4a __ LDX T6 + 0 
0ffa : e0 10 __ CPX #$10
0ffc : b0 1a __ BCS $1018 ; (nforml.l27 + 0)
.s25:
0ffe : a0 00 __ LDY #$00
.l1020:
1000 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
1003 : 91 2f __ STA (P2),y ; (str + 0)
1005 : c8 __ __ INY
1006 : e8 __ __ INX
1007 : e0 10 __ CPX #$10
1009 : 90 f5 __ BCC $1000 ; (nforml.l1020 + 0)
.s1021:
100b : 84 3b __ STY ACCU + 0 
100d : b0 09 __ BCS $1018 ; (nforml.l27 + 0)
.s28:
100f : 88 __ __ DEY
1010 : b1 2d __ LDA (P0),y ; (si + 0)
1012 : a4 3b __ LDY ACCU + 0 
1014 : 91 2f __ STA (P2),y ; (str + 0)
1016 : e6 3b __ INC ACCU + 0 
.l27:
1018 : a5 3b __ LDA ACCU + 0 
101a : a0 01 __ LDY #$01
101c : d1 2d __ CMP (P0),y ; (si + 0)
101e : 90 ef __ BCC $100f ; (nforml.s28 + 0)
1020 : b0 d1 __ BCS $0ff3 ; (nforml.s23 + 0)
.l6:
1022 : a5 31 __ LDA P4 ; (v + 0)
1024 : 85 3b __ STA ACCU + 0 
1026 : a5 32 __ LDA P5 ; (v + 1)
1028 : 85 3c __ STA ACCU + 1 
102a : a5 33 __ LDA P6 ; (v + 2)
102c : 85 3d __ STA ACCU + 2 
102e : a5 34 __ LDA P7 ; (v + 3)
1030 : 85 3e __ STA ACCU + 3 
1032 : a5 47 __ LDA T1 + 0 
1034 : 85 23 __ STA WORK + 0 
1036 : a5 48 __ LDA T1 + 1 
1038 : 85 24 __ STA WORK + 1 
103a : a9 00 __ LDA #$00
103c : 85 25 __ STA WORK + 2 
103e : 85 26 __ STA WORK + 3 
1040 : 20 14 1a JSR $1a14 ; (divmod32 + 0)
1043 : a5 28 __ LDA WORK + 5 
1045 : 30 08 __ BMI $104f ; (nforml.s131 + 0)
.s1010:
1047 : d0 0a __ BNE $1053 ; (nforml.s130 + 0)
.s1009:
1049 : a5 27 __ LDA WORK + 4 
104b : c9 0a __ CMP #$0a
104d : b0 04 __ BCS $1053 ; (nforml.s130 + 0)
.s131:
104f : a9 30 __ LDA #$30
1051 : d0 07 __ BNE $105a ; (nforml.s132 + 0)
.s130:
1053 : a0 03 __ LDY #$03
1055 : b1 2d __ LDA (P0),y ; (si + 0)
1057 : 38 __ __ SEC
1058 : e9 0a __ SBC #$0a
.s132:
105a : c6 4a __ DEC T6 + 0 
105c : 18 __ __ CLC
105d : 65 27 __ ADC WORK + 4 
105f : a6 4a __ LDX T6 + 0 
1061 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
1064 : a5 3b __ LDA ACCU + 0 
1066 : 85 31 __ STA P4 ; (v + 0)
1068 : a5 3c __ LDA ACCU + 1 
106a : 85 32 __ STA P5 ; (v + 1)
106c : a5 3d __ LDA ACCU + 2 
106e : 85 33 __ STA P6 ; (v + 2)
1070 : a5 3e __ LDA ACCU + 3 
1072 : 85 34 __ STA P7 ; (v + 3)
1074 : d0 ac __ BNE $1022 ; (nforml.l6 + 0)
.s1004:
1076 : a5 33 __ LDA P6 ; (v + 2)
1078 : d0 a8 __ BNE $1022 ; (nforml.l6 + 0)
.s1005:
107a : a5 32 __ LDA P5 ; (v + 1)
107c : d0 a4 __ BNE $1022 ; (nforml.l6 + 0)
.s1006:
107e : c5 31 __ CMP P4 ; (v + 0)
1080 : 90 a0 __ BCC $1022 ; (nforml.l6 + 0)
1082 : 4c 47 0f JMP $0f47 ; (nforml.s7 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->i16
.s0:
1085 : a5 36 __ LDA P9 ; (f + 1)
1087 : 85 48 __ STA T0 + 1 
1089 : a5 37 __ LDA P10 ; (f + 2)
108b : 85 49 __ STA T0 + 2 
108d : a5 38 __ LDA P11 ; (f + 3)
108f : 29 7f __ AND #$7f
1091 : 05 37 __ ORA P10 ; (f + 2)
1093 : 05 36 __ ORA P9 ; (f + 1)
1095 : 05 35 __ ORA P8 ; (f + 0)
1097 : f0 21 __ BEQ $10ba ; (nformf.s2 + 0)
.s1074:
1099 : 24 38 __ BIT P11 ; (f + 3)
109b : 10 1d __ BPL $10ba ; (nformf.s2 + 0)
.s1:
109d : a9 2d __ LDA #$2d
109f : a0 00 __ LDY #$00
10a1 : 91 33 __ STA (P6),y ; (str + 0)
10a3 : a5 38 __ LDA P11 ; (f + 3)
10a5 : 49 80 __ EOR #$80
10a7 : 85 38 __ STA P11 ; (f + 3)
10a9 : 85 30 __ STA P3 
10ab : a5 35 __ LDA P8 ; (f + 0)
10ad : 85 2d __ STA P0 
10af : a5 36 __ LDA P9 ; (f + 1)
10b1 : 85 2e __ STA P1 
10b3 : a5 37 __ LDA P10 ; (f + 2)
10b5 : 85 2f __ STA P2 
10b7 : 4c b5 15 JMP $15b5 ; (nformf.s300 + 0)
.s2:
10ba : a5 35 __ LDA P8 ; (f + 0)
10bc : 85 2d __ STA P0 
10be : a5 36 __ LDA P9 ; (f + 1)
10c0 : 85 2e __ STA P1 
10c2 : a5 37 __ LDA P10 ; (f + 2)
10c4 : 85 2f __ STA P2 
10c6 : a5 38 __ LDA P11 ; (f + 3)
10c8 : 85 30 __ STA P3 
10ca : a0 06 __ LDY #$06
10cc : b1 31 __ LDA (P4),y ; (si + 0)
10ce : f0 09 __ BEQ $10d9 ; (nformf.s3 + 0)
.s4:
10d0 : a9 2b __ LDA #$2b
10d2 : a0 00 __ LDY #$00
10d4 : 91 33 __ STA (P6),y ; (str + 0)
10d6 : 4c b5 15 JMP $15b5 ; (nformf.s300 + 0)
.s3:
10d9 : 20 cb 15 JSR $15cb ; (isinf.s0 + 0)
10dc : aa __ __ TAX
10dd : a9 00 __ LDA #$00
10df : 85 58 __ STA T9 + 0 
10e1 : 8a __ __ TXA
10e2 : f0 09 __ BEQ $10ed ; (nformf.s8 + 0)
.s228:
10e4 : a9 00 __ LDA #$00
10e6 : 85 47 __ STA T0 + 0 
10e8 : a9 02 __ LDA #$02
10ea : 4c 87 15 JMP $1587 ; (nformf.s7 + 0)
.s8:
10ed : a5 31 __ LDA P4 ; (si + 0)
10ef : 85 4f __ STA T2 + 0 
10f1 : a5 32 __ LDA P5 ; (si + 1)
10f3 : 85 50 __ STA T2 + 1 
10f5 : a0 02 __ LDY #$02
10f7 : b1 31 __ LDA (P4),y ; (si + 0)
10f9 : c9 ff __ CMP #$ff
10fb : d0 02 __ BNE $10ff ; (nformf.s196 + 0)
.s197:
10fd : a9 06 __ LDA #$06
.s196:
10ff : 86 53 __ STX T4 + 0 
1101 : 86 54 __ STX T4 + 1 
1103 : 85 51 __ STA T3 + 0 
1105 : 85 56 __ STA T6 + 0 
1107 : a5 38 __ LDA P11 ; (f + 3)
1109 : 85 4a __ STA T0 + 3 
110b : 29 7f __ AND #$7f
110d : 05 37 __ ORA P10 ; (f + 2)
110f : 05 36 __ ORA P9 ; (f + 1)
1111 : a6 35 __ LDX P8 ; (f + 0)
1113 : 86 47 __ STX T0 + 0 
1115 : 05 35 __ ORA P8 ; (f + 0)
1117 : d0 03 __ BNE $111c ; (nformf.s95 + 0)
1119 : 4c 50 12 JMP $1250 ; (nformf.s12 + 0)
.s95:
111c : a5 38 __ LDA P11 ; (f + 3)
111e : 10 03 __ BPL $1123 ; (nformf.s1069 + 0)
1120 : 4c a2 11 JMP $11a2 ; (nformf.l17 + 0)
.s1069:
1123 : c9 44 __ CMP #$44
1125 : d0 0d __ BNE $1134 ; (nformf.l1073 + 0)
.s1070:
1127 : a5 37 __ LDA P10 ; (f + 2)
1129 : c9 7a __ CMP #$7a
112b : d0 07 __ BNE $1134 ; (nformf.l1073 + 0)
.s1071:
112d : a5 36 __ LDA P9 ; (f + 1)
112f : d0 03 __ BNE $1134 ; (nformf.l1073 + 0)
.s1072:
1131 : 8a __ __ TXA
1132 : f0 02 __ BEQ $1136 ; (nformf.l14 + 0)
.l1073:
1134 : 90 54 __ BCC $118a ; (nformf.s94 + 0)
.l14:
1136 : 18 __ __ CLC
1137 : a5 53 __ LDA T4 + 0 
1139 : 69 03 __ ADC #$03
113b : 85 53 __ STA T4 + 0 
113d : 90 02 __ BCC $1141 ; (nformf.s1126 + 0)
.s1125:
113f : e6 54 __ INC T4 + 1 
.s1126:
1141 : a5 47 __ LDA T0 + 0 
1143 : 85 3b __ STA ACCU + 0 
1145 : a5 48 __ LDA T0 + 1 
1147 : 85 3c __ STA ACCU + 1 
1149 : a5 49 __ LDA T0 + 2 
114b : 85 3d __ STA ACCU + 2 
114d : a5 4a __ LDA T0 + 3 
114f : 85 3e __ STA ACCU + 3 
1151 : a9 00 __ LDA #$00
1153 : 85 23 __ STA WORK + 0 
1155 : 85 24 __ STA WORK + 1 
1157 : a9 7a __ LDA #$7a
1159 : 85 25 __ STA WORK + 2 
115b : a9 44 __ LDA #$44
115d : 85 26 __ STA WORK + 3 
115f : 20 fb 15 JSR $15fb ; (freg + 20)
1162 : 20 e1 17 JSR $17e1 ; (crt_fdiv + 0)
1165 : a5 3b __ LDA ACCU + 0 
1167 : 85 47 __ STA T0 + 0 
1169 : a5 3c __ LDA ACCU + 1 
116b : 85 48 __ STA T0 + 1 
116d : a6 3d __ LDX ACCU + 2 
116f : 86 49 __ STX T0 + 2 
1171 : a5 3e __ LDA ACCU + 3 
1173 : 85 4a __ STA T0 + 3 
1175 : 30 13 __ BMI $118a ; (nformf.s94 + 0)
.s1061:
1177 : c9 44 __ CMP #$44
1179 : d0 b9 __ BNE $1134 ; (nformf.l1073 + 0)
.s1062:
117b : e0 7a __ CPX #$7a
117d : d0 b5 __ BNE $1134 ; (nformf.l1073 + 0)
.s1063:
117f : a5 3c __ LDA ACCU + 1 
1181 : 38 __ __ SEC
1182 : d0 b0 __ BNE $1134 ; (nformf.l1073 + 0)
.s1064:
1184 : a5 3b __ LDA ACCU + 0 
1186 : f0 ae __ BEQ $1136 ; (nformf.l14 + 0)
1188 : d0 aa __ BNE $1134 ; (nformf.l1073 + 0)
.s94:
118a : a5 4a __ LDA T0 + 3 
118c : 30 14 __ BMI $11a2 ; (nformf.l17 + 0)
.s1053:
118e : c9 3f __ CMP #$3f
1190 : d0 0e __ BNE $11a0 ; (nformf.s1049 + 0)
.s1054:
1192 : a5 49 __ LDA T0 + 2 
1194 : c9 80 __ CMP #$80
1196 : d0 08 __ BNE $11a0 ; (nformf.s1049 + 0)
.s1055:
1198 : a5 48 __ LDA T0 + 1 
119a : d0 04 __ BNE $11a0 ; (nformf.s1049 + 0)
.s1056:
119c : a5 47 __ LDA T0 + 0 
119e : f0 49 __ BEQ $11e9 ; (nformf.s93 + 0)
.s1049:
11a0 : b0 47 __ BCS $11e9 ; (nformf.s93 + 0)
.l17:
11a2 : 38 __ __ SEC
11a3 : a5 53 __ LDA T4 + 0 
11a5 : e9 03 __ SBC #$03
11a7 : 85 53 __ STA T4 + 0 
11a9 : b0 02 __ BCS $11ad ; (nformf.s1120 + 0)
.s1119:
11ab : c6 54 __ DEC T4 + 1 
.s1120:
11ad : a9 00 __ LDA #$00
11af : 85 3b __ STA ACCU + 0 
11b1 : 85 3c __ STA ACCU + 1 
11b3 : a9 7a __ LDA #$7a
11b5 : 85 3d __ STA ACCU + 2 
11b7 : a9 44 __ LDA #$44
11b9 : 85 3e __ STA ACCU + 3 
11bb : a2 47 __ LDX #$47
11bd : 20 eb 15 JSR $15eb ; (freg + 4)
11c0 : 20 19 17 JSR $1719 ; (crt_fmul + 0)
11c3 : a5 3b __ LDA ACCU + 0 
11c5 : 85 47 __ STA T0 + 0 
11c7 : a5 3c __ LDA ACCU + 1 
11c9 : 85 48 __ STA T0 + 1 
11cb : a6 3d __ LDX ACCU + 2 
11cd : 86 49 __ STX T0 + 2 
11cf : a5 3e __ LDA ACCU + 3 
11d1 : 85 4a __ STA T0 + 3 
11d3 : 30 cd __ BMI $11a2 ; (nformf.l17 + 0)
.s1045:
11d5 : c9 3f __ CMP #$3f
11d7 : 90 c9 __ BCC $11a2 ; (nformf.l17 + 0)
.s1130:
11d9 : d0 0e __ BNE $11e9 ; (nformf.s93 + 0)
.s1046:
11db : e0 80 __ CPX #$80
11dd : 90 c3 __ BCC $11a2 ; (nformf.l17 + 0)
.s1131:
11df : d0 08 __ BNE $11e9 ; (nformf.s93 + 0)
.s1047:
11e1 : a5 3c __ LDA ACCU + 1 
11e3 : d0 bb __ BNE $11a0 ; (nformf.s1049 + 0)
.s1048:
11e5 : a5 3b __ LDA ACCU + 0 
11e7 : d0 b7 __ BNE $11a0 ; (nformf.s1049 + 0)
.s93:
11e9 : a5 4a __ LDA T0 + 3 
11eb : 30 63 __ BMI $1250 ; (nformf.s12 + 0)
.s1037:
11ed : c9 41 __ CMP #$41
11ef : d0 0e __ BNE $11ff ; (nformf.l1041 + 0)
.s1038:
11f1 : a5 49 __ LDA T0 + 2 
11f3 : c9 20 __ CMP #$20
11f5 : d0 08 __ BNE $11ff ; (nformf.l1041 + 0)
.s1039:
11f7 : a5 48 __ LDA T0 + 1 
11f9 : d0 04 __ BNE $11ff ; (nformf.l1041 + 0)
.s1040:
11fb : a5 47 __ LDA T0 + 0 
11fd : f0 02 __ BEQ $1201 ; (nformf.l20 + 0)
.l1041:
11ff : 90 4f __ BCC $1250 ; (nformf.s12 + 0)
.l20:
1201 : e6 53 __ INC T4 + 0 
1203 : d0 02 __ BNE $1207 ; (nformf.s1124 + 0)
.s1123:
1205 : e6 54 __ INC T4 + 1 
.s1124:
1207 : a5 47 __ LDA T0 + 0 
1209 : 85 3b __ STA ACCU + 0 
120b : a5 48 __ LDA T0 + 1 
120d : 85 3c __ STA ACCU + 1 
120f : a5 49 __ LDA T0 + 2 
1211 : 85 3d __ STA ACCU + 2 
1213 : a5 4a __ LDA T0 + 3 
1215 : 85 3e __ STA ACCU + 3 
1217 : a9 00 __ LDA #$00
1219 : 85 23 __ STA WORK + 0 
121b : 85 24 __ STA WORK + 1 
121d : a9 20 __ LDA #$20
121f : 85 25 __ STA WORK + 2 
1221 : a9 41 __ LDA #$41
1223 : 85 26 __ STA WORK + 3 
1225 : 20 fb 15 JSR $15fb ; (freg + 20)
1228 : 20 e1 17 JSR $17e1 ; (crt_fdiv + 0)
122b : a5 3b __ LDA ACCU + 0 
122d : 85 47 __ STA T0 + 0 
122f : a5 3c __ LDA ACCU + 1 
1231 : 85 48 __ STA T0 + 1 
1233 : a6 3d __ LDX ACCU + 2 
1235 : 86 49 __ STX T0 + 2 
1237 : a5 3e __ LDA ACCU + 3 
1239 : 85 4a __ STA T0 + 3 
123b : 30 13 __ BMI $1250 ; (nformf.s12 + 0)
.s1029:
123d : c9 41 __ CMP #$41
123f : d0 be __ BNE $11ff ; (nformf.l1041 + 0)
.s1030:
1241 : e0 20 __ CPX #$20
1243 : d0 ba __ BNE $11ff ; (nformf.l1041 + 0)
.s1031:
1245 : a5 3c __ LDA ACCU + 1 
1247 : 38 __ __ SEC
1248 : d0 b5 __ BNE $11ff ; (nformf.l1041 + 0)
.s1032:
124a : a5 3b __ LDA ACCU + 0 
124c : f0 b3 __ BEQ $1201 ; (nformf.l20 + 0)
124e : d0 af __ BNE $11ff ; (nformf.l1041 + 0)
.s12:
1250 : ad f8 9e LDA $9ef8 ; (sstack + 0)
1253 : c9 65 __ CMP #$65
1255 : d0 04 __ BNE $125b ; (nformf.s1003 + 0)
.s1002:
1257 : a9 01 __ LDA #$01
1259 : d0 02 __ BNE $125d ; (nformf.s1004 + 0)
.s1003:
125b : a9 00 __ LDA #$00
.s1004:
125d : 85 59 __ STA T10 + 0 
125f : a6 51 __ LDX T3 + 0 
1261 : e8 __ __ INX
1262 : 86 55 __ STX T5 + 0 
1264 : ad f8 9e LDA $9ef8 ; (sstack + 0)
1267 : c9 67 __ CMP #$67
1269 : d0 13 __ BNE $127e ; (nformf.s24 + 0)
.s22:
126b : a5 54 __ LDA T4 + 1 
126d : 30 08 __ BMI $1277 ; (nformf.s25 + 0)
.s1025:
126f : d0 06 __ BNE $1277 ; (nformf.s25 + 0)
.s1024:
1271 : a5 53 __ LDA T4 + 0 
1273 : c9 04 __ CMP #$04
1275 : 90 07 __ BCC $127e ; (nformf.s24 + 0)
.s25:
1277 : a9 01 __ LDA #$01
1279 : 85 59 __ STA T10 + 0 
127b : 4c ed 14 JMP $14ed ; (nformf.s30 + 0)
.s24:
127e : a5 59 __ LDA T10 + 0 
1280 : d0 f9 __ BNE $127b ; (nformf.s25 + 4)
.s92:
1282 : 24 54 __ BIT T4 + 1 
1284 : 10 43 __ BPL $12c9 ; (nformf.s34 + 0)
.s33:
1286 : a5 47 __ LDA T0 + 0 
1288 : 85 3b __ STA ACCU + 0 
128a : a5 48 __ LDA T0 + 1 
128c : 85 3c __ STA ACCU + 1 
128e : a5 49 __ LDA T0 + 2 
1290 : 85 3d __ STA ACCU + 2 
1292 : a5 4a __ LDA T0 + 3 
1294 : 85 3e __ STA ACCU + 3 
.l1081:
1296 : a9 00 __ LDA #$00
1298 : 85 23 __ STA WORK + 0 
129a : 85 24 __ STA WORK + 1 
129c : a9 20 __ LDA #$20
129e : 85 25 __ STA WORK + 2 
12a0 : a9 41 __ LDA #$41
12a2 : 85 26 __ STA WORK + 3 
12a4 : 20 fb 15 JSR $15fb ; (freg + 20)
12a7 : 20 e1 17 JSR $17e1 ; (crt_fdiv + 0)
12aa : 18 __ __ CLC
12ab : a5 53 __ LDA T4 + 0 
12ad : 69 01 __ ADC #$01
12af : 85 53 __ STA T4 + 0 
12b1 : a5 54 __ LDA T4 + 1 
12b3 : 69 00 __ ADC #$00
12b5 : 85 54 __ STA T4 + 1 
12b7 : 30 dd __ BMI $1296 ; (nformf.l1081 + 0)
.s1082:
12b9 : a5 3e __ LDA ACCU + 3 
12bb : 85 4a __ STA T0 + 3 
12bd : a5 3d __ LDA ACCU + 2 
12bf : 85 49 __ STA T0 + 2 
12c1 : a5 3c __ LDA ACCU + 1 
12c3 : 85 48 __ STA T0 + 1 
12c5 : a5 3b __ LDA ACCU + 0 
12c7 : 85 47 __ STA T0 + 0 
.s34:
12c9 : 18 __ __ CLC
12ca : a5 51 __ LDA T3 + 0 
12cc : 65 53 __ ADC T4 + 0 
12ce : 18 __ __ CLC
12cf : 69 01 __ ADC #$01
12d1 : 85 55 __ STA T5 + 0 
12d3 : c9 07 __ CMP #$07
12d5 : 90 14 __ BCC $12eb ; (nformf.s35 + 0)
.s36:
12d7 : ad 18 1b LDA $1b18 ; (fround5 + 24)
12da : 85 4b __ STA T1 + 0 
12dc : ad 19 1b LDA $1b19 ; (fround5 + 25)
12df : 85 4c __ STA T1 + 1 
12e1 : ad 1a 1b LDA $1b1a ; (fround5 + 26)
12e4 : 85 4d __ STA T1 + 2 
12e6 : ad 1b 1b LDA $1b1b ; (fround5 + 27)
12e9 : b0 15 __ BCS $1300 ; (nformf.s319 + 0)
.s35:
12eb : 0a __ __ ASL
12ec : 0a __ __ ASL
12ed : aa __ __ TAX
12ee : bd fc 1a LDA $1afc,x 
12f1 : 85 4b __ STA T1 + 0 
12f3 : bd fd 1a LDA $1afd,x 
12f6 : 85 4c __ STA T1 + 1 
12f8 : bd fe 1a LDA $1afe,x 
12fb : 85 4d __ STA T1 + 2 
12fd : bd ff 1a LDA $1aff,x 
.s319:
1300 : 85 4e __ STA T1 + 3 
1302 : a5 47 __ LDA T0 + 0 
1304 : 85 3b __ STA ACCU + 0 
1306 : a5 48 __ LDA T0 + 1 
1308 : 85 3c __ STA ACCU + 1 
130a : a5 49 __ LDA T0 + 2 
130c : 85 3d __ STA ACCU + 2 
130e : a5 4a __ LDA T0 + 3 
1310 : 85 3e __ STA ACCU + 3 
1312 : a2 4b __ LDX #$4b
1314 : 20 eb 15 JSR $15eb ; (freg + 4)
1317 : 20 32 16 JSR $1632 ; (faddsub + 6)
131a : a5 3c __ LDA ACCU + 1 
131c : 85 36 __ STA P9 ; (f + 1)
131e : a5 3d __ LDA ACCU + 2 
1320 : 85 37 __ STA P10 ; (f + 2)
1322 : a6 3b __ LDX ACCU + 0 
1324 : a5 3e __ LDA ACCU + 3 
1326 : 85 38 __ STA P11 ; (f + 3)
1328 : 30 3a __ BMI $1364 ; (nformf.s31 + 0)
.s1011:
132a : c9 41 __ CMP #$41
132c : d0 0d __ BNE $133b ; (nformf.s1015 + 0)
.s1012:
132e : a5 37 __ LDA P10 ; (f + 2)
1330 : c9 20 __ CMP #$20
1332 : d0 07 __ BNE $133b ; (nformf.s1015 + 0)
.s1013:
1334 : a5 36 __ LDA P9 ; (f + 1)
1336 : d0 03 __ BNE $133b ; (nformf.s1015 + 0)
.s1014:
1338 : 8a __ __ TXA
1339 : f0 02 __ BEQ $133d ; (nformf.s38 + 0)
.s1015:
133b : 90 27 __ BCC $1364 ; (nformf.s31 + 0)
.s38:
133d : a9 00 __ LDA #$00
133f : 85 23 __ STA WORK + 0 
1341 : 85 24 __ STA WORK + 1 
1343 : a9 20 __ LDA #$20
1345 : 85 25 __ STA WORK + 2 
1347 : a9 41 __ LDA #$41
1349 : 85 26 __ STA WORK + 3 
134b : 20 fb 15 JSR $15fb ; (freg + 20)
134e : 20 e1 17 JSR $17e1 ; (crt_fdiv + 0)
1351 : a5 3c __ LDA ACCU + 1 
1353 : 85 36 __ STA P9 ; (f + 1)
1355 : a5 3d __ LDA ACCU + 2 
1357 : 85 37 __ STA P10 ; (f + 2)
1359 : a5 3e __ LDA ACCU + 3 
135b : 85 38 __ STA P11 ; (f + 3)
135d : a6 51 __ LDX T3 + 0 
135f : ca __ __ DEX
1360 : 86 56 __ STX T6 + 0 
1362 : a6 3b __ LDX ACCU + 0 
.s31:
1364 : 38 __ __ SEC
1365 : a5 55 __ LDA T5 + 0 
1367 : e5 56 __ SBC T6 + 0 
1369 : 85 51 __ STA T3 + 0 
136b : a9 14 __ LDA #$14
136d : c5 55 __ CMP T5 + 0 
136f : b0 02 __ BCS $1373 ; (nformf.s49 + 0)
.s47:
1371 : 85 55 __ STA T5 + 0 
.s49:
1373 : a5 51 __ LDA T3 + 0 
1375 : d0 08 __ BNE $137f ; (nformf.s91 + 0)
.s50:
1377 : a9 30 __ LDA #$30
1379 : a4 58 __ LDY T9 + 0 
137b : 91 33 __ STA (P6),y ; (str + 0)
137d : e6 58 __ INC T9 + 0 
.s91:
137f : a9 00 __ LDA #$00
1381 : 85 5a __ STA T11 + 0 
1383 : c5 51 __ CMP T3 + 0 
1385 : f0 6f __ BEQ $13f6 ; (nformf.l57 + 0)
.s59:
1387 : c9 07 __ CMP #$07
1389 : 90 04 __ BCC $138f ; (nformf.s61 + 0)
.l60:
138b : a9 30 __ LDA #$30
138d : b0 55 __ BCS $13e4 ; (nformf.l53 + 0)
.s61:
138f : 86 3b __ STX ACCU + 0 
1391 : 86 47 __ STX T0 + 0 
1393 : a5 36 __ LDA P9 ; (f + 1)
1395 : 85 3c __ STA ACCU + 1 
1397 : 85 48 __ STA T0 + 1 
1399 : a5 37 __ LDA P10 ; (f + 2)
139b : 85 3d __ STA ACCU + 2 
139d : 85 49 __ STA T0 + 2 
139f : a5 38 __ LDA P11 ; (f + 3)
13a1 : 85 3e __ STA ACCU + 3 
13a3 : 85 4a __ STA T0 + 3 
13a5 : 20 7b 19 JSR $197b ; (f32_to_i16 + 0)
13a8 : a5 3b __ LDA ACCU + 0 
13aa : 85 57 __ STA T7 + 0 
13ac : 20 c9 19 JSR $19c9 ; (sint16_to_float + 0)
13af : a2 47 __ LDX #$47
13b1 : 20 eb 15 JSR $15eb ; (freg + 4)
13b4 : a5 3e __ LDA ACCU + 3 
13b6 : 49 80 __ EOR #$80
13b8 : 85 3e __ STA ACCU + 3 
13ba : 20 32 16 JSR $1632 ; (faddsub + 6)
13bd : a9 00 __ LDA #$00
13bf : 85 23 __ STA WORK + 0 
13c1 : 85 24 __ STA WORK + 1 
13c3 : a9 20 __ LDA #$20
13c5 : 85 25 __ STA WORK + 2 
13c7 : a9 41 __ LDA #$41
13c9 : 85 26 __ STA WORK + 3 
13cb : 20 fb 15 JSR $15fb ; (freg + 20)
13ce : 20 19 17 JSR $1719 ; (crt_fmul + 0)
13d1 : a5 3c __ LDA ACCU + 1 
13d3 : 85 36 __ STA P9 ; (f + 1)
13d5 : a5 3d __ LDA ACCU + 2 
13d7 : 85 37 __ STA P10 ; (f + 2)
13d9 : a5 3e __ LDA ACCU + 3 
13db : 85 38 __ STA P11 ; (f + 3)
13dd : 18 __ __ CLC
13de : a5 57 __ LDA T7 + 0 
13e0 : 69 30 __ ADC #$30
13e2 : a6 3b __ LDX ACCU + 0 
.l53:
13e4 : a4 58 __ LDY T9 + 0 
13e6 : 91 33 __ STA (P6),y ; (str + 0)
13e8 : e6 58 __ INC T9 + 0 
13ea : e6 5a __ INC T11 + 0 
13ec : a5 5a __ LDA T11 + 0 
13ee : c5 55 __ CMP T5 + 0 
13f0 : b0 14 __ BCS $1406 ; (nformf.s56 + 0)
.s54:
13f2 : c5 51 __ CMP T3 + 0 
13f4 : d0 91 __ BNE $1387 ; (nformf.s59 + 0)
.l57:
13f6 : a9 2e __ LDA #$2e
13f8 : a4 58 __ LDY T9 + 0 
13fa : 91 33 __ STA (P6),y ; (str + 0)
13fc : e6 58 __ INC T9 + 0 
13fe : a5 5a __ LDA T11 + 0 
1400 : c9 07 __ CMP #$07
1402 : 90 8b __ BCC $138f ; (nformf.s61 + 0)
1404 : b0 85 __ BCS $138b ; (nformf.l60 + 0)
.s56:
1406 : a5 59 __ LDA T10 + 0 
1408 : f0 66 __ BEQ $1470 ; (nformf.s9 + 0)
.s63:
140a : a0 03 __ LDY #$03
140c : b1 4f __ LDA (T2 + 0),y 
140e : 69 03 __ ADC #$03
1410 : a4 58 __ LDY T9 + 0 
1412 : 91 33 __ STA (P6),y ; (str + 0)
1414 : c8 __ __ INY
1415 : 84 58 __ STY T9 + 0 
1417 : 24 54 __ BIT T4 + 1 
1419 : 30 06 __ BMI $1421 ; (nformf.s66 + 0)
.s67:
141b : a9 2b __ LDA #$2b
141d : 91 33 __ STA (P6),y ; (str + 0)
141f : d0 11 __ BNE $1432 ; (nformf.s68 + 0)
.s66:
1421 : a9 2d __ LDA #$2d
1423 : 91 33 __ STA (P6),y ; (str + 0)
1425 : 38 __ __ SEC
1426 : a9 00 __ LDA #$00
1428 : e5 53 __ SBC T4 + 0 
142a : 85 53 __ STA T4 + 0 
142c : a9 00 __ LDA #$00
142e : e5 54 __ SBC T4 + 1 
1430 : 85 54 __ STA T4 + 1 
.s68:
1432 : e6 58 __ INC T9 + 0 
1434 : a5 53 __ LDA T4 + 0 
1436 : 85 3b __ STA ACCU + 0 
1438 : a5 54 __ LDA T4 + 1 
143a : 85 3c __ STA ACCU + 1 
143c : a9 0a __ LDA #$0a
143e : 85 23 __ STA WORK + 0 
1440 : a9 00 __ LDA #$00
1442 : 85 24 __ STA WORK + 1 
1444 : 20 8f 18 JSR $188f ; (divs16 + 0)
1447 : 18 __ __ CLC
1448 : a5 3b __ LDA ACCU + 0 
144a : 69 30 __ ADC #$30
144c : a4 58 __ LDY T9 + 0 
144e : 91 33 __ STA (P6),y ; (str + 0)
1450 : e6 58 __ INC T9 + 0 
1452 : a5 53 __ LDA T4 + 0 
1454 : 85 3b __ STA ACCU + 0 
1456 : a5 54 __ LDA T4 + 1 
1458 : 85 3c __ STA ACCU + 1 
145a : a9 0a __ LDA #$0a
145c : 85 23 __ STA WORK + 0 
145e : a9 00 __ LDA #$00
1460 : 85 24 __ STA WORK + 1 
1462 : 20 4e 19 JSR $194e ; (mods16 + 0)
1465 : 18 __ __ CLC
1466 : a5 25 __ LDA WORK + 2 
1468 : 69 30 __ ADC #$30
146a : a4 58 __ LDY T9 + 0 
146c : 91 33 __ STA (P6),y ; (str + 0)
146e : e6 58 __ INC T9 + 0 
.s9:
1470 : a5 58 __ LDA T9 + 0 
1472 : a0 01 __ LDY #$01
1474 : d1 31 __ CMP (P4),y ; (si + 0)
1476 : b0 5f __ BCS $14d7 ; (nformf.s1001 + 0)
.s69:
1478 : a0 07 __ LDY #$07
147a : b1 31 __ LDA (P4),y ; (si + 0)
147c : f0 04 __ BEQ $1482 ; (nformf.s73 + 0)
.s1083:
147e : a6 58 __ LDX T9 + 0 
1480 : 90 5c __ BCC $14de ; (nformf.l75 + 0)
.s73:
1482 : a5 58 __ LDA T9 + 0 
1484 : f0 32 __ BEQ $14b8 ; (nformf.s82 + 0)
.s112:
1486 : a9 01 __ LDA #$01
1488 : 85 55 __ STA T5 + 0 
148a : 85 4f __ STA T2 + 0 
148c : a6 34 __ LDX P7 ; (str + 1)
148e : 38 __ __ SEC
.l1116:
148f : a0 01 __ LDY #$01
1491 : b1 31 __ LDA (P4),y ; (si + 0)
1493 : e5 4f __ SBC T2 + 0 
1495 : 85 51 __ STA T3 + 0 
1497 : 8a __ __ TXA
1498 : 69 ff __ ADC #$ff
149a : 85 52 __ STA T3 + 1 
149c : 38 __ __ SEC
149d : a5 58 __ LDA T9 + 0 
149f : e5 4f __ SBC T2 + 0 
14a1 : 85 53 __ STA T4 + 0 
14a3 : 8a __ __ TXA
14a4 : 69 ff __ ADC #$ff
14a6 : 85 54 __ STA T4 + 1 
14a8 : a4 33 __ LDY P6 ; (str + 0)
14aa : b1 53 __ LDA (T4 + 0),y 
14ac : 91 51 __ STA (T3 + 0),y 
14ae : e6 4f __ INC T2 + 0 
14b0 : e6 55 __ INC T5 + 0 
14b2 : a5 58 __ LDA T9 + 0 
14b4 : c5 55 __ CMP T5 + 0 
14b6 : b0 d7 __ BCS $148f ; (nformf.l1116 + 0)
.s82:
14b8 : a9 00 __ LDA #$00
14ba : 85 53 __ STA T4 + 0 
14bc : 90 08 __ BCC $14c6 ; (nformf.l83 + 0)
.s84:
14be : a9 20 __ LDA #$20
14c0 : a4 53 __ LDY T4 + 0 
14c2 : 91 33 __ STA (P6),y ; (str + 0)
14c4 : e6 53 __ INC T4 + 0 
.l83:
14c6 : a0 01 __ LDY #$01
14c8 : b1 31 __ LDA (P4),y ; (si + 0)
14ca : 38 __ __ SEC
14cb : e5 58 __ SBC T9 + 0 
14cd : 90 ef __ BCC $14be ; (nformf.s84 + 0)
.s1005:
14cf : c5 53 __ CMP T4 + 0 
14d1 : 90 02 __ BCC $14d5 ; (nformf.s74 + 0)
.s1118:
14d3 : d0 e9 __ BNE $14be ; (nformf.s84 + 0)
.s74:
14d5 : b1 31 __ LDA (P4),y ; (si + 0)
.s1001:
14d7 : 85 3b __ STA ACCU + 0 
14d9 : a9 00 __ LDA #$00
14db : 85 3c __ STA ACCU + 1 
14dd : 60 __ __ RTS
.l75:
14de : 8a __ __ TXA
14df : a0 01 __ LDY #$01
14e1 : d1 31 __ CMP (P4),y ; (si + 0)
14e3 : b0 f0 __ BCS $14d5 ; (nformf.s74 + 0)
.s76:
14e5 : a8 __ __ TAY
14e6 : a9 20 __ LDA #$20
14e8 : 91 33 __ STA (P6),y ; (str + 0)
14ea : e8 __ __ INX
14eb : 90 f1 __ BCC $14de ; (nformf.l75 + 0)
.s30:
14ed : a5 55 __ LDA T5 + 0 
14ef : c9 07 __ CMP #$07
14f1 : 90 14 __ BCC $1507 ; (nformf.s41 + 0)
.s42:
14f3 : ad 18 1b LDA $1b18 ; (fround5 + 24)
14f6 : 85 4b __ STA T1 + 0 
14f8 : ad 19 1b LDA $1b19 ; (fround5 + 25)
14fb : 85 4c __ STA T1 + 1 
14fd : ad 1a 1b LDA $1b1a ; (fround5 + 26)
1500 : 85 4d __ STA T1 + 2 
1502 : ad 1b 1b LDA $1b1b ; (fround5 + 27)
1505 : b0 15 __ BCS $151c ; (nformf.s312 + 0)
.s41:
1507 : 0a __ __ ASL
1508 : 0a __ __ ASL
1509 : aa __ __ TAX
150a : bd fc 1a LDA $1afc,x 
150d : 85 4b __ STA T1 + 0 
150f : bd fd 1a LDA $1afd,x 
1512 : 85 4c __ STA T1 + 1 
1514 : bd fe 1a LDA $1afe,x 
1517 : 85 4d __ STA T1 + 2 
1519 : bd ff 1a LDA $1aff,x 
.s312:
151c : 85 4e __ STA T1 + 3 
151e : a5 47 __ LDA T0 + 0 
1520 : 85 3b __ STA ACCU + 0 
1522 : a5 48 __ LDA T0 + 1 
1524 : 85 3c __ STA ACCU + 1 
1526 : a5 49 __ LDA T0 + 2 
1528 : 85 3d __ STA ACCU + 2 
152a : a5 4a __ LDA T0 + 3 
152c : 85 3e __ STA ACCU + 3 
152e : a2 4b __ LDX #$4b
1530 : 20 eb 15 JSR $15eb ; (freg + 4)
1533 : 20 32 16 JSR $1632 ; (faddsub + 6)
1536 : a5 3c __ LDA ACCU + 1 
1538 : 85 36 __ STA P9 ; (f + 1)
153a : a5 3d __ LDA ACCU + 2 
153c : 85 37 __ STA P10 ; (f + 2)
153e : a6 3b __ LDX ACCU + 0 
1540 : a5 3e __ LDA ACCU + 3 
1542 : 85 38 __ STA P11 ; (f + 3)
1544 : 10 03 __ BPL $1549 ; (nformf.s1019 + 0)
1546 : 4c 64 13 JMP $1364 ; (nformf.s31 + 0)
.s1019:
1549 : c9 41 __ CMP #$41
154b : d0 0d __ BNE $155a ; (nformf.s1023 + 0)
.s1020:
154d : a5 37 __ LDA P10 ; (f + 2)
154f : c9 20 __ CMP #$20
1551 : d0 07 __ BNE $155a ; (nformf.s1023 + 0)
.s1021:
1553 : a5 36 __ LDA P9 ; (f + 1)
1555 : d0 03 __ BNE $155a ; (nformf.s1023 + 0)
.s1022:
1557 : 8a __ __ TXA
1558 : f0 02 __ BEQ $155c ; (nformf.s44 + 0)
.s1023:
155a : 90 ea __ BCC $1546 ; (nformf.s312 + 42)
.s44:
155c : a9 00 __ LDA #$00
155e : 85 23 __ STA WORK + 0 
1560 : 85 24 __ STA WORK + 1 
1562 : a9 20 __ LDA #$20
1564 : 85 25 __ STA WORK + 2 
1566 : a9 41 __ LDA #$41
1568 : 85 26 __ STA WORK + 3 
156a : 20 fb 15 JSR $15fb ; (freg + 20)
156d : 20 e1 17 JSR $17e1 ; (crt_fdiv + 0)
1570 : a5 3c __ LDA ACCU + 1 
1572 : 85 36 __ STA P9 ; (f + 1)
1574 : a5 3d __ LDA ACCU + 2 
1576 : 85 37 __ STA P10 ; (f + 2)
1578 : a5 3e __ LDA ACCU + 3 
157a : 85 38 __ STA P11 ; (f + 3)
157c : a6 3b __ LDX ACCU + 0 
157e : e6 53 __ INC T4 + 0 
1580 : d0 c4 __ BNE $1546 ; (nformf.s312 + 42)
.s1121:
1582 : e6 54 __ INC T4 + 1 
1584 : 4c 64 13 JMP $1364 ; (nformf.s31 + 0)
.s7:
1587 : 85 4b __ STA T1 + 0 
1589 : a0 03 __ LDY #$03
158b : b1 31 __ LDA (P4),y ; (si + 0)
158d : 18 __ __ CLC
158e : 69 08 __ ADC #$08
1590 : a4 47 __ LDY T0 + 0 
1592 : 91 33 __ STA (P6),y ; (str + 0)
1594 : 18 __ __ CLC
1595 : a0 03 __ LDY #$03
1597 : b1 31 __ LDA (P4),y ; (si + 0)
1599 : 69 0d __ ADC #$0d
159b : a4 47 __ LDY T0 + 0 
159d : c8 __ __ INY
159e : 91 33 __ STA (P6),y ; (str + 0)
15a0 : a0 03 __ LDY #$03
15a2 : b1 31 __ LDA (P4),y ; (si + 0)
15a4 : 18 __ __ CLC
15a5 : 69 05 __ ADC #$05
15a7 : a4 4b __ LDY T1 + 0 
15a9 : 91 33 __ STA (P6),y ; (str + 0)
15ab : 18 __ __ CLC
15ac : a5 58 __ LDA T9 + 0 
15ae : 69 03 __ ADC #$03
15b0 : 85 58 __ STA T9 + 0 
15b2 : 4c 70 14 JMP $1470 ; (nformf.s9 + 0)
.s300:
15b5 : 20 cb 15 JSR $15cb ; (isinf.s0 + 0)
15b8 : aa __ __ TAX
15b9 : a9 01 __ LDA #$01
15bb : 85 58 __ STA T9 + 0 
15bd : 8a __ __ TXA
15be : d0 03 __ BNE $15c3 ; (nformf.s226 + 0)
15c0 : 4c ed 10 JMP $10ed ; (nformf.s8 + 0)
.s226:
15c3 : a9 01 __ LDA #$01
15c5 : 85 47 __ STA T0 + 0 
15c7 : a9 03 __ LDA #$03
15c9 : d0 bc __ BNE $1587 ; (nformf.s7 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
.s0:
15cb : 06 2f __ ASL P2 ; (f + 2)
15cd : a5 30 __ LDA P3 ; (f + 3)
15cf : 2a __ __ ROL
15d0 : c9 ff __ CMP #$ff
15d2 : d0 03 __ BNE $15d7 ; (isinf.s1003 + 0)
.s1002:
15d4 : a9 01 __ LDA #$01
15d6 : 60 __ __ RTS
.s1003:
15d7 : a9 00 __ LDA #$00
.s1001:
15d9 : 60 __ __ RTS
--------------------------------------------------------------------
15da : __ __ __ BYT 48 45 4c 4c 4f 20 57 4f 52 4c 44 0a 00          : HELLO WORLD..
--------------------------------------------------------------------
freg: ; freg
15e7 : b1 39 __ LDA (IP + 0),y 
15e9 : c8 __ __ INY
15ea : aa __ __ TAX
15eb : b5 00 __ LDA $00,x 
15ed : 85 23 __ STA WORK + 0 
15ef : b5 01 __ LDA $01,x 
15f1 : 85 24 __ STA WORK + 1 
15f3 : b5 02 __ LDA $02,x 
15f5 : 85 25 __ STA WORK + 2 
15f7 : b5 03 __ LDA $03,x 
15f9 : 85 26 __ STA WORK + 3 
15fb : a5 25 __ LDA WORK + 2 
15fd : 0a __ __ ASL
15fe : a5 26 __ LDA WORK + 3 
1600 : 2a __ __ ROL
1601 : 85 28 __ STA WORK + 5 
1603 : f0 06 __ BEQ $160b ; (freg + 36)
1605 : a5 25 __ LDA WORK + 2 
1607 : 09 80 __ ORA #$80
1609 : 85 25 __ STA WORK + 2 
160b : a5 3d __ LDA ACCU + 2 
160d : 0a __ __ ASL
160e : a5 3e __ LDA ACCU + 3 
1610 : 2a __ __ ROL
1611 : 85 27 __ STA WORK + 4 
1613 : f0 06 __ BEQ $161b ; (freg + 52)
1615 : a5 3d __ LDA ACCU + 2 
1617 : 09 80 __ ORA #$80
1619 : 85 3d __ STA ACCU + 2 
161b : 60 __ __ RTS
161c : 06 3e __ ASL ACCU + 3 
161e : a5 27 __ LDA WORK + 4 
1620 : 6a __ __ ROR
1621 : 85 3e __ STA ACCU + 3 
1623 : b0 06 __ BCS $162b ; (freg + 68)
1625 : a5 3d __ LDA ACCU + 2 
1627 : 29 7f __ AND #$7f
1629 : 85 3d __ STA ACCU + 2 
162b : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
162c : a5 26 __ LDA WORK + 3 
162e : 49 80 __ EOR #$80
1630 : 85 26 __ STA WORK + 3 
1632 : a9 ff __ LDA #$ff
1634 : c5 27 __ CMP WORK + 4 
1636 : f0 04 __ BEQ $163c ; (faddsub + 16)
1638 : c5 28 __ CMP WORK + 5 
163a : d0 11 __ BNE $164d ; (faddsub + 33)
163c : a5 3e __ LDA ACCU + 3 
163e : 09 7f __ ORA #$7f
1640 : 85 3e __ STA ACCU + 3 
1642 : a9 80 __ LDA #$80
1644 : 85 3d __ STA ACCU + 2 
1646 : a9 00 __ LDA #$00
1648 : 85 3b __ STA ACCU + 0 
164a : 85 3c __ STA ACCU + 1 
164c : 60 __ __ RTS
164d : 38 __ __ SEC
164e : a5 27 __ LDA WORK + 4 
1650 : e5 28 __ SBC WORK + 5 
1652 : f0 38 __ BEQ $168c ; (faddsub + 96)
1654 : aa __ __ TAX
1655 : b0 25 __ BCS $167c ; (faddsub + 80)
1657 : e0 e9 __ CPX #$e9
1659 : b0 0e __ BCS $1669 ; (faddsub + 61)
165b : a5 28 __ LDA WORK + 5 
165d : 85 27 __ STA WORK + 4 
165f : a9 00 __ LDA #$00
1661 : 85 3b __ STA ACCU + 0 
1663 : 85 3c __ STA ACCU + 1 
1665 : 85 3d __ STA ACCU + 2 
1667 : f0 23 __ BEQ $168c ; (faddsub + 96)
1669 : a5 3d __ LDA ACCU + 2 
166b : 4a __ __ LSR
166c : 66 3c __ ROR ACCU + 1 
166e : 66 3b __ ROR ACCU + 0 
1670 : e8 __ __ INX
1671 : d0 f8 __ BNE $166b ; (faddsub + 63)
1673 : 85 3d __ STA ACCU + 2 
1675 : a5 28 __ LDA WORK + 5 
1677 : 85 27 __ STA WORK + 4 
1679 : 4c 8c 16 JMP $168c ; (faddsub + 96)
167c : e0 18 __ CPX #$18
167e : b0 33 __ BCS $16b3 ; (faddsub + 135)
1680 : a5 25 __ LDA WORK + 2 
1682 : 4a __ __ LSR
1683 : 66 24 __ ROR WORK + 1 
1685 : 66 23 __ ROR WORK + 0 
1687 : ca __ __ DEX
1688 : d0 f8 __ BNE $1682 ; (faddsub + 86)
168a : 85 25 __ STA WORK + 2 
168c : a5 3e __ LDA ACCU + 3 
168e : 29 80 __ AND #$80
1690 : 85 3e __ STA ACCU + 3 
1692 : 45 26 __ EOR WORK + 3 
1694 : 30 31 __ BMI $16c7 ; (faddsub + 155)
1696 : 18 __ __ CLC
1697 : a5 3b __ LDA ACCU + 0 
1699 : 65 23 __ ADC WORK + 0 
169b : 85 3b __ STA ACCU + 0 
169d : a5 3c __ LDA ACCU + 1 
169f : 65 24 __ ADC WORK + 1 
16a1 : 85 3c __ STA ACCU + 1 
16a3 : a5 3d __ LDA ACCU + 2 
16a5 : 65 25 __ ADC WORK + 2 
16a7 : 85 3d __ STA ACCU + 2 
16a9 : 90 08 __ BCC $16b3 ; (faddsub + 135)
16ab : 66 3d __ ROR ACCU + 2 
16ad : 66 3c __ ROR ACCU + 1 
16af : 66 3b __ ROR ACCU + 0 
16b1 : e6 27 __ INC WORK + 4 
16b3 : a5 27 __ LDA WORK + 4 
16b5 : c9 ff __ CMP #$ff
16b7 : f0 83 __ BEQ $163c ; (faddsub + 16)
16b9 : 4a __ __ LSR
16ba : 05 3e __ ORA ACCU + 3 
16bc : 85 3e __ STA ACCU + 3 
16be : b0 06 __ BCS $16c6 ; (faddsub + 154)
16c0 : a5 3d __ LDA ACCU + 2 
16c2 : 29 7f __ AND #$7f
16c4 : 85 3d __ STA ACCU + 2 
16c6 : 60 __ __ RTS
16c7 : 38 __ __ SEC
16c8 : a5 3b __ LDA ACCU + 0 
16ca : e5 23 __ SBC WORK + 0 
16cc : 85 3b __ STA ACCU + 0 
16ce : a5 3c __ LDA ACCU + 1 
16d0 : e5 24 __ SBC WORK + 1 
16d2 : 85 3c __ STA ACCU + 1 
16d4 : a5 3d __ LDA ACCU + 2 
16d6 : e5 25 __ SBC WORK + 2 
16d8 : 85 3d __ STA ACCU + 2 
16da : b0 19 __ BCS $16f5 ; (faddsub + 201)
16dc : 38 __ __ SEC
16dd : a9 00 __ LDA #$00
16df : e5 3b __ SBC ACCU + 0 
16e1 : 85 3b __ STA ACCU + 0 
16e3 : a9 00 __ LDA #$00
16e5 : e5 3c __ SBC ACCU + 1 
16e7 : 85 3c __ STA ACCU + 1 
16e9 : a9 00 __ LDA #$00
16eb : e5 3d __ SBC ACCU + 2 
16ed : 85 3d __ STA ACCU + 2 
16ef : a5 3e __ LDA ACCU + 3 
16f1 : 49 80 __ EOR #$80
16f3 : 85 3e __ STA ACCU + 3 
16f5 : a5 3d __ LDA ACCU + 2 
16f7 : 30 ba __ BMI $16b3 ; (faddsub + 135)
16f9 : 05 3c __ ORA ACCU + 1 
16fb : 05 3b __ ORA ACCU + 0 
16fd : f0 0f __ BEQ $170e ; (faddsub + 226)
16ff : c6 27 __ DEC WORK + 4 
1701 : f0 0b __ BEQ $170e ; (faddsub + 226)
1703 : 06 3b __ ASL ACCU + 0 
1705 : 26 3c __ ROL ACCU + 1 
1707 : 26 3d __ ROL ACCU + 2 
1709 : 10 f4 __ BPL $16ff ; (faddsub + 211)
170b : 4c b3 16 JMP $16b3 ; (faddsub + 135)
170e : a9 00 __ LDA #$00
1710 : 85 3b __ STA ACCU + 0 
1712 : 85 3c __ STA ACCU + 1 
1714 : 85 3d __ STA ACCU + 2 
1716 : 85 3e __ STA ACCU + 3 
1718 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
1719 : a5 3b __ LDA ACCU + 0 
171b : 05 3c __ ORA ACCU + 1 
171d : 05 3d __ ORA ACCU + 2 
171f : f0 0e __ BEQ $172f ; (crt_fmul + 22)
1721 : a5 23 __ LDA WORK + 0 
1723 : 05 24 __ ORA WORK + 1 
1725 : 05 25 __ ORA WORK + 2 
1727 : d0 09 __ BNE $1732 ; (crt_fmul + 25)
1729 : 85 3b __ STA ACCU + 0 
172b : 85 3c __ STA ACCU + 1 
172d : 85 3d __ STA ACCU + 2 
172f : 85 3e __ STA ACCU + 3 
1731 : 60 __ __ RTS
1732 : a5 3e __ LDA ACCU + 3 
1734 : 45 26 __ EOR WORK + 3 
1736 : 29 80 __ AND #$80
1738 : 85 3e __ STA ACCU + 3 
173a : a9 ff __ LDA #$ff
173c : c5 27 __ CMP WORK + 4 
173e : f0 42 __ BEQ $1782 ; (crt_fmul + 105)
1740 : c5 28 __ CMP WORK + 5 
1742 : f0 3e __ BEQ $1782 ; (crt_fmul + 105)
1744 : a9 00 __ LDA #$00
1746 : 85 29 __ STA WORK + 6 
1748 : 85 2a __ STA WORK + 7 
174a : 85 2b __ STA WORK + 8 
174c : a4 3b __ LDY ACCU + 0 
174e : a5 23 __ LDA WORK + 0 
1750 : d0 06 __ BNE $1758 ; (crt_fmul + 63)
1752 : a5 24 __ LDA WORK + 1 
1754 : f0 0a __ BEQ $1760 ; (crt_fmul + 71)
1756 : d0 05 __ BNE $175d ; (crt_fmul + 68)
1758 : 20 b3 17 JSR $17b3 ; (crt_fmul8 + 0)
175b : a5 24 __ LDA WORK + 1 
175d : 20 b3 17 JSR $17b3 ; (crt_fmul8 + 0)
1760 : a5 25 __ LDA WORK + 2 
1762 : 20 b3 17 JSR $17b3 ; (crt_fmul8 + 0)
1765 : 38 __ __ SEC
1766 : a5 2b __ LDA WORK + 8 
1768 : 30 06 __ BMI $1770 ; (crt_fmul + 87)
176a : 06 29 __ ASL WORK + 6 
176c : 26 2a __ ROL WORK + 7 
176e : 2a __ __ ROL
176f : 18 __ __ CLC
1770 : 29 7f __ AND #$7f
1772 : 85 2b __ STA WORK + 8 
1774 : a5 27 __ LDA WORK + 4 
1776 : 65 28 __ ADC WORK + 5 
1778 : 90 19 __ BCC $1793 ; (crt_fmul + 122)
177a : e9 7f __ SBC #$7f
177c : b0 04 __ BCS $1782 ; (crt_fmul + 105)
177e : c9 ff __ CMP #$ff
1780 : d0 15 __ BNE $1797 ; (crt_fmul + 126)
1782 : a5 3e __ LDA ACCU + 3 
1784 : 09 7f __ ORA #$7f
1786 : 85 3e __ STA ACCU + 3 
1788 : a9 80 __ LDA #$80
178a : 85 3d __ STA ACCU + 2 
178c : a9 00 __ LDA #$00
178e : 85 3b __ STA ACCU + 0 
1790 : 85 3c __ STA ACCU + 1 
1792 : 60 __ __ RTS
1793 : e9 7e __ SBC #$7e
1795 : 90 15 __ BCC $17ac ; (crt_fmul + 147)
1797 : 4a __ __ LSR
1798 : 05 3e __ ORA ACCU + 3 
179a : 85 3e __ STA ACCU + 3 
179c : a9 00 __ LDA #$00
179e : 6a __ __ ROR
179f : 05 2b __ ORA WORK + 8 
17a1 : 85 3d __ STA ACCU + 2 
17a3 : a5 2a __ LDA WORK + 7 
17a5 : 85 3c __ STA ACCU + 1 
17a7 : a5 29 __ LDA WORK + 6 
17a9 : 85 3b __ STA ACCU + 0 
17ab : 60 __ __ RTS
17ac : a9 00 __ LDA #$00
17ae : 85 3e __ STA ACCU + 3 
17b0 : f0 d8 __ BEQ $178a ; (crt_fmul + 113)
17b2 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
17b3 : 38 __ __ SEC
17b4 : 6a __ __ ROR
17b5 : 90 1e __ BCC $17d5 ; (crt_fmul8 + 34)
17b7 : aa __ __ TAX
17b8 : 18 __ __ CLC
17b9 : 98 __ __ TYA
17ba : 65 29 __ ADC WORK + 6 
17bc : 85 29 __ STA WORK + 6 
17be : a5 2a __ LDA WORK + 7 
17c0 : 65 3c __ ADC ACCU + 1 
17c2 : 85 2a __ STA WORK + 7 
17c4 : a5 2b __ LDA WORK + 8 
17c6 : 65 3d __ ADC ACCU + 2 
17c8 : 6a __ __ ROR
17c9 : 85 2b __ STA WORK + 8 
17cb : 8a __ __ TXA
17cc : 66 2a __ ROR WORK + 7 
17ce : 66 29 __ ROR WORK + 6 
17d0 : 4a __ __ LSR
17d1 : f0 0d __ BEQ $17e0 ; (crt_fmul8 + 45)
17d3 : b0 e2 __ BCS $17b7 ; (crt_fmul8 + 4)
17d5 : 66 2b __ ROR WORK + 8 
17d7 : 66 2a __ ROR WORK + 7 
17d9 : 66 29 __ ROR WORK + 6 
17db : 4a __ __ LSR
17dc : 90 f7 __ BCC $17d5 ; (crt_fmul8 + 34)
17de : d0 d7 __ BNE $17b7 ; (crt_fmul8 + 4)
17e0 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
17e1 : a5 3b __ LDA ACCU + 0 
17e3 : 05 3c __ ORA ACCU + 1 
17e5 : 05 3d __ ORA ACCU + 2 
17e7 : d0 03 __ BNE $17ec ; (crt_fdiv + 11)
17e9 : 85 3e __ STA ACCU + 3 
17eb : 60 __ __ RTS
17ec : a5 3e __ LDA ACCU + 3 
17ee : 45 26 __ EOR WORK + 3 
17f0 : 29 80 __ AND #$80
17f2 : 85 3e __ STA ACCU + 3 
17f4 : a5 28 __ LDA WORK + 5 
17f6 : f0 62 __ BEQ $185a ; (crt_fdiv + 121)
17f8 : a5 27 __ LDA WORK + 4 
17fa : c9 ff __ CMP #$ff
17fc : f0 5c __ BEQ $185a ; (crt_fdiv + 121)
17fe : a9 00 __ LDA #$00
1800 : 85 29 __ STA WORK + 6 
1802 : 85 2a __ STA WORK + 7 
1804 : 85 2b __ STA WORK + 8 
1806 : a2 18 __ LDX #$18
1808 : a5 3b __ LDA ACCU + 0 
180a : c5 23 __ CMP WORK + 0 
180c : a5 3c __ LDA ACCU + 1 
180e : e5 24 __ SBC WORK + 1 
1810 : a5 3d __ LDA ACCU + 2 
1812 : e5 25 __ SBC WORK + 2 
1814 : 90 13 __ BCC $1829 ; (crt_fdiv + 72)
1816 : a5 3b __ LDA ACCU + 0 
1818 : e5 23 __ SBC WORK + 0 
181a : 85 3b __ STA ACCU + 0 
181c : a5 3c __ LDA ACCU + 1 
181e : e5 24 __ SBC WORK + 1 
1820 : 85 3c __ STA ACCU + 1 
1822 : a5 3d __ LDA ACCU + 2 
1824 : e5 25 __ SBC WORK + 2 
1826 : 85 3d __ STA ACCU + 2 
1828 : 38 __ __ SEC
1829 : 26 29 __ ROL WORK + 6 
182b : 26 2a __ ROL WORK + 7 
182d : 26 2b __ ROL WORK + 8 
182f : ca __ __ DEX
1830 : f0 0a __ BEQ $183c ; (crt_fdiv + 91)
1832 : 06 3b __ ASL ACCU + 0 
1834 : 26 3c __ ROL ACCU + 1 
1836 : 26 3d __ ROL ACCU + 2 
1838 : b0 dc __ BCS $1816 ; (crt_fdiv + 53)
183a : 90 cc __ BCC $1808 ; (crt_fdiv + 39)
183c : 38 __ __ SEC
183d : a5 2b __ LDA WORK + 8 
183f : 30 06 __ BMI $1847 ; (crt_fdiv + 102)
1841 : 06 29 __ ASL WORK + 6 
1843 : 26 2a __ ROL WORK + 7 
1845 : 2a __ __ ROL
1846 : 18 __ __ CLC
1847 : 29 7f __ AND #$7f
1849 : 85 2b __ STA WORK + 8 
184b : a5 27 __ LDA WORK + 4 
184d : e5 28 __ SBC WORK + 5 
184f : 90 1a __ BCC $186b ; (crt_fdiv + 138)
1851 : 18 __ __ CLC
1852 : 69 7f __ ADC #$7f
1854 : b0 04 __ BCS $185a ; (crt_fdiv + 121)
1856 : c9 ff __ CMP #$ff
1858 : d0 15 __ BNE $186f ; (crt_fdiv + 142)
185a : a5 3e __ LDA ACCU + 3 
185c : 09 7f __ ORA #$7f
185e : 85 3e __ STA ACCU + 3 
1860 : a9 80 __ LDA #$80
1862 : 85 3d __ STA ACCU + 2 
1864 : a9 00 __ LDA #$00
1866 : 85 3c __ STA ACCU + 1 
1868 : 85 3b __ STA ACCU + 0 
186a : 60 __ __ RTS
186b : 69 7f __ ADC #$7f
186d : 90 15 __ BCC $1884 ; (crt_fdiv + 163)
186f : 4a __ __ LSR
1870 : 05 3e __ ORA ACCU + 3 
1872 : 85 3e __ STA ACCU + 3 
1874 : a9 00 __ LDA #$00
1876 : 6a __ __ ROR
1877 : 05 2b __ ORA WORK + 8 
1879 : 85 3d __ STA ACCU + 2 
187b : a5 2a __ LDA WORK + 7 
187d : 85 3c __ STA ACCU + 1 
187f : a5 29 __ LDA WORK + 6 
1881 : 85 3b __ STA ACCU + 0 
1883 : 60 __ __ RTS
1884 : a9 00 __ LDA #$00
1886 : 85 3e __ STA ACCU + 3 
1888 : 85 3d __ STA ACCU + 2 
188a : 85 3c __ STA ACCU + 1 
188c : 85 3b __ STA ACCU + 0 
188e : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
188f : 24 3c __ BIT ACCU + 1 
1891 : 10 0d __ BPL $18a0 ; (divs16 + 17)
1893 : 20 ad 18 JSR $18ad ; (negaccu + 0)
1896 : 24 24 __ BIT WORK + 1 
1898 : 10 0d __ BPL $18a7 ; (divs16 + 24)
189a : 20 bb 18 JSR $18bb ; (negtmp + 0)
189d : 4c c9 18 JMP $18c9 ; (divmod + 0)
18a0 : 24 24 __ BIT WORK + 1 
18a2 : 10 f9 __ BPL $189d ; (divs16 + 14)
18a4 : 20 bb 18 JSR $18bb ; (negtmp + 0)
18a7 : 20 c9 18 JSR $18c9 ; (divmod + 0)
18aa : 4c ad 18 JMP $18ad ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
18ad : 38 __ __ SEC
18ae : a9 00 __ LDA #$00
18b0 : e5 3b __ SBC ACCU + 0 
18b2 : 85 3b __ STA ACCU + 0 
18b4 : a9 00 __ LDA #$00
18b6 : e5 3c __ SBC ACCU + 1 
18b8 : 85 3c __ STA ACCU + 1 
18ba : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
18bb : 38 __ __ SEC
18bc : a9 00 __ LDA #$00
18be : e5 23 __ SBC WORK + 0 
18c0 : 85 23 __ STA WORK + 0 
18c2 : a9 00 __ LDA #$00
18c4 : e5 24 __ SBC WORK + 1 
18c6 : 85 24 __ STA WORK + 1 
18c8 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
18c9 : a5 3c __ LDA ACCU + 1 
18cb : d0 31 __ BNE $18fe ; (divmod + 53)
18cd : a5 24 __ LDA WORK + 1 
18cf : d0 1e __ BNE $18ef ; (divmod + 38)
18d1 : 85 26 __ STA WORK + 3 
18d3 : a2 04 __ LDX #$04
18d5 : 06 3b __ ASL ACCU + 0 
18d7 : 2a __ __ ROL
18d8 : c5 23 __ CMP WORK + 0 
18da : 90 02 __ BCC $18de ; (divmod + 21)
18dc : e5 23 __ SBC WORK + 0 
18de : 26 3b __ ROL ACCU + 0 
18e0 : 2a __ __ ROL
18e1 : c5 23 __ CMP WORK + 0 
18e3 : 90 02 __ BCC $18e7 ; (divmod + 30)
18e5 : e5 23 __ SBC WORK + 0 
18e7 : 26 3b __ ROL ACCU + 0 
18e9 : ca __ __ DEX
18ea : d0 eb __ BNE $18d7 ; (divmod + 14)
18ec : 85 25 __ STA WORK + 2 
18ee : 60 __ __ RTS
18ef : a5 3b __ LDA ACCU + 0 
18f1 : 85 25 __ STA WORK + 2 
18f3 : a5 3c __ LDA ACCU + 1 
18f5 : 85 26 __ STA WORK + 3 
18f7 : a9 00 __ LDA #$00
18f9 : 85 3b __ STA ACCU + 0 
18fb : 85 3c __ STA ACCU + 1 
18fd : 60 __ __ RTS
18fe : a5 24 __ LDA WORK + 1 
1900 : d0 1f __ BNE $1921 ; (divmod + 88)
1902 : a5 23 __ LDA WORK + 0 
1904 : 30 1b __ BMI $1921 ; (divmod + 88)
1906 : a9 00 __ LDA #$00
1908 : 85 26 __ STA WORK + 3 
190a : a2 10 __ LDX #$10
190c : 06 3b __ ASL ACCU + 0 
190e : 26 3c __ ROL ACCU + 1 
1910 : 2a __ __ ROL
1911 : c5 23 __ CMP WORK + 0 
1913 : 90 02 __ BCC $1917 ; (divmod + 78)
1915 : e5 23 __ SBC WORK + 0 
1917 : 26 3b __ ROL ACCU + 0 
1919 : 26 3c __ ROL ACCU + 1 
191b : ca __ __ DEX
191c : d0 f2 __ BNE $1910 ; (divmod + 71)
191e : 85 25 __ STA WORK + 2 
1920 : 60 __ __ RTS
1921 : a9 00 __ LDA #$00
1923 : 85 25 __ STA WORK + 2 
1925 : 85 26 __ STA WORK + 3 
1927 : 84 22 __ STY $22 
1929 : a0 10 __ LDY #$10
192b : 18 __ __ CLC
192c : 26 3b __ ROL ACCU + 0 
192e : 26 3c __ ROL ACCU + 1 
1930 : 26 25 __ ROL WORK + 2 
1932 : 26 26 __ ROL WORK + 3 
1934 : 38 __ __ SEC
1935 : a5 25 __ LDA WORK + 2 
1937 : e5 23 __ SBC WORK + 0 
1939 : aa __ __ TAX
193a : a5 26 __ LDA WORK + 3 
193c : e5 24 __ SBC WORK + 1 
193e : 90 04 __ BCC $1944 ; (divmod + 123)
1940 : 86 25 __ STX WORK + 2 
1942 : 85 26 __ STA WORK + 3 
1944 : 88 __ __ DEY
1945 : d0 e5 __ BNE $192c ; (divmod + 99)
1947 : 26 3b __ ROL ACCU + 0 
1949 : 26 3c __ ROL ACCU + 1 
194b : a4 22 __ LDY $22 
194d : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
194e : 24 3c __ BIT ACCU + 1 
1950 : 10 10 __ BPL $1962 ; (mods16 + 20)
1952 : 20 ad 18 JSR $18ad ; (negaccu + 0)
1955 : 24 24 __ BIT WORK + 1 
1957 : 10 03 __ BPL $195c ; (mods16 + 14)
1959 : 20 bb 18 JSR $18bb ; (negtmp + 0)
195c : 20 c9 18 JSR $18c9 ; (divmod + 0)
195f : 4c 6d 19 JMP $196d ; (negtmpb + 0)
1962 : 24 24 __ BIT WORK + 1 
1964 : 10 03 __ BPL $1969 ; (mods16 + 27)
1966 : 20 bb 18 JSR $18bb ; (negtmp + 0)
1969 : 4c c9 18 JMP $18c9 ; (divmod + 0)
196c : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
196d : 38 __ __ SEC
196e : a9 00 __ LDA #$00
1970 : e5 25 __ SBC WORK + 2 
1972 : 85 25 __ STA WORK + 2 
1974 : a9 00 __ LDA #$00
1976 : e5 26 __ SBC WORK + 3 
1978 : 85 26 __ STA WORK + 3 
197a : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
197b : 20 0b 16 JSR $160b ; (freg + 36)
197e : a5 27 __ LDA WORK + 4 
1980 : c9 7f __ CMP #$7f
1982 : b0 07 __ BCS $198b ; (f32_to_i16 + 16)
1984 : a9 00 __ LDA #$00
1986 : 85 3b __ STA ACCU + 0 
1988 : 85 3c __ STA ACCU + 1 
198a : 60 __ __ RTS
198b : 38 __ __ SEC
198c : e9 8e __ SBC #$8e
198e : 90 16 __ BCC $19a6 ; (f32_to_i16 + 43)
1990 : 24 3e __ BIT ACCU + 3 
1992 : 30 09 __ BMI $199d ; (f32_to_i16 + 34)
1994 : a9 ff __ LDA #$ff
1996 : 85 3b __ STA ACCU + 0 
1998 : a9 7f __ LDA #$7f
199a : 85 3c __ STA ACCU + 1 
199c : 60 __ __ RTS
199d : a9 00 __ LDA #$00
199f : 85 3b __ STA ACCU + 0 
19a1 : a9 80 __ LDA #$80
19a3 : 85 3c __ STA ACCU + 1 
19a5 : 60 __ __ RTS
19a6 : aa __ __ TAX
19a7 : 46 3d __ LSR ACCU + 2 
19a9 : 66 3c __ ROR ACCU + 1 
19ab : e8 __ __ INX
19ac : d0 f9 __ BNE $19a7 ; (f32_to_i16 + 44)
19ae : 24 3e __ BIT ACCU + 3 
19b0 : 10 0e __ BPL $19c0 ; (f32_to_i16 + 69)
19b2 : 38 __ __ SEC
19b3 : a9 00 __ LDA #$00
19b5 : e5 3c __ SBC ACCU + 1 
19b7 : 85 3b __ STA ACCU + 0 
19b9 : a9 00 __ LDA #$00
19bb : e5 3d __ SBC ACCU + 2 
19bd : 85 3c __ STA ACCU + 1 
19bf : 60 __ __ RTS
19c0 : a5 3c __ LDA ACCU + 1 
19c2 : 85 3b __ STA ACCU + 0 
19c4 : a5 3d __ LDA ACCU + 2 
19c6 : 85 3c __ STA ACCU + 1 
19c8 : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
19c9 : 24 3c __ BIT ACCU + 1 
19cb : 30 03 __ BMI $19d0 ; (sint16_to_float + 7)
19cd : 4c e7 19 JMP $19e7 ; (uint16_to_float + 0)
19d0 : 38 __ __ SEC
19d1 : a9 00 __ LDA #$00
19d3 : e5 3b __ SBC ACCU + 0 
19d5 : 85 3b __ STA ACCU + 0 
19d7 : a9 00 __ LDA #$00
19d9 : e5 3c __ SBC ACCU + 1 
19db : 85 3c __ STA ACCU + 1 
19dd : 20 e7 19 JSR $19e7 ; (uint16_to_float + 0)
19e0 : a5 3e __ LDA ACCU + 3 
19e2 : 09 80 __ ORA #$80
19e4 : 85 3e __ STA ACCU + 3 
19e6 : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
19e7 : a5 3b __ LDA ACCU + 0 
19e9 : 05 3c __ ORA ACCU + 1 
19eb : d0 05 __ BNE $19f2 ; (uint16_to_float + 11)
19ed : 85 3d __ STA ACCU + 2 
19ef : 85 3e __ STA ACCU + 3 
19f1 : 60 __ __ RTS
19f2 : a2 8e __ LDX #$8e
19f4 : a5 3c __ LDA ACCU + 1 
19f6 : 30 06 __ BMI $19fe ; (uint16_to_float + 23)
19f8 : ca __ __ DEX
19f9 : 06 3b __ ASL ACCU + 0 
19fb : 2a __ __ ROL
19fc : 10 fa __ BPL $19f8 ; (uint16_to_float + 17)
19fe : 29 7f __ AND #$7f
1a00 : 85 3d __ STA ACCU + 2 
1a02 : a5 3b __ LDA ACCU + 0 
1a04 : 85 3c __ STA ACCU + 1 
1a06 : 8a __ __ TXA
1a07 : 4a __ __ LSR
1a08 : 85 3e __ STA ACCU + 3 
1a0a : a9 00 __ LDA #$00
1a0c : 85 3b __ STA ACCU + 0 
1a0e : 6a __ __ ROR
1a0f : 05 3d __ ORA ACCU + 2 
1a11 : 85 3d __ STA ACCU + 2 
1a13 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
1a14 : 84 22 __ STY $22 
1a16 : a0 20 __ LDY #$20
1a18 : a9 00 __ LDA #$00
1a1a : 85 27 __ STA WORK + 4 
1a1c : 85 28 __ STA WORK + 5 
1a1e : 85 29 __ STA WORK + 6 
1a20 : 85 2a __ STA WORK + 7 
1a22 : a5 25 __ LDA WORK + 2 
1a24 : 05 26 __ ORA WORK + 3 
1a26 : d0 78 __ BNE $1aa0 ; (divmod32 + 140)
1a28 : a5 24 __ LDA WORK + 1 
1a2a : d0 27 __ BNE $1a53 ; (divmod32 + 63)
1a2c : 18 __ __ CLC
1a2d : 26 3b __ ROL ACCU + 0 
1a2f : 26 3c __ ROL ACCU + 1 
1a31 : 26 3d __ ROL ACCU + 2 
1a33 : 26 3e __ ROL ACCU + 3 
1a35 : 2a __ __ ROL
1a36 : 90 05 __ BCC $1a3d ; (divmod32 + 41)
1a38 : e5 23 __ SBC WORK + 0 
1a3a : 38 __ __ SEC
1a3b : b0 06 __ BCS $1a43 ; (divmod32 + 47)
1a3d : c5 23 __ CMP WORK + 0 
1a3f : 90 02 __ BCC $1a43 ; (divmod32 + 47)
1a41 : e5 23 __ SBC WORK + 0 
1a43 : 88 __ __ DEY
1a44 : d0 e7 __ BNE $1a2d ; (divmod32 + 25)
1a46 : 85 27 __ STA WORK + 4 
1a48 : 26 3b __ ROL ACCU + 0 
1a4a : 26 3c __ ROL ACCU + 1 
1a4c : 26 3d __ ROL ACCU + 2 
1a4e : 26 3e __ ROL ACCU + 3 
1a50 : a4 22 __ LDY $22 
1a52 : 60 __ __ RTS
1a53 : a5 3e __ LDA ACCU + 3 
1a55 : d0 10 __ BNE $1a67 ; (divmod32 + 83)
1a57 : a6 3d __ LDX ACCU + 2 
1a59 : 86 3e __ STX ACCU + 3 
1a5b : a6 3c __ LDX ACCU + 1 
1a5d : 86 3d __ STX ACCU + 2 
1a5f : a6 3b __ LDX ACCU + 0 
1a61 : 86 3c __ STX ACCU + 1 
1a63 : 85 3b __ STA ACCU + 0 
1a65 : a0 18 __ LDY #$18
1a67 : 18 __ __ CLC
1a68 : 26 3b __ ROL ACCU + 0 
1a6a : 26 3c __ ROL ACCU + 1 
1a6c : 26 3d __ ROL ACCU + 2 
1a6e : 26 3e __ ROL ACCU + 3 
1a70 : 26 27 __ ROL WORK + 4 
1a72 : 26 28 __ ROL WORK + 5 
1a74 : 90 0c __ BCC $1a82 ; (divmod32 + 110)
1a76 : a5 27 __ LDA WORK + 4 
1a78 : e5 23 __ SBC WORK + 0 
1a7a : aa __ __ TAX
1a7b : a5 28 __ LDA WORK + 5 
1a7d : e5 24 __ SBC WORK + 1 
1a7f : 38 __ __ SEC
1a80 : b0 0c __ BCS $1a8e ; (divmod32 + 122)
1a82 : 38 __ __ SEC
1a83 : a5 27 __ LDA WORK + 4 
1a85 : e5 23 __ SBC WORK + 0 
1a87 : aa __ __ TAX
1a88 : a5 28 __ LDA WORK + 5 
1a8a : e5 24 __ SBC WORK + 1 
1a8c : 90 04 __ BCC $1a92 ; (divmod32 + 126)
1a8e : 86 27 __ STX WORK + 4 
1a90 : 85 28 __ STA WORK + 5 
1a92 : 88 __ __ DEY
1a93 : d0 d3 __ BNE $1a68 ; (divmod32 + 84)
1a95 : 26 3b __ ROL ACCU + 0 
1a97 : 26 3c __ ROL ACCU + 1 
1a99 : 26 3d __ ROL ACCU + 2 
1a9b : 26 3e __ ROL ACCU + 3 
1a9d : a4 22 __ LDY $22 
1a9f : 60 __ __ RTS
1aa0 : a0 10 __ LDY #$10
1aa2 : a5 3e __ LDA ACCU + 3 
1aa4 : 85 28 __ STA WORK + 5 
1aa6 : a5 3d __ LDA ACCU + 2 
1aa8 : 85 27 __ STA WORK + 4 
1aaa : a9 00 __ LDA #$00
1aac : 85 3d __ STA ACCU + 2 
1aae : 85 3e __ STA ACCU + 3 
1ab0 : 18 __ __ CLC
1ab1 : 26 3b __ ROL ACCU + 0 
1ab3 : 26 3c __ ROL ACCU + 1 
1ab5 : 26 27 __ ROL WORK + 4 
1ab7 : 26 28 __ ROL WORK + 5 
1ab9 : 26 29 __ ROL WORK + 6 
1abb : 26 2a __ ROL WORK + 7 
1abd : a5 27 __ LDA WORK + 4 
1abf : c5 23 __ CMP WORK + 0 
1ac1 : a5 28 __ LDA WORK + 5 
1ac3 : e5 24 __ SBC WORK + 1 
1ac5 : a5 29 __ LDA WORK + 6 
1ac7 : e5 25 __ SBC WORK + 2 
1ac9 : aa __ __ TAX
1aca : a5 2a __ LDA WORK + 7 
1acc : e5 26 __ SBC WORK + 3 
1ace : 90 11 __ BCC $1ae1 ; (divmod32 + 205)
1ad0 : 86 29 __ STX WORK + 6 
1ad2 : 85 2a __ STA WORK + 7 
1ad4 : a5 27 __ LDA WORK + 4 
1ad6 : e5 23 __ SBC WORK + 0 
1ad8 : 85 27 __ STA WORK + 4 
1ada : a5 28 __ LDA WORK + 5 
1adc : e5 24 __ SBC WORK + 1 
1ade : 85 28 __ STA WORK + 5 
1ae0 : 38 __ __ SEC
1ae1 : 88 __ __ DEY
1ae2 : d0 cd __ BNE $1ab1 ; (divmod32 + 157)
1ae4 : 26 3b __ ROL ACCU + 0 
1ae6 : 26 3c __ ROL ACCU + 1 
1ae8 : a4 22 __ LDY $22 
1aea : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
1aeb : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
1aec : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
fround5:
1b00 : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
1b10 : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
