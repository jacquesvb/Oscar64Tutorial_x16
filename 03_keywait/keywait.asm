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
080e : 8e 7b 1b STX $1b7b ; (spentry + 0)
0811 : a2 1b __ LDX #$1b
0813 : a0 99 __ LDY #$99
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
082a : c0 99 __ CPY #$99
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 a4 __ LDA #$a4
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
0880 : a2 03 __ LDX #$03
0882 : b5 67 __ LDA T0 + 0,x 
0884 : 9d a6 9e STA $9ea6,x ; (main@stack + 0)
0887 : ca __ __ DEX
0888 : 10 f8 __ BPL $0882 ; (main.s1000 + 2)
088a : 38 __ __ SEC
088b : a5 43 __ LDA SP + 0 
088d : e9 08 __ SBC #$08
088f : 85 43 __ STA SP + 0 
0891 : b0 02 __ BCS $0895 ; (main.s0 + 0)
0893 : c6 44 __ DEC SP + 1 
.s0:
0895 : 20 f5 08 JSR $08f5 ; (getchx.s0 + 0)
0898 : aa __ __ TAX
0899 : d0 3e __ BNE $08d9 ; (main.s4 + 0)
.s9:
089b : 85 67 __ STA T0 + 0 
089d : 85 68 __ STA T0 + 1 
089f : 85 69 __ STA T0 + 2 
08a1 : 85 6a __ STA T0 + 3 
.l3:
08a3 : a9 60 __ LDA #$60
08a5 : a0 02 __ LDY #$02
08a7 : 91 43 __ STA (SP + 0),y 
08a9 : a9 16 __ LDA #$16
08ab : c8 __ __ INY
08ac : 91 43 __ STA (SP + 0),y 
08ae : a5 67 __ LDA T0 + 0 
08b0 : c8 __ __ INY
08b1 : 91 43 __ STA (SP + 0),y 
08b3 : a5 68 __ LDA T0 + 1 
08b5 : c8 __ __ INY
08b6 : 91 43 __ STA (SP + 0),y 
08b8 : a5 69 __ LDA T0 + 2 
08ba : c8 __ __ INY
08bb : 91 43 __ STA (SP + 0),y 
08bd : a5 6a __ LDA T0 + 3 
08bf : c8 __ __ INY
08c0 : 91 43 __ STA (SP + 0),y 
08c2 : 20 31 09 JSR $0931 ; (printf.s0 + 0)
08c5 : e6 67 __ INC T0 + 0 
08c7 : d0 0a __ BNE $08d3 ; (main.s1004 + 0)
.s1006:
08c9 : e6 68 __ INC T0 + 1 
08cb : d0 06 __ BNE $08d3 ; (main.s1004 + 0)
.s1005:
08cd : e6 69 __ INC T0 + 2 
08cf : d0 02 __ BNE $08d3 ; (main.s1004 + 0)
.s1003:
08d1 : e6 6a __ INC T0 + 3 
.s1004:
08d3 : 20 f5 08 JSR $08f5 ; (getchx.s0 + 0)
08d6 : aa __ __ TAX
08d7 : f0 ca __ BEQ $08a3 ; (main.l3 + 0)
.s4:
08d9 : a9 00 __ LDA #$00
08db : 85 3b __ STA ACCU + 0 
08dd : 85 3c __ STA ACCU + 1 
.s1001:
08df : 18 __ __ CLC
08e0 : a5 43 __ LDA SP + 0 
08e2 : 69 08 __ ADC #$08
08e4 : 85 43 __ STA SP + 0 
08e6 : 90 02 __ BCC $08ea ; (main.s1001 + 11)
08e8 : e6 44 __ INC SP + 1 
08ea : a2 03 __ LDX #$03
08ec : bd a6 9e LDA $9ea6,x ; (main@stack + 0)
08ef : 95 67 __ STA T0 + 0,x 
08f1 : ca __ __ DEX
08f2 : 10 f8 __ BPL $08ec ; (main.s1001 + 13)
08f4 : 60 __ __ RTS
--------------------------------------------------------------------
getchx: ; getchx()->u8
.s0:
08f5 : 20 e4 ff JSR $ffe4 
08f8 : 85 3b __ STA ACCU + 0 
08fa : a5 3b __ LDA ACCU + 0 
08fc : 4c ff 08 JMP $08ff ; (convch.s0 + 0)
--------------------------------------------------------------------
convch: ; convch(u8)->u8
.s0:
08ff : a8 __ __ TAY
0900 : ad 7c 1b LDA $1b7c ; (giocharmap + 0)
0903 : f0 27 __ BEQ $092c ; (convch.s3 + 0)
.s1:
0905 : c0 0d __ CPY #$0d
0907 : d0 03 __ BNE $090c ; (convch.s5 + 0)
.s4:
0909 : a9 0a __ LDA #$0a
.s1001:
090b : 60 __ __ RTS
.s5:
090c : c9 02 __ CMP #$02
090e : 90 1c __ BCC $092c ; (convch.s3 + 0)
.s7:
0910 : 98 __ __ TYA
0911 : c0 41 __ CPY #$41
0913 : 90 17 __ BCC $092c ; (convch.s3 + 0)
.s13:
0915 : c9 db __ CMP #$db
0917 : b0 13 __ BCS $092c ; (convch.s3 + 0)
.s10:
0919 : c9 c1 __ CMP #$c1
091b : 90 03 __ BCC $0920 ; (convch.s16 + 0)
.s14:
091d : 49 a0 __ EOR #$a0
091f : a8 __ __ TAY
.s16:
0920 : c9 7b __ CMP #$7b
0922 : b0 08 __ BCS $092c ; (convch.s3 + 0)
.s20:
0924 : c9 61 __ CMP #$61
0926 : b0 06 __ BCS $092e ; (convch.s17 + 0)
.s21:
0928 : c9 5b __ CMP #$5b
092a : 90 02 __ BCC $092e ; (convch.s17 + 0)
.s3:
092c : 98 __ __ TYA
092d : 60 __ __ RTS
.s17:
092e : 49 20 __ EOR #$20
0930 : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
.s0:
0931 : a9 01 __ LDA #$01
0933 : 8d ff 9e STA $9eff ; (sstack + 7)
0936 : a9 ac __ LDA #$ac
0938 : 8d f9 9e STA $9ef9 ; (sstack + 1)
093b : a9 9e __ LDA #$9e
093d : 8d fa 9e STA $9efa ; (sstack + 2)
0940 : a0 02 __ LDY #$02
0942 : b1 43 __ LDA (SP + 0),y 
0944 : 8d fb 9e STA $9efb ; (sstack + 3)
0947 : c8 __ __ INY
0948 : b1 43 __ LDA (SP + 0),y 
094a : 8d fc 9e STA $9efc ; (sstack + 4)
094d : 18 __ __ CLC
094e : a5 43 __ LDA SP + 0 
0950 : 69 04 __ ADC #$04
0952 : 8d fd 9e STA $9efd ; (sstack + 5)
0955 : a5 44 __ LDA SP + 1 
0957 : 69 00 __ ADC #$00
0959 : 8d fe 9e STA $9efe ; (sstack + 6)
095c : 4c 5f 09 JMP $095f ; (sformat.s0 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
.s0:
095f : ad fb 9e LDA $9efb ; (sstack + 3)
0962 : 85 5f __ STA T3 + 0 
0964 : a9 00 __ LDA #$00
0966 : 85 5d __ STA T2 + 0 
0968 : ad fc 9e LDA $9efc ; (sstack + 4)
096b : 85 60 __ STA T3 + 1 
096d : ad f9 9e LDA $9ef9 ; (sstack + 1)
0970 : 85 61 __ STA T4 + 0 
0972 : ad fa 9e LDA $9efa ; (sstack + 2)
0975 : 85 62 __ STA T4 + 1 
.l1:
0977 : a0 00 __ LDY #$00
0979 : b1 5f __ LDA (T3 + 0),y 
097b : d0 2c __ BNE $09a9 ; (sformat.s2 + 0)
.s3:
097d : a4 5d __ LDY T2 + 0 
097f : 91 61 __ STA (T4 + 0),y 
0981 : 98 __ __ TYA
0982 : f0 1e __ BEQ $09a2 ; (sformat.s1007 + 0)
.s92:
0984 : ad ff 9e LDA $9eff ; (sstack + 7)
0987 : d0 0e __ BNE $0997 ; (sformat.s94 + 0)
.s95:
0989 : 98 __ __ TYA
098a : 18 __ __ CLC
098b : 65 61 __ ADC T4 + 0 
098d : aa __ __ TAX
098e : a5 62 __ LDA T4 + 1 
0990 : 69 00 __ ADC #$00
.s1001:
0992 : 86 3b __ STX ACCU + 0 ; (buff + 1)
0994 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0996 : 60 __ __ RTS
.s94:
0997 : a5 61 __ LDA T4 + 0 
0999 : 85 2e __ STA P1 
099b : a5 62 __ LDA T4 + 1 
099d : 85 2f __ STA P2 
099f : 20 bd 0d JSR $0dbd ; (puts.l1 + 0)
.s1007:
09a2 : a5 62 __ LDA T4 + 1 
09a4 : a6 61 __ LDX T4 + 0 
09a6 : 4c 92 09 JMP $0992 ; (sformat.s1001 + 0)
.s2:
09a9 : c9 25 __ CMP #$25
09ab : f0 3e __ BEQ $09eb ; (sformat.s4 + 0)
.s5:
09ad : a4 5d __ LDY T2 + 0 
09af : 91 61 __ STA (T4 + 0),y 
09b1 : e6 5f __ INC T3 + 0 
09b3 : d0 02 __ BNE $09b7 ; (sformat.s1040 + 0)
.s1039:
09b5 : e6 60 __ INC T3 + 1 
.s1040:
09b7 : c8 __ __ INY
09b8 : 84 5d __ STY T2 + 0 
09ba : 98 __ __ TYA
09bb : c0 28 __ CPY #$28
09bd : 90 b8 __ BCC $0977 ; (sformat.l1 + 0)
.s89:
09bf : 85 47 __ STA T0 + 0 
09c1 : a9 00 __ LDA #$00
09c3 : 85 5d __ STA T2 + 0 
09c5 : ad ff 9e LDA $9eff ; (sstack + 7)
09c8 : f0 14 __ BEQ $09de ; (sformat.s91 + 0)
.s90:
09ca : a5 61 __ LDA T4 + 0 
09cc : 85 2e __ STA P1 
09ce : a5 62 __ LDA T4 + 1 
09d0 : 85 2f __ STA P2 
09d2 : a9 00 __ LDA #$00
09d4 : a4 47 __ LDY T0 + 0 
09d6 : 91 2e __ STA (P1),y 
09d8 : 20 bd 0d JSR $0dbd ; (puts.l1 + 0)
09db : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s91:
09de : 18 __ __ CLC
09df : a5 61 __ LDA T4 + 0 
09e1 : 65 47 __ ADC T0 + 0 
09e3 : 85 61 __ STA T4 + 0 
09e5 : 90 90 __ BCC $0977 ; (sformat.l1 + 0)
.s1042:
09e7 : e6 62 __ INC T4 + 1 
09e9 : b0 8c __ BCS $0977 ; (sformat.l1 + 0)
.s4:
09eb : a5 5d __ LDA T2 + 0 
09ed : f0 27 __ BEQ $0a16 ; (sformat.s7 + 0)
.s6:
09ef : 84 5d __ STY T2 + 0 
09f1 : 85 47 __ STA T0 + 0 
09f3 : ad ff 9e LDA $9eff ; (sstack + 7)
09f6 : f0 13 __ BEQ $0a0b ; (sformat.s9 + 0)
.s8:
09f8 : a5 61 __ LDA T4 + 0 
09fa : 85 2e __ STA P1 
09fc : a5 62 __ LDA T4 + 1 
09fe : 85 2f __ STA P2 
0a00 : 98 __ __ TYA
0a01 : a4 47 __ LDY T0 + 0 
0a03 : 91 2e __ STA (P1),y 
0a05 : 20 bd 0d JSR $0dbd ; (puts.l1 + 0)
0a08 : 4c 16 0a JMP $0a16 ; (sformat.s7 + 0)
.s9:
0a0b : 18 __ __ CLC
0a0c : a5 61 __ LDA T4 + 0 
0a0e : 65 47 __ ADC T0 + 0 
0a10 : 85 61 __ STA T4 + 0 
0a12 : 90 02 __ BCC $0a16 ; (sformat.s7 + 0)
.s1037:
0a14 : e6 62 __ INC T4 + 1 
.s7:
0a16 : a9 00 __ LDA #$00
0a18 : 8d e3 9e STA $9ee3 ; (si + 5)
0a1b : 8d e4 9e STA $9ee4 ; (si + 6)
0a1e : 8d e5 9e STA $9ee5 ; (si + 7)
0a21 : 8d e6 9e STA $9ee6 ; (si + 8)
0a24 : a9 0a __ LDA #$0a
0a26 : 8d e2 9e STA $9ee2 ; (si + 4)
0a29 : a0 01 __ LDY #$01
0a2b : b1 5f __ LDA (T3 + 0),y 
0a2d : a2 20 __ LDX #$20
0a2f : 8e de 9e STX $9ede ; (si + 0)
0a32 : a2 00 __ LDX #$00
0a34 : 8e df 9e STX $9edf ; (si + 1)
0a37 : ca __ __ DEX
0a38 : 8e e0 9e STX $9ee0 ; (si + 2)
0a3b : aa __ __ TAX
0a3c : a9 02 __ LDA #$02
0a3e : d0 07 __ BNE $0a47 ; (sformat.l10 + 0)
.s392:
0a40 : a0 00 __ LDY #$00
0a42 : b1 5f __ LDA (T3 + 0),y 
0a44 : aa __ __ TAX
0a45 : a9 01 __ LDA #$01
.l10:
0a47 : 18 __ __ CLC
0a48 : 65 5f __ ADC T3 + 0 
0a4a : 85 5f __ STA T3 + 0 
0a4c : 90 02 __ BCC $0a50 ; (sformat.s1026 + 0)
.s1025:
0a4e : e6 60 __ INC T3 + 1 
.s1026:
0a50 : 8a __ __ TXA
0a51 : e0 2b __ CPX #$2b
0a53 : d0 07 __ BNE $0a5c ; (sformat.s13 + 0)
.s12:
0a55 : a9 01 __ LDA #$01
0a57 : 8d e4 9e STA $9ee4 ; (si + 6)
0a5a : d0 e4 __ BNE $0a40 ; (sformat.s392 + 0)
.s13:
0a5c : c9 30 __ CMP #$30
0a5e : d0 06 __ BNE $0a66 ; (sformat.s15 + 0)
.s14:
0a60 : 8d de 9e STA $9ede ; (si + 0)
0a63 : 4c 40 0a JMP $0a40 ; (sformat.s392 + 0)
.s15:
0a66 : c9 23 __ CMP #$23
0a68 : d0 07 __ BNE $0a71 ; (sformat.s17 + 0)
.s16:
0a6a : a9 01 __ LDA #$01
0a6c : 8d e6 9e STA $9ee6 ; (si + 8)
0a6f : d0 cf __ BNE $0a40 ; (sformat.s392 + 0)
.s17:
0a71 : c9 2d __ CMP #$2d
0a73 : d0 07 __ BNE $0a7c ; (sformat.s11 + 0)
.s18:
0a75 : a9 01 __ LDA #$01
0a77 : 8d e5 9e STA $9ee5 ; (si + 7)
0a7a : d0 c4 __ BNE $0a40 ; (sformat.s392 + 0)
.s11:
0a7c : 85 63 __ STA T5 + 0 
0a7e : c9 30 __ CMP #$30
0a80 : 90 3c __ BCC $0abe ; (sformat.s20 + 0)
.s21:
0a82 : c9 3a __ CMP #$3a
0a84 : b0 38 __ BCS $0abe ; (sformat.s20 + 0)
.s19:
0a86 : a9 00 __ LDA #$00
0a88 : 85 5b __ STA T1 + 0 
.l23:
0a8a : a5 5b __ LDA T1 + 0 
0a8c : 0a __ __ ASL
0a8d : 85 3b __ STA ACCU + 0 ; (buff + 1)
0a8f : a9 00 __ LDA #$00
0a91 : 2a __ __ ROL
0a92 : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0a94 : 2a __ __ ROL
0a95 : aa __ __ TAX
0a96 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0a98 : 65 5b __ ADC T1 + 0 
0a9a : 0a __ __ ASL
0a9b : 18 __ __ CLC
0a9c : 65 63 __ ADC T5 + 0 
0a9e : 38 __ __ SEC
0a9f : e9 30 __ SBC #$30
0aa1 : 85 5b __ STA T1 + 0 
0aa3 : a0 00 __ LDY #$00
0aa5 : b1 5f __ LDA (T3 + 0),y 
0aa7 : 85 63 __ STA T5 + 0 
0aa9 : e6 5f __ INC T3 + 0 
0aab : d0 02 __ BNE $0aaf ; (sformat.s1036 + 0)
.s1035:
0aad : e6 60 __ INC T3 + 1 
.s1036:
0aaf : c9 30 __ CMP #$30
0ab1 : 90 04 __ BCC $0ab7 ; (sformat.s1023 + 0)
.s25:
0ab3 : c9 3a __ CMP #$3a
0ab5 : 90 d3 __ BCC $0a8a ; (sformat.l23 + 0)
.s1023:
0ab7 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0ab9 : a6 5b __ LDX T1 + 0 
0abb : 8e df 9e STX $9edf ; (si + 1)
.s20:
0abe : c9 2e __ CMP #$2e
0ac0 : d0 3b __ BNE $0afd ; (sformat.s27 + 0)
.s26:
0ac2 : a9 00 __ LDA #$00
0ac4 : a6 3c __ LDX ACCU + 1 ; (fmt + 0)
0ac6 : 4c e0 0a JMP $0ae0 ; (sformat.l366 + 0)
.s29:
0ac9 : a5 47 __ LDA T0 + 0 
0acb : 0a __ __ ASL
0acc : 85 3b __ STA ACCU + 0 ; (buff + 1)
0ace : 98 __ __ TYA
0acf : 2a __ __ ROL
0ad0 : 06 3b __ ASL ACCU + 0 ; (buff + 1)
0ad2 : 2a __ __ ROL
0ad3 : aa __ __ TAX
0ad4 : 18 __ __ CLC
0ad5 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0ad7 : 65 47 __ ADC T0 + 0 
0ad9 : 0a __ __ ASL
0ada : 18 __ __ CLC
0adb : 65 63 __ ADC T5 + 0 
0add : 38 __ __ SEC
0ade : e9 30 __ SBC #$30
.l366:
0ae0 : 85 47 __ STA T0 + 0 
0ae2 : a0 00 __ LDY #$00
0ae4 : b1 5f __ LDA (T3 + 0),y 
0ae6 : 85 63 __ STA T5 + 0 
0ae8 : e6 5f __ INC T3 + 0 
0aea : d0 02 __ BNE $0aee ; (sformat.s1028 + 0)
.s1027:
0aec : e6 60 __ INC T3 + 1 
.s1028:
0aee : c9 30 __ CMP #$30
0af0 : 90 04 __ BCC $0af6 ; (sformat.s1021 + 0)
.s31:
0af2 : c9 3a __ CMP #$3a
0af4 : 90 d3 __ BCC $0ac9 ; (sformat.s29 + 0)
.s1021:
0af6 : 86 3c __ STX ACCU + 1 ; (fmt + 0)
0af8 : a6 47 __ LDX T0 + 0 
0afa : 8e e0 9e STX $9ee0 ; (si + 2)
.s27:
0afd : c9 64 __ CMP #$64
0aff : f0 0c __ BEQ $0b0d ; (sformat.s32 + 0)
.s36:
0b01 : c9 44 __ CMP #$44
0b03 : f0 08 __ BEQ $0b0d ; (sformat.s32 + 0)
.s35:
0b05 : c9 69 __ CMP #$69
0b07 : f0 04 __ BEQ $0b0d ; (sformat.s32 + 0)
.s34:
0b09 : c9 49 __ CMP #$49
0b0b : d0 07 __ BNE $0b14 ; (sformat.s33 + 0)
.s32:
0b0d : a9 01 __ LDA #$01
.s1005:
0b0f : 85 33 __ STA P6 
0b11 : 4c 83 0d JMP $0d83 ; (sformat.s389 + 0)
.s33:
0b14 : c9 75 __ CMP #$75
0b16 : f0 04 __ BEQ $0b1c ; (sformat.s37 + 0)
.s39:
0b18 : c9 55 __ CMP #$55
0b1a : d0 04 __ BNE $0b20 ; (sformat.s38 + 0)
.s37:
0b1c : a9 00 __ LDA #$00
0b1e : f0 ef __ BEQ $0b0f ; (sformat.s1005 + 0)
.s38:
0b20 : c9 78 __ CMP #$78
0b22 : f0 04 __ BEQ $0b28 ; (sformat.s40 + 0)
.s43:
0b24 : c9 58 __ CMP #$58
0b26 : d0 18 __ BNE $0b40 ; (sformat.s41 + 0)
.s40:
0b28 : a9 00 __ LDA #$00
0b2a : 8d e3 9e STA $9ee3 ; (si + 5)
0b2d : 85 33 __ STA P6 
0b2f : a9 10 __ LDA #$10
0b31 : 8d e2 9e STA $9ee2 ; (si + 4)
0b34 : a5 63 __ LDA T5 + 0 
0b36 : 29 e0 __ AND #$e0
0b38 : 09 01 __ ORA #$01
0b3a : 8d e1 9e STA $9ee1 ; (si + 3)
0b3d : 4c 83 0d JMP $0d83 ; (sformat.s389 + 0)
.s41:
0b40 : c9 6c __ CMP #$6c
0b42 : d0 03 __ BNE $0b47 ; (sformat.s46 + 0)
0b44 : 4c e9 0c JMP $0ce9 ; (sformat.s44 + 0)
.s46:
0b47 : c9 4c __ CMP #$4c
0b49 : f0 f9 __ BEQ $0b44 ; (sformat.s41 + 4)
.s45:
0b4b : 85 5b __ STA T1 + 0 
0b4d : a2 00 __ LDX #$00
0b4f : 86 5c __ STX T1 + 1 
0b51 : c9 66 __ CMP #$66
0b53 : d0 03 __ BNE $0b58 ; (sformat.s67 + 0)
0b55 : 4c 7c 0c JMP $0c7c ; (sformat.s58 + 0)
.s67:
0b58 : c9 67 __ CMP #$67
0b5a : f0 f9 __ BEQ $0b55 ; (sformat.s45 + 10)
.s66:
0b5c : c9 65 __ CMP #$65
0b5e : f0 f5 __ BEQ $0b55 ; (sformat.s45 + 10)
.s65:
0b60 : c9 46 __ CMP #$46
0b62 : f0 f1 __ BEQ $0b55 ; (sformat.s45 + 10)
.s64:
0b64 : c9 47 __ CMP #$47
0b66 : f0 ed __ BEQ $0b55 ; (sformat.s45 + 10)
.s63:
0b68 : c9 45 __ CMP #$45
0b6a : f0 e9 __ BEQ $0b55 ; (sformat.s45 + 10)
.s59:
0b6c : c9 73 __ CMP #$73
0b6e : f0 3e __ BEQ $0bae ; (sformat.s68 + 0)
.s70:
0b70 : c9 53 __ CMP #$53
0b72 : f0 3a __ BEQ $0bae ; (sformat.s68 + 0)
.s69:
0b74 : c9 63 __ CMP #$63
0b76 : f0 15 __ BEQ $0b8d ; (sformat.s85 + 0)
.s87:
0b78 : c9 43 __ CMP #$43
0b7a : f0 11 __ BEQ $0b8d ; (sformat.s85 + 0)
.s86:
0b7c : aa __ __ TAX
0b7d : d0 03 __ BNE $0b82 ; (sformat.s88 + 0)
0b7f : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s88:
0b82 : a0 00 __ LDY #$00
0b84 : 91 61 __ STA (T4 + 0),y 
.s391:
0b86 : a9 01 __ LDA #$01
.s1008:
0b88 : 85 5d __ STA T2 + 0 
0b8a : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s85:
0b8d : ad fd 9e LDA $9efd ; (sstack + 5)
0b90 : 85 47 __ STA T0 + 0 
0b92 : ad fe 9e LDA $9efe ; (sstack + 6)
0b95 : 85 48 __ STA T0 + 1 
0b97 : a0 00 __ LDY #$00
0b99 : b1 47 __ LDA (T0 + 0),y 
0b9b : 91 61 __ STA (T4 + 0),y 
0b9d : a5 47 __ LDA T0 + 0 
0b9f : 69 01 __ ADC #$01
0ba1 : 8d fd 9e STA $9efd ; (sstack + 5)
0ba4 : a5 48 __ LDA T0 + 1 
0ba6 : 69 00 __ ADC #$00
0ba8 : 8d fe 9e STA $9efe ; (sstack + 6)
0bab : 4c 86 0b JMP $0b86 ; (sformat.s391 + 0)
.s68:
0bae : ad fd 9e LDA $9efd ; (sstack + 5)
0bb1 : 85 47 __ STA T0 + 0 
0bb3 : 69 01 __ ADC #$01
0bb5 : 8d fd 9e STA $9efd ; (sstack + 5)
0bb8 : ad fe 9e LDA $9efe ; (sstack + 6)
0bbb : 85 48 __ STA T0 + 1 
0bbd : 69 00 __ ADC #$00
0bbf : 8d fe 9e STA $9efe ; (sstack + 6)
0bc2 : a0 00 __ LDY #$00
0bc4 : 84 65 __ STY T7 + 0 
0bc6 : b1 47 __ LDA (T0 + 0),y 
0bc8 : 85 3b __ STA ACCU + 0 ; (buff + 1)
0bca : 85 5b __ STA T1 + 0 
0bcc : c8 __ __ INY
0bcd : b1 47 __ LDA (T0 + 0),y 
0bcf : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0bd1 : 85 5c __ STA T1 + 1 
0bd3 : ad df 9e LDA $9edf ; (si + 1)
0bd6 : f0 0c __ BEQ $0be4 ; (sformat.s71 + 0)
.s1017:
0bd8 : 88 __ __ DEY
0bd9 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0bdb : f0 05 __ BEQ $0be2 ; (sformat.s1018 + 0)
.l73:
0bdd : c8 __ __ INY
0bde : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0be0 : d0 fb __ BNE $0bdd ; (sformat.l73 + 0)
.s1018:
0be2 : 84 65 __ STY T7 + 0 
.s71:
0be4 : ad e5 9e LDA $9ee5 ; (si + 7)
0be7 : 85 4b __ STA T6 + 0 
0be9 : d0 19 __ BNE $0c04 ; (sformat.s74 + 0)
.s1015:
0beb : a6 65 __ LDX T7 + 0 
0bed : ec df 9e CPX $9edf ; (si + 1)
0bf0 : a0 00 __ LDY #$00
0bf2 : b0 0c __ BCS $0c00 ; (sformat.s1016 + 0)
.l76:
0bf4 : ad de 9e LDA $9ede ; (si + 0)
0bf7 : 91 61 __ STA (T4 + 0),y 
0bf9 : c8 __ __ INY
0bfa : e8 __ __ INX
0bfb : ec df 9e CPX $9edf ; (si + 1)
0bfe : 90 f4 __ BCC $0bf4 ; (sformat.l76 + 0)
.s1016:
0c00 : 86 65 __ STX T7 + 0 
0c02 : 84 5d __ STY T2 + 0 
.s74:
0c04 : ac ff 9e LDY $9eff ; (sstack + 7)
0c07 : d0 4a __ BNE $0c53 ; (sformat.s77 + 0)
.s125:
0c09 : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
0c0b : f0 23 __ BEQ $0c30 ; (sformat.s78 + 0)
.s182:
0c0d : 18 __ __ CLC
0c0e : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0c10 : 69 01 __ ADC #$01
0c12 : 85 47 __ STA T0 + 0 
0c14 : a5 3c __ LDA ACCU + 1 ; (fmt + 0)
0c16 : 69 00 __ ADC #$00
0c18 : 85 48 __ STA T0 + 1 
0c1a : b1 3b __ LDA (ACCU + 0),y ; (buff + 1)
.l1002:
0c1c : a4 5d __ LDY T2 + 0 
0c1e : 91 61 __ STA (T4 + 0),y 
0c20 : e6 5d __ INC T2 + 0 
0c22 : a0 00 __ LDY #$00
0c24 : b1 47 __ LDA (T0 + 0),y 
0c26 : a8 __ __ TAY
0c27 : e6 47 __ INC T0 + 0 
0c29 : d0 02 __ BNE $0c2d ; (sformat.s1034 + 0)
.s1033:
0c2b : e6 48 __ INC T0 + 1 
.s1034:
0c2d : 98 __ __ TYA
0c2e : d0 ec __ BNE $0c1c ; (sformat.l1002 + 0)
.s78:
0c30 : a5 4b __ LDA T6 + 0 
0c32 : d0 03 __ BNE $0c37 ; (sformat.s1012 + 0)
0c34 : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s1012:
0c37 : a6 65 __ LDX T7 + 0 
0c39 : ec df 9e CPX $9edf ; (si + 1)
0c3c : a4 5d __ LDY T2 + 0 
0c3e : b0 0c __ BCS $0c4c ; (sformat.s1013 + 0)
.l84:
0c40 : ad de 9e LDA $9ede ; (si + 0)
0c43 : 91 61 __ STA (T4 + 0),y 
0c45 : c8 __ __ INY
0c46 : e8 __ __ INX
0c47 : ec df 9e CPX $9edf ; (si + 1)
0c4a : 90 f4 __ BCC $0c40 ; (sformat.l84 + 0)
.s1013:
0c4c : 86 65 __ STX T7 + 0 
0c4e : 84 5d __ STY T2 + 0 
0c50 : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s77:
0c53 : a5 5d __ LDA T2 + 0 
0c55 : f0 12 __ BEQ $0c69 ; (sformat.s378 + 0)
.s79:
0c57 : a6 61 __ LDX T4 + 0 
0c59 : 86 2e __ STX P1 
0c5b : a6 62 __ LDX T4 + 1 
0c5d : 86 2f __ STX P2 
0c5f : a8 __ __ TAY
0c60 : a9 00 __ LDA #$00
0c62 : 85 5d __ STA T2 + 0 
0c64 : 91 61 __ STA (T4 + 0),y 
0c66 : 20 bd 0d JSR $0dbd ; (puts.l1 + 0)
.s378:
0c69 : a5 5b __ LDA T1 + 0 
0c6b : 85 2e __ STA P1 
0c6d : a5 5c __ LDA T1 + 1 
0c6f : 85 2f __ STA P2 
0c71 : 20 bd 0d JSR $0dbd ; (puts.l1 + 0)
0c74 : ad e5 9e LDA $9ee5 ; (si + 7)
0c77 : d0 be __ BNE $0c37 ; (sformat.s1012 + 0)
0c79 : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s58:
0c7c : a5 61 __ LDA T4 + 0 
0c7e : 85 33 __ STA P6 
0c80 : a5 62 __ LDA T4 + 1 
0c82 : 85 34 __ STA P7 
0c84 : a5 63 __ LDA T5 + 0 
0c86 : 29 e0 __ AND #$e0
0c88 : 09 01 __ ORA #$01
0c8a : 85 5d __ STA T2 + 0 
0c8c : 8d e1 9e STA $9ee1 ; (si + 3)
0c8f : ad fd 9e LDA $9efd ; (sstack + 5)
0c92 : 85 63 __ STA T5 + 0 
0c94 : a9 de __ LDA #$de
0c96 : 85 31 __ STA P4 
0c98 : a9 9e __ LDA #$9e
0c9a : 85 32 __ STA P5 
0c9c : ad fe 9e LDA $9efe ; (sstack + 6)
0c9f : 85 64 __ STA T5 + 1 
0ca1 : a0 00 __ LDY #$00
0ca3 : 84 5e __ STY T2 + 1 
0ca5 : b1 63 __ LDA (T5 + 0),y 
0ca7 : 85 35 __ STA P8 
0ca9 : c8 __ __ INY
0caa : b1 63 __ LDA (T5 + 0),y 
0cac : 85 36 __ STA P9 
0cae : c8 __ __ INY
0caf : b1 63 __ LDA (T5 + 0),y 
0cb1 : 85 37 __ STA P10 
0cb3 : c8 __ __ INY
0cb4 : b1 63 __ LDA (T5 + 0),y 
0cb6 : 85 38 __ STA P11 
0cb8 : a5 5b __ LDA T1 + 0 
0cba : e5 5d __ SBC T2 + 0 
0cbc : aa __ __ TAX
0cbd : a9 00 __ LDA #$00
0cbf : e9 00 __ SBC #$00
0cc1 : a8 __ __ TAY
0cc2 : 8a __ __ TXA
0cc3 : 18 __ __ CLC
0cc4 : 69 61 __ ADC #$61
0cc6 : 85 47 __ STA T0 + 0 
0cc8 : 8d f8 9e STA $9ef8 ; (sstack + 0)
0ccb : 90 01 __ BCC $0cce ; (sformat.s1032 + 0)
.s1031:
0ccd : c8 __ __ INY
.s1032:
0cce : 84 48 __ STY T0 + 1 
0cd0 : 20 0b 11 JSR $110b ; (nformf.s0 + 0)
0cd3 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0cd5 : 85 5d __ STA T2 + 0 
0cd7 : 18 __ __ CLC
0cd8 : a5 63 __ LDA T5 + 0 
0cda : 69 04 __ ADC #$04
0cdc : 8d fd 9e STA $9efd ; (sstack + 5)
0cdf : a5 64 __ LDA T5 + 1 
0ce1 : 69 00 __ ADC #$00
0ce3 : 8d fe 9e STA $9efe ; (sstack + 6)
0ce6 : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s44:
0ce9 : ad fd 9e LDA $9efd ; (sstack + 5)
0cec : 85 47 __ STA T0 + 0 
0cee : 69 03 __ ADC #$03
0cf0 : 8d fd 9e STA $9efd ; (sstack + 5)
0cf3 : ad fe 9e LDA $9efe ; (sstack + 6)
0cf6 : 85 48 __ STA T0 + 1 
0cf8 : 69 00 __ ADC #$00
0cfa : 8d fe 9e STA $9efe ; (sstack + 6)
0cfd : a0 00 __ LDY #$00
0cff : b1 5f __ LDA (T3 + 0),y 
0d01 : aa __ __ TAX
0d02 : e6 5f __ INC T3 + 0 
0d04 : d0 02 __ BNE $0d08 ; (sformat.s1030 + 0)
.s1029:
0d06 : e6 60 __ INC T3 + 1 
.s1030:
0d08 : b1 47 __ LDA (T0 + 0),y 
0d0a : 85 3b __ STA ACCU + 0 ; (buff + 1)
0d0c : 85 31 __ STA P4 
0d0e : a0 01 __ LDY #$01
0d10 : b1 47 __ LDA (T0 + 0),y 
0d12 : 85 3c __ STA ACCU + 1 ; (fmt + 0)
0d14 : 85 32 __ STA P5 
0d16 : c8 __ __ INY
0d17 : b1 47 __ LDA (T0 + 0),y 
0d19 : 85 3d __ STA ACCU + 2 ; (fmt + 1)
0d1b : 85 33 __ STA P6 
0d1d : 85 49 __ STA T0 + 2 
0d1f : c8 __ __ INY
0d20 : b1 47 __ LDA (T0 + 0),y 
0d22 : 85 3e __ STA ACCU + 3 ; (fps + 0)
0d24 : 85 34 __ STA P7 
0d26 : 85 4a __ STA T0 + 3 
0d28 : 8a __ __ TXA
0d29 : e0 64 __ CPX #$64
0d2b : f0 0c __ BEQ $0d39 ; (sformat.s47 + 0)
.s51:
0d2d : c9 44 __ CMP #$44
0d2f : f0 08 __ BEQ $0d39 ; (sformat.s47 + 0)
.s50:
0d31 : c9 69 __ CMP #$69
0d33 : f0 04 __ BEQ $0d39 ; (sformat.s47 + 0)
.s49:
0d35 : c9 49 __ CMP #$49
0d37 : d0 1c __ BNE $0d55 ; (sformat.s48 + 0)
.s47:
0d39 : a9 01 __ LDA #$01
.s1006:
0d3b : 85 35 __ STA P8 
.s390:
0d3d : a5 61 __ LDA T4 + 0 
0d3f : 85 2f __ STA P2 
0d41 : a5 62 __ LDA T4 + 1 
0d43 : 85 30 __ STA P3 
0d45 : a9 de __ LDA #$de
0d47 : 85 2d __ STA P0 
0d49 : a9 9e __ LDA #$9e
0d4b : 85 2e __ STA P1 
0d4d : 20 84 0f JSR $0f84 ; (nforml.s0 + 0)
.s1009:
0d50 : a5 3b __ LDA ACCU + 0 ; (buff + 1)
0d52 : 4c 88 0b JMP $0b88 ; (sformat.s1008 + 0)
.s48:
0d55 : c9 75 __ CMP #$75
0d57 : f0 04 __ BEQ $0d5d ; (sformat.s52 + 0)
.s54:
0d59 : c9 55 __ CMP #$55
0d5b : d0 04 __ BNE $0d61 ; (sformat.s53 + 0)
.s52:
0d5d : a9 00 __ LDA #$00
0d5f : f0 da __ BEQ $0d3b ; (sformat.s1006 + 0)
.s53:
0d61 : c9 78 __ CMP #$78
0d63 : f0 07 __ BEQ $0d6c ; (sformat.s55 + 0)
.s57:
0d65 : c9 58 __ CMP #$58
0d67 : f0 03 __ BEQ $0d6c ; (sformat.s55 + 0)
0d69 : 4c 77 09 JMP $0977 ; (sformat.l1 + 0)
.s55:
0d6c : a9 10 __ LDA #$10
0d6e : 8d e2 9e STA $9ee2 ; (si + 4)
0d71 : a9 00 __ LDA #$00
0d73 : 8d e3 9e STA $9ee3 ; (si + 5)
0d76 : 85 35 __ STA P8 
0d78 : 8a __ __ TXA
0d79 : 29 e0 __ AND #$e0
0d7b : 09 01 __ ORA #$01
0d7d : 8d e1 9e STA $9ee1 ; (si + 3)
0d80 : 4c 3d 0d JMP $0d3d ; (sformat.s390 + 0)
.s389:
0d83 : a5 61 __ LDA T4 + 0 
0d85 : 85 2f __ STA P2 
0d87 : a5 62 __ LDA T4 + 1 
0d89 : 85 30 __ STA P3 
0d8b : ad fd 9e LDA $9efd ; (sstack + 5)
0d8e : 85 47 __ STA T0 + 0 
0d90 : ad fe 9e LDA $9efe ; (sstack + 6)
0d93 : 85 48 __ STA T0 + 1 
0d95 : a0 00 __ LDY #$00
0d97 : b1 47 __ LDA (T0 + 0),y 
0d99 : 85 31 __ STA P4 
0d9b : c8 __ __ INY
0d9c : b1 47 __ LDA (T0 + 0),y 
0d9e : 85 32 __ STA P5 
0da0 : 18 __ __ CLC
0da1 : a5 47 __ LDA T0 + 0 
0da3 : 69 02 __ ADC #$02
0da5 : 8d fd 9e STA $9efd ; (sstack + 5)
0da8 : a5 48 __ LDA T0 + 1 
0daa : 69 00 __ ADC #$00
0dac : 8d fe 9e STA $9efe ; (sstack + 6)
0daf : a9 de __ LDA #$de
0db1 : 85 2d __ STA P0 
0db3 : a9 9e __ LDA #$9e
0db5 : 85 2e __ STA P1 
0db7 : 20 35 0e JSR $0e35 ; (nformi.s0 + 0)
0dba : 4c 50 0d JMP $0d50 ; (sformat.s1009 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
.l1:
0dbd : a0 00 __ LDY #$00
0dbf : b1 2e __ LDA (P1),y ; (str + 0)
0dc1 : a8 __ __ TAY
0dc2 : e6 2e __ INC P1 ; (str + 0)
0dc4 : d0 02 __ BNE $0dc8 ; (puts.s1003 + 0)
.s1002:
0dc6 : e6 2f __ INC P2 ; (str + 1)
.s1003:
0dc8 : 98 __ __ TYA
0dc9 : f0 06 __ BEQ $0dd1 ; (puts.s1001 + 0)
.s2:
0dcb : 20 d2 0d JSR $0dd2 ; (putpch.s0 + 0)
0dce : 4c bd 0d JMP $0dbd ; (puts.l1 + 0)
.s1001:
0dd1 : 60 __ __ RTS
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
.s0:
0dd2 : 85 2d __ STA P0 ; (c + 0)
0dd4 : ad 7c 1b LDA $1b7c ; (giocharmap + 0)
0dd7 : f0 32 __ BEQ $0e0b ; (putpch.s3 + 0)
.s1:
0dd9 : a5 2d __ LDA P0 ; (c + 0)
0ddb : c9 0a __ CMP #$0a
0ddd : d0 04 __ BNE $0de3 ; (putpch.s5 + 0)
.s4:
0ddf : a9 0d __ LDA #$0d
0de1 : d0 32 __ BNE $0e15 ; (putpch.s55 + 0)
.s5:
0de3 : c9 09 __ CMP #$09
0de5 : f0 36 __ BEQ $0e1d ; (putpch.s7 + 0)
.s8:
0de7 : ad 7c 1b LDA $1b7c ; (giocharmap + 0)
0dea : c9 02 __ CMP #$02
0dec : 90 1d __ BCC $0e0b ; (putpch.s3 + 0)
.s16:
0dee : a5 2d __ LDA P0 ; (c + 0)
0df0 : c9 41 __ CMP #$41
0df2 : 90 17 __ BCC $0e0b ; (putpch.s3 + 0)
.s22:
0df4 : c9 7b __ CMP #$7b
0df6 : b0 13 __ BCS $0e0b ; (putpch.s3 + 0)
.s19:
0df8 : c9 61 __ CMP #$61
0dfa : b0 04 __ BCS $0e00 ; (putpch.s23 + 0)
.s26:
0dfc : c9 5b __ CMP #$5b
0dfe : b0 0b __ BCS $0e0b ; (putpch.s3 + 0)
.s23:
0e00 : 49 20 __ EOR #$20
0e02 : 85 2d __ STA P0 ; (c + 0)
0e04 : ad 7c 1b LDA $1b7c ; (giocharmap + 0)
0e07 : c9 02 __ CMP #$02
0e09 : f0 06 __ BEQ $0e11 ; (putpch.s27 + 0)
.s3:
0e0b : a5 2d __ LDA P0 ; (c + 0)
0e0d : 20 d2 ff JSR $ffd2 
.s1001:
0e10 : 60 __ __ RTS
.s27:
0e11 : a5 2d __ LDA P0 ; (c + 0)
0e13 : 29 5f __ AND #$5f
.s55:
0e15 : 85 47 __ STA T0 + 0 
0e17 : a5 47 __ LDA T0 + 0 
0e19 : 20 d2 ff JSR $ffd2 
0e1c : 60 __ __ RTS
.s7:
0e1d : a5 d3 __ LDA $d3 
0e1f : 29 03 __ AND #$03
0e21 : 85 47 __ STA T0 + 0 
0e23 : a9 20 __ LDA #$20
0e25 : 85 48 __ STA T1 + 0 
.l12:
0e27 : a5 48 __ LDA T1 + 0 
0e29 : 20 d2 ff JSR $ffd2 
0e2c : e6 47 __ INC T0 + 0 
0e2e : a5 47 __ LDA T0 + 0 
0e30 : c9 04 __ CMP #$04
0e32 : 90 f3 __ BCC $0e27 ; (putpch.l12 + 0)
0e34 : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->i16
.s0:
0e35 : a9 00 __ LDA #$00
0e37 : 85 49 __ STA T5 + 0 
0e39 : a5 33 __ LDA P6 ; (s + 0)
0e3b : f0 13 __ BEQ $0e50 ; (nformi.s42 + 0)
.s4:
0e3d : 24 32 __ BIT P5 ; (v + 1)
0e3f : 10 0f __ BPL $0e50 ; (nformi.s42 + 0)
.s1:
0e41 : 38 __ __ SEC
0e42 : a9 00 __ LDA #$00
0e44 : e5 31 __ SBC P4 ; (v + 0)
0e46 : 85 31 __ STA P4 ; (v + 0)
0e48 : a9 00 __ LDA #$00
0e4a : e5 32 __ SBC P5 ; (v + 1)
0e4c : 85 32 __ STA P5 ; (v + 1)
0e4e : e6 49 __ INC T5 + 0 
.s42:
0e50 : a9 10 __ LDA #$10
0e52 : 85 4a __ STA T6 + 0 
0e54 : a5 31 __ LDA P4 ; (v + 0)
0e56 : 05 32 __ ORA P5 ; (v + 1)
0e58 : f0 4b __ BEQ $0ea5 ; (nformi.s7 + 0)
.s58:
0e5a : a0 04 __ LDY #$04
0e5c : b1 2d __ LDA (P0),y ; (si + 0)
0e5e : 85 47 __ STA T2 + 0 
0e60 : c8 __ __ INY
0e61 : b1 2d __ LDA (P0),y ; (si + 0)
0e63 : 85 48 __ STA T2 + 1 
.l6:
0e65 : a5 31 __ LDA P4 ; (v + 0)
0e67 : 85 3b __ STA ACCU + 0 
0e69 : a5 32 __ LDA P5 ; (v + 1)
0e6b : 85 3c __ STA ACCU + 1 
0e6d : a5 47 __ LDA T2 + 0 
0e6f : 85 23 __ STA WORK + 0 
0e71 : a5 48 __ LDA T2 + 1 
0e73 : 85 24 __ STA WORK + 1 
0e75 : 20 59 19 JSR $1959 ; (divmod + 0)
0e78 : a5 26 __ LDA WORK + 3 
0e7a : 30 08 __ BMI $0e84 ; (nformi.s131 + 0)
.s1005:
0e7c : d0 0a __ BNE $0e88 ; (nformi.s130 + 0)
.s1004:
0e7e : a5 25 __ LDA WORK + 2 
0e80 : c9 0a __ CMP #$0a
0e82 : b0 04 __ BCS $0e88 ; (nformi.s130 + 0)
.s131:
0e84 : a9 30 __ LDA #$30
0e86 : d0 07 __ BNE $0e8f ; (nformi.s132 + 0)
.s130:
0e88 : a0 03 __ LDY #$03
0e8a : b1 2d __ LDA (P0),y ; (si + 0)
0e8c : 38 __ __ SEC
0e8d : e9 0a __ SBC #$0a
.s132:
0e8f : c6 4a __ DEC T6 + 0 
0e91 : 18 __ __ CLC
0e92 : 65 25 __ ADC WORK + 2 
0e94 : a6 4a __ LDX T6 + 0 
0e96 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0e99 : a5 3b __ LDA ACCU + 0 
0e9b : 85 31 __ STA P4 ; (v + 0)
0e9d : a5 3c __ LDA ACCU + 1 
0e9f : 85 32 __ STA P5 ; (v + 1)
0ea1 : 05 31 __ ORA P4 ; (v + 0)
0ea3 : d0 c0 __ BNE $0e65 ; (nformi.l6 + 0)
.s7:
0ea5 : a0 02 __ LDY #$02
0ea7 : b1 2d __ LDA (P0),y ; (si + 0)
0ea9 : c9 ff __ CMP #$ff
0eab : d0 04 __ BNE $0eb1 ; (nformi.s133 + 0)
.s134:
0ead : a9 0f __ LDA #$0f
0eaf : d0 05 __ BNE $0eb6 ; (nformi.s1012 + 0)
.s133:
0eb1 : 38 __ __ SEC
0eb2 : a9 10 __ LDA #$10
0eb4 : f1 2d __ SBC (P0),y ; (si + 0)
.s1012:
0eb6 : a8 __ __ TAY
0eb7 : c4 4a __ CPY T6 + 0 
0eb9 : b0 0d __ BCS $0ec8 ; (nformi.s10 + 0)
.s9:
0ebb : a9 30 __ LDA #$30
.l1021:
0ebd : c6 4a __ DEC T6 + 0 
0ebf : a6 4a __ LDX T6 + 0 
0ec1 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0ec4 : c4 4a __ CPY T6 + 0 
0ec6 : 90 f5 __ BCC $0ebd ; (nformi.l1021 + 0)
.s10:
0ec8 : a0 08 __ LDY #$08
0eca : b1 2d __ LDA (P0),y ; (si + 0)
0ecc : f0 23 __ BEQ $0ef1 ; (nformi.s13 + 0)
.s14:
0ece : a0 05 __ LDY #$05
0ed0 : b1 2d __ LDA (P0),y ; (si + 0)
0ed2 : d0 1d __ BNE $0ef1 ; (nformi.s13 + 0)
.s1003:
0ed4 : 88 __ __ DEY
0ed5 : b1 2d __ LDA (P0),y ; (si + 0)
0ed7 : c9 10 __ CMP #$10
0ed9 : d0 16 __ BNE $0ef1 ; (nformi.s13 + 0)
.s11:
0edb : 88 __ __ DEY
0edc : b1 2d __ LDA (P0),y ; (si + 0)
0ede : 69 16 __ ADC #$16
0ee0 : a6 4a __ LDX T6 + 0 
0ee2 : 9d e7 9e STA $9ee7,x 
0ee5 : 8a __ __ TXA
0ee6 : 18 __ __ CLC
0ee7 : 69 fe __ ADC #$fe
0ee9 : 85 4a __ STA T6 + 0 
0eeb : aa __ __ TAX
0eec : a9 30 __ LDA #$30
0eee : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
0ef1 : a9 00 __ LDA #$00
0ef3 : 85 3c __ STA ACCU + 1 
0ef5 : a5 49 __ LDA T5 + 0 
0ef7 : f0 0c __ BEQ $0f05 ; (nformi.s16 + 0)
.s15:
0ef9 : c6 4a __ DEC T6 + 0 
0efb : a9 2d __ LDA #$2d
.s1011:
0efd : a6 4a __ LDX T6 + 0 
0eff : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0f02 : 4c 11 0f JMP $0f11 ; (nformi.s246 + 0)
.s16:
0f05 : a0 06 __ LDY #$06
0f07 : b1 2d __ LDA (P0),y ; (si + 0)
0f09 : f0 06 __ BEQ $0f11 ; (nformi.s246 + 0)
.s18:
0f0b : c6 4a __ DEC T6 + 0 
0f0d : a9 2b __ LDA #$2b
0f0f : d0 ec __ BNE $0efd ; (nformi.s1011 + 0)
.s246:
0f11 : a0 07 __ LDY #$07
0f13 : b1 2d __ LDA (P0),y ; (si + 0)
0f15 : d0 43 __ BNE $0f5a ; (nformi.s38 + 0)
.l30:
0f17 : a0 01 __ LDY #$01
0f19 : b1 2d __ LDA (P0),y ; (si + 0)
0f1b : 18 __ __ CLC
0f1c : 65 4a __ ADC T6 + 0 
0f1e : 85 3b __ STA ACCU + 0 
0f20 : a5 4a __ LDA T6 + 0 
0f22 : 2a __ __ ROL
0f23 : 29 01 __ AND #$01
0f25 : e9 00 __ SBC #$00
0f27 : f0 06 __ BEQ $0f2f ; (nformi.s31 + 0)
.s1002:
0f29 : a9 10 __ LDA #$10
0f2b : c5 3b __ CMP ACCU + 0 
0f2d : b0 0e __ BCS $0f3d ; (nformi.s39 + 0)
.s31:
0f2f : c6 4a __ DEC T6 + 0 
0f31 : a0 00 __ LDY #$00
0f33 : b1 2d __ LDA (P0),y ; (si + 0)
0f35 : a6 4a __ LDX T6 + 0 
0f37 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0f3a : 4c 17 0f JMP $0f17 ; (nformi.l30 + 0)
.s39:
0f3d : a6 4a __ LDX T6 + 0 
0f3f : e0 10 __ CPX #$10
0f41 : b0 0e __ BCS $0f51 ; (nformi.s1025 + 0)
.s34:
0f43 : 88 __ __ DEY
.l1008:
0f44 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0f47 : 91 2f __ STA (P2),y ; (str + 0)
0f49 : c8 __ __ INY
0f4a : e8 __ __ INX
0f4b : e0 10 __ CPX #$10
0f4d : 90 f5 __ BCC $0f44 ; (nformi.l1008 + 0)
.s1009:
0f4f : 84 3c __ STY ACCU + 1 
.s1025:
0f51 : a5 3c __ LDA ACCU + 1 
.s23:
0f53 : 85 3b __ STA ACCU + 0 
0f55 : a9 00 __ LDA #$00
0f57 : 85 3c __ STA ACCU + 1 
.s1001:
0f59 : 60 __ __ RTS
.s38:
0f5a : a6 4a __ LDX T6 + 0 
0f5c : e0 10 __ CPX #$10
0f5e : b0 1a __ BCS $0f7a ; (nformi.l27 + 0)
.s25:
0f60 : a0 00 __ LDY #$00
.l1006:
0f62 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
0f65 : 91 2f __ STA (P2),y ; (str + 0)
0f67 : c8 __ __ INY
0f68 : e8 __ __ INX
0f69 : e0 10 __ CPX #$10
0f6b : 90 f5 __ BCC $0f62 ; (nformi.l1006 + 0)
.s1007:
0f6d : 84 3c __ STY ACCU + 1 
0f6f : b0 09 __ BCS $0f7a ; (nformi.l27 + 0)
.s28:
0f71 : 88 __ __ DEY
0f72 : b1 2d __ LDA (P0),y ; (si + 0)
0f74 : a4 3c __ LDY ACCU + 1 
0f76 : 91 2f __ STA (P2),y ; (str + 0)
0f78 : e6 3c __ INC ACCU + 1 
.l27:
0f7a : a5 3c __ LDA ACCU + 1 
0f7c : a0 01 __ LDY #$01
0f7e : d1 2d __ CMP (P0),y ; (si + 0)
0f80 : 90 ef __ BCC $0f71 ; (nformi.s28 + 0)
0f82 : b0 cf __ BCS $0f53 ; (nformi.s23 + 0)
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->i16
.s0:
0f84 : a9 00 __ LDA #$00
0f86 : 85 49 __ STA T5 + 0 
0f88 : a5 35 __ LDA P8 ; (s + 0)
0f8a : f0 1f __ BEQ $0fab ; (nforml.s42 + 0)
.s4:
0f8c : 24 34 __ BIT P7 ; (v + 3)
0f8e : 10 1b __ BPL $0fab ; (nforml.s42 + 0)
.s1:
0f90 : 38 __ __ SEC
0f91 : a9 00 __ LDA #$00
0f93 : e5 31 __ SBC P4 ; (v + 0)
0f95 : 85 31 __ STA P4 ; (v + 0)
0f97 : a9 00 __ LDA #$00
0f99 : e5 32 __ SBC P5 ; (v + 1)
0f9b : 85 32 __ STA P5 ; (v + 1)
0f9d : a9 00 __ LDA #$00
0f9f : e5 33 __ SBC P6 ; (v + 2)
0fa1 : 85 33 __ STA P6 ; (v + 2)
0fa3 : a9 00 __ LDA #$00
0fa5 : e5 34 __ SBC P7 ; (v + 3)
0fa7 : 85 34 __ STA P7 ; (v + 3)
0fa9 : e6 49 __ INC T5 + 0 
.s42:
0fab : a9 10 __ LDA #$10
0fad : 85 4a __ STA T6 + 0 
0faf : a5 34 __ LDA P7 ; (v + 3)
0fb1 : d0 0c __ BNE $0fbf ; (nforml.s58 + 0)
.s1011:
0fb3 : a5 33 __ LDA P6 ; (v + 2)
0fb5 : d0 08 __ BNE $0fbf ; (nforml.s58 + 0)
.s1012:
0fb7 : a5 32 __ LDA P5 ; (v + 1)
0fb9 : d0 04 __ BNE $0fbf ; (nforml.s58 + 0)
.s1013:
0fbb : c5 31 __ CMP P4 ; (v + 0)
0fbd : b0 0e __ BCS $0fcd ; (nforml.s7 + 0)
.s58:
0fbf : a0 04 __ LDY #$04
0fc1 : b1 2d __ LDA (P0),y ; (si + 0)
0fc3 : 85 47 __ STA T1 + 0 
0fc5 : c8 __ __ INY
0fc6 : b1 2d __ LDA (P0),y ; (si + 0)
0fc8 : 85 48 __ STA T1 + 1 
0fca : 4c a8 10 JMP $10a8 ; (nforml.l6 + 0)
.s7:
0fcd : a0 02 __ LDY #$02
0fcf : b1 2d __ LDA (P0),y ; (si + 0)
0fd1 : c9 ff __ CMP #$ff
0fd3 : d0 04 __ BNE $0fd9 ; (nforml.s133 + 0)
.s134:
0fd5 : a9 0f __ LDA #$0f
0fd7 : d0 05 __ BNE $0fde ; (nforml.s1026 + 0)
.s133:
0fd9 : 38 __ __ SEC
0fda : a9 10 __ LDA #$10
0fdc : f1 2d __ SBC (P0),y ; (si + 0)
.s1026:
0fde : a8 __ __ TAY
0fdf : c4 4a __ CPY T6 + 0 
0fe1 : b0 0d __ BCS $0ff0 ; (nforml.s10 + 0)
.s9:
0fe3 : a9 30 __ LDA #$30
.l1035:
0fe5 : c6 4a __ DEC T6 + 0 
0fe7 : a6 4a __ LDX T6 + 0 
0fe9 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
0fec : c4 4a __ CPY T6 + 0 
0fee : 90 f5 __ BCC $0fe5 ; (nforml.l1035 + 0)
.s10:
0ff0 : a0 08 __ LDY #$08
0ff2 : b1 2d __ LDA (P0),y ; (si + 0)
0ff4 : f0 23 __ BEQ $1019 ; (nforml.s13 + 0)
.s14:
0ff6 : a0 05 __ LDY #$05
0ff8 : b1 2d __ LDA (P0),y ; (si + 0)
0ffa : d0 1d __ BNE $1019 ; (nforml.s13 + 0)
.s1003:
0ffc : 88 __ __ DEY
0ffd : b1 2d __ LDA (P0),y ; (si + 0)
0fff : c9 10 __ CMP #$10
1001 : d0 16 __ BNE $1019 ; (nforml.s13 + 0)
.s11:
1003 : 88 __ __ DEY
1004 : b1 2d __ LDA (P0),y ; (si + 0)
1006 : 69 16 __ ADC #$16
1008 : a6 4a __ LDX T6 + 0 
100a : 9d e7 9e STA $9ee7,x 
100d : 8a __ __ TXA
100e : 18 __ __ CLC
100f : 69 fe __ ADC #$fe
1011 : 85 4a __ STA T6 + 0 
1013 : aa __ __ TAX
1014 : a9 30 __ LDA #$30
1016 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
.s13:
1019 : a9 00 __ LDA #$00
101b : 85 3b __ STA ACCU + 0 
101d : a5 49 __ LDA T5 + 0 
101f : f0 0c __ BEQ $102d ; (nforml.s16 + 0)
.s15:
1021 : c6 4a __ DEC T6 + 0 
1023 : a9 2d __ LDA #$2d
.s1025:
1025 : a6 4a __ LDX T6 + 0 
1027 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
102a : 4c 39 10 JMP $1039 ; (nforml.s246 + 0)
.s16:
102d : a0 06 __ LDY #$06
102f : b1 2d __ LDA (P0),y ; (si + 0)
1031 : f0 06 __ BEQ $1039 ; (nforml.s246 + 0)
.s18:
1033 : c6 4a __ DEC T6 + 0 
1035 : a9 2b __ LDA #$2b
1037 : d0 ec __ BNE $1025 ; (nforml.s1025 + 0)
.s246:
1039 : a0 07 __ LDY #$07
103b : b1 2d __ LDA (P0),y ; (si + 0)
103d : d0 3f __ BNE $107e ; (nforml.s38 + 0)
.l30:
103f : a0 01 __ LDY #$01
1041 : b1 2d __ LDA (P0),y ; (si + 0)
1043 : 18 __ __ CLC
1044 : 65 4a __ ADC T6 + 0 
1046 : 85 47 __ STA T1 + 0 
1048 : a5 4a __ LDA T6 + 0 
104a : 2a __ __ ROL
104b : 29 01 __ AND #$01
104d : e9 00 __ SBC #$00
104f : f0 06 __ BEQ $1057 ; (nforml.s31 + 0)
.s1002:
1051 : a9 10 __ LDA #$10
1053 : c5 47 __ CMP T1 + 0 
1055 : b0 0e __ BCS $1065 ; (nforml.s39 + 0)
.s31:
1057 : c6 4a __ DEC T6 + 0 
1059 : a0 00 __ LDY #$00
105b : b1 2d __ LDA (P0),y ; (si + 0)
105d : a6 4a __ LDX T6 + 0 
105f : 9d e8 9e STA $9ee8,x ; (buffer + 0)
1062 : 4c 3f 10 JMP $103f ; (nforml.l30 + 0)
.s39:
1065 : a6 4a __ LDX T6 + 0 
1067 : e0 10 __ CPX #$10
1069 : b0 0e __ BCS $1079 ; (nforml.s23 + 0)
.s34:
106b : 88 __ __ DEY
.l1022:
106c : bd e8 9e LDA $9ee8,x ; (buffer + 0)
106f : 91 2f __ STA (P2),y ; (str + 0)
1071 : c8 __ __ INY
1072 : e8 __ __ INX
1073 : e0 10 __ CPX #$10
1075 : 90 f5 __ BCC $106c ; (nforml.l1022 + 0)
.s1023:
1077 : 84 3b __ STY ACCU + 0 
.s23:
1079 : a9 00 __ LDA #$00
107b : 85 3c __ STA ACCU + 1 
.s1001:
107d : 60 __ __ RTS
.s38:
107e : a6 4a __ LDX T6 + 0 
1080 : e0 10 __ CPX #$10
1082 : b0 1a __ BCS $109e ; (nforml.l27 + 0)
.s25:
1084 : a0 00 __ LDY #$00
.l1020:
1086 : bd e8 9e LDA $9ee8,x ; (buffer + 0)
1089 : 91 2f __ STA (P2),y ; (str + 0)
108b : c8 __ __ INY
108c : e8 __ __ INX
108d : e0 10 __ CPX #$10
108f : 90 f5 __ BCC $1086 ; (nforml.l1020 + 0)
.s1021:
1091 : 84 3b __ STY ACCU + 0 
1093 : b0 09 __ BCS $109e ; (nforml.l27 + 0)
.s28:
1095 : 88 __ __ DEY
1096 : b1 2d __ LDA (P0),y ; (si + 0)
1098 : a4 3b __ LDY ACCU + 0 
109a : 91 2f __ STA (P2),y ; (str + 0)
109c : e6 3b __ INC ACCU + 0 
.l27:
109e : a5 3b __ LDA ACCU + 0 
10a0 : a0 01 __ LDY #$01
10a2 : d1 2d __ CMP (P0),y ; (si + 0)
10a4 : 90 ef __ BCC $1095 ; (nforml.s28 + 0)
10a6 : b0 d1 __ BCS $1079 ; (nforml.s23 + 0)
.l6:
10a8 : a5 31 __ LDA P4 ; (v + 0)
10aa : 85 3b __ STA ACCU + 0 
10ac : a5 32 __ LDA P5 ; (v + 1)
10ae : 85 3c __ STA ACCU + 1 
10b0 : a5 33 __ LDA P6 ; (v + 2)
10b2 : 85 3d __ STA ACCU + 2 
10b4 : a5 34 __ LDA P7 ; (v + 3)
10b6 : 85 3e __ STA ACCU + 3 
10b8 : a5 47 __ LDA T1 + 0 
10ba : 85 23 __ STA WORK + 0 
10bc : a5 48 __ LDA T1 + 1 
10be : 85 24 __ STA WORK + 1 
10c0 : a9 00 __ LDA #$00
10c2 : 85 25 __ STA WORK + 2 
10c4 : 85 26 __ STA WORK + 3 
10c6 : 20 a4 1a JSR $1aa4 ; (divmod32 + 0)
10c9 : a5 28 __ LDA WORK + 5 
10cb : 30 08 __ BMI $10d5 ; (nforml.s131 + 0)
.s1010:
10cd : d0 0a __ BNE $10d9 ; (nforml.s130 + 0)
.s1009:
10cf : a5 27 __ LDA WORK + 4 
10d1 : c9 0a __ CMP #$0a
10d3 : b0 04 __ BCS $10d9 ; (nforml.s130 + 0)
.s131:
10d5 : a9 30 __ LDA #$30
10d7 : d0 07 __ BNE $10e0 ; (nforml.s132 + 0)
.s130:
10d9 : a0 03 __ LDY #$03
10db : b1 2d __ LDA (P0),y ; (si + 0)
10dd : 38 __ __ SEC
10de : e9 0a __ SBC #$0a
.s132:
10e0 : c6 4a __ DEC T6 + 0 
10e2 : 18 __ __ CLC
10e3 : 65 27 __ ADC WORK + 4 
10e5 : a6 4a __ LDX T6 + 0 
10e7 : 9d e8 9e STA $9ee8,x ; (buffer + 0)
10ea : a5 3b __ LDA ACCU + 0 
10ec : 85 31 __ STA P4 ; (v + 0)
10ee : a5 3c __ LDA ACCU + 1 
10f0 : 85 32 __ STA P5 ; (v + 1)
10f2 : a5 3d __ LDA ACCU + 2 
10f4 : 85 33 __ STA P6 ; (v + 2)
10f6 : a5 3e __ LDA ACCU + 3 
10f8 : 85 34 __ STA P7 ; (v + 3)
10fa : d0 ac __ BNE $10a8 ; (nforml.l6 + 0)
.s1004:
10fc : a5 33 __ LDA P6 ; (v + 2)
10fe : d0 a8 __ BNE $10a8 ; (nforml.l6 + 0)
.s1005:
1100 : a5 32 __ LDA P5 ; (v + 1)
1102 : d0 a4 __ BNE $10a8 ; (nforml.l6 + 0)
.s1006:
1104 : c5 31 __ CMP P4 ; (v + 0)
1106 : 90 a0 __ BCC $10a8 ; (nforml.l6 + 0)
1108 : 4c cd 0f JMP $0fcd ; (nforml.s7 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->i16
.s0:
110b : a5 36 __ LDA P9 ; (f + 1)
110d : 85 48 __ STA T0 + 1 
110f : a5 37 __ LDA P10 ; (f + 2)
1111 : 85 49 __ STA T0 + 2 
1113 : a5 38 __ LDA P11 ; (f + 3)
1115 : 29 7f __ AND #$7f
1117 : 05 37 __ ORA P10 ; (f + 2)
1119 : 05 36 __ ORA P9 ; (f + 1)
111b : 05 35 __ ORA P8 ; (f + 0)
111d : f0 21 __ BEQ $1140 ; (nformf.s2 + 0)
.s1074:
111f : 24 38 __ BIT P11 ; (f + 3)
1121 : 10 1d __ BPL $1140 ; (nformf.s2 + 0)
.s1:
1123 : a9 2d __ LDA #$2d
1125 : a0 00 __ LDY #$00
1127 : 91 33 __ STA (P6),y ; (str + 0)
1129 : a5 38 __ LDA P11 ; (f + 3)
112b : 49 80 __ EOR #$80
112d : 85 38 __ STA P11 ; (f + 3)
112f : 85 30 __ STA P3 
1131 : a5 35 __ LDA P8 ; (f + 0)
1133 : 85 2d __ STA P0 
1135 : a5 36 __ LDA P9 ; (f + 1)
1137 : 85 2e __ STA P1 
1139 : a5 37 __ LDA P10 ; (f + 2)
113b : 85 2f __ STA P2 
113d : 4c 3b 16 JMP $163b ; (nformf.s300 + 0)
.s2:
1140 : a5 35 __ LDA P8 ; (f + 0)
1142 : 85 2d __ STA P0 
1144 : a5 36 __ LDA P9 ; (f + 1)
1146 : 85 2e __ STA P1 
1148 : a5 37 __ LDA P10 ; (f + 2)
114a : 85 2f __ STA P2 
114c : a5 38 __ LDA P11 ; (f + 3)
114e : 85 30 __ STA P3 
1150 : a0 06 __ LDY #$06
1152 : b1 31 __ LDA (P4),y ; (si + 0)
1154 : f0 09 __ BEQ $115f ; (nformf.s3 + 0)
.s4:
1156 : a9 2b __ LDA #$2b
1158 : a0 00 __ LDY #$00
115a : 91 33 __ STA (P6),y ; (str + 0)
115c : 4c 3b 16 JMP $163b ; (nformf.s300 + 0)
.s3:
115f : 20 51 16 JSR $1651 ; (isinf.s0 + 0)
1162 : aa __ __ TAX
1163 : a9 00 __ LDA #$00
1165 : 85 58 __ STA T9 + 0 
1167 : 8a __ __ TXA
1168 : f0 09 __ BEQ $1173 ; (nformf.s8 + 0)
.s228:
116a : a9 00 __ LDA #$00
116c : 85 47 __ STA T0 + 0 
116e : a9 02 __ LDA #$02
1170 : 4c 0d 16 JMP $160d ; (nformf.s7 + 0)
.s8:
1173 : a5 31 __ LDA P4 ; (si + 0)
1175 : 85 4f __ STA T2 + 0 
1177 : a5 32 __ LDA P5 ; (si + 1)
1179 : 85 50 __ STA T2 + 1 
117b : a0 02 __ LDY #$02
117d : b1 31 __ LDA (P4),y ; (si + 0)
117f : c9 ff __ CMP #$ff
1181 : d0 02 __ BNE $1185 ; (nformf.s196 + 0)
.s197:
1183 : a9 06 __ LDA #$06
.s196:
1185 : 86 53 __ STX T4 + 0 
1187 : 86 54 __ STX T4 + 1 
1189 : 85 51 __ STA T3 + 0 
118b : 85 56 __ STA T6 + 0 
118d : a5 38 __ LDA P11 ; (f + 3)
118f : 85 4a __ STA T0 + 3 
1191 : 29 7f __ AND #$7f
1193 : 05 37 __ ORA P10 ; (f + 2)
1195 : 05 36 __ ORA P9 ; (f + 1)
1197 : a6 35 __ LDX P8 ; (f + 0)
1199 : 86 47 __ STX T0 + 0 
119b : 05 35 __ ORA P8 ; (f + 0)
119d : d0 03 __ BNE $11a2 ; (nformf.s95 + 0)
119f : 4c d6 12 JMP $12d6 ; (nformf.s12 + 0)
.s95:
11a2 : a5 38 __ LDA P11 ; (f + 3)
11a4 : 10 03 __ BPL $11a9 ; (nformf.s1069 + 0)
11a6 : 4c 28 12 JMP $1228 ; (nformf.l17 + 0)
.s1069:
11a9 : c9 44 __ CMP #$44
11ab : d0 0d __ BNE $11ba ; (nformf.l1073 + 0)
.s1070:
11ad : a5 37 __ LDA P10 ; (f + 2)
11af : c9 7a __ CMP #$7a
11b1 : d0 07 __ BNE $11ba ; (nformf.l1073 + 0)
.s1071:
11b3 : a5 36 __ LDA P9 ; (f + 1)
11b5 : d0 03 __ BNE $11ba ; (nformf.l1073 + 0)
.s1072:
11b7 : 8a __ __ TXA
11b8 : f0 02 __ BEQ $11bc ; (nformf.l14 + 0)
.l1073:
11ba : 90 54 __ BCC $1210 ; (nformf.s94 + 0)
.l14:
11bc : 18 __ __ CLC
11bd : a5 53 __ LDA T4 + 0 
11bf : 69 03 __ ADC #$03
11c1 : 85 53 __ STA T4 + 0 
11c3 : 90 02 __ BCC $11c7 ; (nformf.s1126 + 0)
.s1125:
11c5 : e6 54 __ INC T4 + 1 
.s1126:
11c7 : a5 47 __ LDA T0 + 0 
11c9 : 85 3b __ STA ACCU + 0 
11cb : a5 48 __ LDA T0 + 1 
11cd : 85 3c __ STA ACCU + 1 
11cf : a5 49 __ LDA T0 + 2 
11d1 : 85 3d __ STA ACCU + 2 
11d3 : a5 4a __ LDA T0 + 3 
11d5 : 85 3e __ STA ACCU + 3 
11d7 : a9 00 __ LDA #$00
11d9 : 85 23 __ STA WORK + 0 
11db : 85 24 __ STA WORK + 1 
11dd : a9 7a __ LDA #$7a
11df : 85 25 __ STA WORK + 2 
11e1 : a9 44 __ LDA #$44
11e3 : 85 26 __ STA WORK + 3 
11e5 : 20 8b 16 JSR $168b ; (freg + 20)
11e8 : 20 71 18 JSR $1871 ; (crt_fdiv + 0)
11eb : a5 3b __ LDA ACCU + 0 
11ed : 85 47 __ STA T0 + 0 
11ef : a5 3c __ LDA ACCU + 1 
11f1 : 85 48 __ STA T0 + 1 
11f3 : a6 3d __ LDX ACCU + 2 
11f5 : 86 49 __ STX T0 + 2 
11f7 : a5 3e __ LDA ACCU + 3 
11f9 : 85 4a __ STA T0 + 3 
11fb : 30 13 __ BMI $1210 ; (nformf.s94 + 0)
.s1061:
11fd : c9 44 __ CMP #$44
11ff : d0 b9 __ BNE $11ba ; (nformf.l1073 + 0)
.s1062:
1201 : e0 7a __ CPX #$7a
1203 : d0 b5 __ BNE $11ba ; (nformf.l1073 + 0)
.s1063:
1205 : a5 3c __ LDA ACCU + 1 
1207 : 38 __ __ SEC
1208 : d0 b0 __ BNE $11ba ; (nformf.l1073 + 0)
.s1064:
120a : a5 3b __ LDA ACCU + 0 
120c : f0 ae __ BEQ $11bc ; (nformf.l14 + 0)
120e : d0 aa __ BNE $11ba ; (nformf.l1073 + 0)
.s94:
1210 : a5 4a __ LDA T0 + 3 
1212 : 30 14 __ BMI $1228 ; (nformf.l17 + 0)
.s1053:
1214 : c9 3f __ CMP #$3f
1216 : d0 0e __ BNE $1226 ; (nformf.s1049 + 0)
.s1054:
1218 : a5 49 __ LDA T0 + 2 
121a : c9 80 __ CMP #$80
121c : d0 08 __ BNE $1226 ; (nformf.s1049 + 0)
.s1055:
121e : a5 48 __ LDA T0 + 1 
1220 : d0 04 __ BNE $1226 ; (nformf.s1049 + 0)
.s1056:
1222 : a5 47 __ LDA T0 + 0 
1224 : f0 49 __ BEQ $126f ; (nformf.s93 + 0)
.s1049:
1226 : b0 47 __ BCS $126f ; (nformf.s93 + 0)
.l17:
1228 : 38 __ __ SEC
1229 : a5 53 __ LDA T4 + 0 
122b : e9 03 __ SBC #$03
122d : 85 53 __ STA T4 + 0 
122f : b0 02 __ BCS $1233 ; (nformf.s1120 + 0)
.s1119:
1231 : c6 54 __ DEC T4 + 1 
.s1120:
1233 : a9 00 __ LDA #$00
1235 : 85 3b __ STA ACCU + 0 
1237 : 85 3c __ STA ACCU + 1 
1239 : a9 7a __ LDA #$7a
123b : 85 3d __ STA ACCU + 2 
123d : a9 44 __ LDA #$44
123f : 85 3e __ STA ACCU + 3 
1241 : a2 47 __ LDX #$47
1243 : 20 7b 16 JSR $167b ; (freg + 4)
1246 : 20 a9 17 JSR $17a9 ; (crt_fmul + 0)
1249 : a5 3b __ LDA ACCU + 0 
124b : 85 47 __ STA T0 + 0 
124d : a5 3c __ LDA ACCU + 1 
124f : 85 48 __ STA T0 + 1 
1251 : a6 3d __ LDX ACCU + 2 
1253 : 86 49 __ STX T0 + 2 
1255 : a5 3e __ LDA ACCU + 3 
1257 : 85 4a __ STA T0 + 3 
1259 : 30 cd __ BMI $1228 ; (nformf.l17 + 0)
.s1045:
125b : c9 3f __ CMP #$3f
125d : 90 c9 __ BCC $1228 ; (nformf.l17 + 0)
.s1130:
125f : d0 0e __ BNE $126f ; (nformf.s93 + 0)
.s1046:
1261 : e0 80 __ CPX #$80
1263 : 90 c3 __ BCC $1228 ; (nformf.l17 + 0)
.s1131:
1265 : d0 08 __ BNE $126f ; (nformf.s93 + 0)
.s1047:
1267 : a5 3c __ LDA ACCU + 1 
1269 : d0 bb __ BNE $1226 ; (nformf.s1049 + 0)
.s1048:
126b : a5 3b __ LDA ACCU + 0 
126d : d0 b7 __ BNE $1226 ; (nformf.s1049 + 0)
.s93:
126f : a5 4a __ LDA T0 + 3 
1271 : 30 63 __ BMI $12d6 ; (nformf.s12 + 0)
.s1037:
1273 : c9 41 __ CMP #$41
1275 : d0 0e __ BNE $1285 ; (nformf.l1041 + 0)
.s1038:
1277 : a5 49 __ LDA T0 + 2 
1279 : c9 20 __ CMP #$20
127b : d0 08 __ BNE $1285 ; (nformf.l1041 + 0)
.s1039:
127d : a5 48 __ LDA T0 + 1 
127f : d0 04 __ BNE $1285 ; (nformf.l1041 + 0)
.s1040:
1281 : a5 47 __ LDA T0 + 0 
1283 : f0 02 __ BEQ $1287 ; (nformf.l20 + 0)
.l1041:
1285 : 90 4f __ BCC $12d6 ; (nformf.s12 + 0)
.l20:
1287 : e6 53 __ INC T4 + 0 
1289 : d0 02 __ BNE $128d ; (nformf.s1124 + 0)
.s1123:
128b : e6 54 __ INC T4 + 1 
.s1124:
128d : a5 47 __ LDA T0 + 0 
128f : 85 3b __ STA ACCU + 0 
1291 : a5 48 __ LDA T0 + 1 
1293 : 85 3c __ STA ACCU + 1 
1295 : a5 49 __ LDA T0 + 2 
1297 : 85 3d __ STA ACCU + 2 
1299 : a5 4a __ LDA T0 + 3 
129b : 85 3e __ STA ACCU + 3 
129d : a9 00 __ LDA #$00
129f : 85 23 __ STA WORK + 0 
12a1 : 85 24 __ STA WORK + 1 
12a3 : a9 20 __ LDA #$20
12a5 : 85 25 __ STA WORK + 2 
12a7 : a9 41 __ LDA #$41
12a9 : 85 26 __ STA WORK + 3 
12ab : 20 8b 16 JSR $168b ; (freg + 20)
12ae : 20 71 18 JSR $1871 ; (crt_fdiv + 0)
12b1 : a5 3b __ LDA ACCU + 0 
12b3 : 85 47 __ STA T0 + 0 
12b5 : a5 3c __ LDA ACCU + 1 
12b7 : 85 48 __ STA T0 + 1 
12b9 : a6 3d __ LDX ACCU + 2 
12bb : 86 49 __ STX T0 + 2 
12bd : a5 3e __ LDA ACCU + 3 
12bf : 85 4a __ STA T0 + 3 
12c1 : 30 13 __ BMI $12d6 ; (nformf.s12 + 0)
.s1029:
12c3 : c9 41 __ CMP #$41
12c5 : d0 be __ BNE $1285 ; (nformf.l1041 + 0)
.s1030:
12c7 : e0 20 __ CPX #$20
12c9 : d0 ba __ BNE $1285 ; (nformf.l1041 + 0)
.s1031:
12cb : a5 3c __ LDA ACCU + 1 
12cd : 38 __ __ SEC
12ce : d0 b5 __ BNE $1285 ; (nformf.l1041 + 0)
.s1032:
12d0 : a5 3b __ LDA ACCU + 0 
12d2 : f0 b3 __ BEQ $1287 ; (nformf.l20 + 0)
12d4 : d0 af __ BNE $1285 ; (nformf.l1041 + 0)
.s12:
12d6 : ad f8 9e LDA $9ef8 ; (sstack + 0)
12d9 : c9 65 __ CMP #$65
12db : d0 04 __ BNE $12e1 ; (nformf.s1003 + 0)
.s1002:
12dd : a9 01 __ LDA #$01
12df : d0 02 __ BNE $12e3 ; (nformf.s1004 + 0)
.s1003:
12e1 : a9 00 __ LDA #$00
.s1004:
12e3 : 85 59 __ STA T10 + 0 
12e5 : a6 51 __ LDX T3 + 0 
12e7 : e8 __ __ INX
12e8 : 86 55 __ STX T5 + 0 
12ea : ad f8 9e LDA $9ef8 ; (sstack + 0)
12ed : c9 67 __ CMP #$67
12ef : d0 13 __ BNE $1304 ; (nformf.s24 + 0)
.s22:
12f1 : a5 54 __ LDA T4 + 1 
12f3 : 30 08 __ BMI $12fd ; (nformf.s25 + 0)
.s1025:
12f5 : d0 06 __ BNE $12fd ; (nformf.s25 + 0)
.s1024:
12f7 : a5 53 __ LDA T4 + 0 
12f9 : c9 04 __ CMP #$04
12fb : 90 07 __ BCC $1304 ; (nformf.s24 + 0)
.s25:
12fd : a9 01 __ LDA #$01
12ff : 85 59 __ STA T10 + 0 
1301 : 4c 73 15 JMP $1573 ; (nformf.s30 + 0)
.s24:
1304 : a5 59 __ LDA T10 + 0 
1306 : d0 f9 __ BNE $1301 ; (nformf.s25 + 4)
.s92:
1308 : 24 54 __ BIT T4 + 1 
130a : 10 43 __ BPL $134f ; (nformf.s34 + 0)
.s33:
130c : a5 47 __ LDA T0 + 0 
130e : 85 3b __ STA ACCU + 0 
1310 : a5 48 __ LDA T0 + 1 
1312 : 85 3c __ STA ACCU + 1 
1314 : a5 49 __ LDA T0 + 2 
1316 : 85 3d __ STA ACCU + 2 
1318 : a5 4a __ LDA T0 + 3 
131a : 85 3e __ STA ACCU + 3 
.l1081:
131c : a9 00 __ LDA #$00
131e : 85 23 __ STA WORK + 0 
1320 : 85 24 __ STA WORK + 1 
1322 : a9 20 __ LDA #$20
1324 : 85 25 __ STA WORK + 2 
1326 : a9 41 __ LDA #$41
1328 : 85 26 __ STA WORK + 3 
132a : 20 8b 16 JSR $168b ; (freg + 20)
132d : 20 71 18 JSR $1871 ; (crt_fdiv + 0)
1330 : 18 __ __ CLC
1331 : a5 53 __ LDA T4 + 0 
1333 : 69 01 __ ADC #$01
1335 : 85 53 __ STA T4 + 0 
1337 : a5 54 __ LDA T4 + 1 
1339 : 69 00 __ ADC #$00
133b : 85 54 __ STA T4 + 1 
133d : 30 dd __ BMI $131c ; (nformf.l1081 + 0)
.s1082:
133f : a5 3e __ LDA ACCU + 3 
1341 : 85 4a __ STA T0 + 3 
1343 : a5 3d __ LDA ACCU + 2 
1345 : 85 49 __ STA T0 + 2 
1347 : a5 3c __ LDA ACCU + 1 
1349 : 85 48 __ STA T0 + 1 
134b : a5 3b __ LDA ACCU + 0 
134d : 85 47 __ STA T0 + 0 
.s34:
134f : 18 __ __ CLC
1350 : a5 51 __ LDA T3 + 0 
1352 : 65 53 __ ADC T4 + 0 
1354 : 18 __ __ CLC
1355 : 69 01 __ ADC #$01
1357 : 85 55 __ STA T5 + 0 
1359 : c9 07 __ CMP #$07
135b : 90 14 __ BCC $1371 ; (nformf.s35 + 0)
.s36:
135d : ad 95 1b LDA $1b95 ; (fround5 + 24)
1360 : 85 4b __ STA T1 + 0 
1362 : ad 96 1b LDA $1b96 ; (fround5 + 25)
1365 : 85 4c __ STA T1 + 1 
1367 : ad 97 1b LDA $1b97 ; (fround5 + 26)
136a : 85 4d __ STA T1 + 2 
136c : ad 98 1b LDA $1b98 ; (fround5 + 27)
136f : b0 15 __ BCS $1386 ; (nformf.s319 + 0)
.s35:
1371 : 0a __ __ ASL
1372 : 0a __ __ ASL
1373 : aa __ __ TAX
1374 : bd 79 1b LDA $1b79,x ; (divmod32 + 213)
1377 : 85 4b __ STA T1 + 0 
1379 : bd 7a 1b LDA $1b7a,x ; (divmod32 + 214)
137c : 85 4c __ STA T1 + 1 
137e : bd 7b 1b LDA $1b7b,x ; (spentry + 0)
1381 : 85 4d __ STA T1 + 2 
1383 : bd 7c 1b LDA $1b7c,x ; (giocharmap + 0)
.s319:
1386 : 85 4e __ STA T1 + 3 
1388 : a5 47 __ LDA T0 + 0 
138a : 85 3b __ STA ACCU + 0 
138c : a5 48 __ LDA T0 + 1 
138e : 85 3c __ STA ACCU + 1 
1390 : a5 49 __ LDA T0 + 2 
1392 : 85 3d __ STA ACCU + 2 
1394 : a5 4a __ LDA T0 + 3 
1396 : 85 3e __ STA ACCU + 3 
1398 : a2 4b __ LDX #$4b
139a : 20 7b 16 JSR $167b ; (freg + 4)
139d : 20 c2 16 JSR $16c2 ; (faddsub + 6)
13a0 : a5 3c __ LDA ACCU + 1 
13a2 : 85 36 __ STA P9 ; (f + 1)
13a4 : a5 3d __ LDA ACCU + 2 
13a6 : 85 37 __ STA P10 ; (f + 2)
13a8 : a6 3b __ LDX ACCU + 0 
13aa : a5 3e __ LDA ACCU + 3 
13ac : 85 38 __ STA P11 ; (f + 3)
13ae : 30 3a __ BMI $13ea ; (nformf.s31 + 0)
.s1011:
13b0 : c9 41 __ CMP #$41
13b2 : d0 0d __ BNE $13c1 ; (nformf.s1015 + 0)
.s1012:
13b4 : a5 37 __ LDA P10 ; (f + 2)
13b6 : c9 20 __ CMP #$20
13b8 : d0 07 __ BNE $13c1 ; (nformf.s1015 + 0)
.s1013:
13ba : a5 36 __ LDA P9 ; (f + 1)
13bc : d0 03 __ BNE $13c1 ; (nformf.s1015 + 0)
.s1014:
13be : 8a __ __ TXA
13bf : f0 02 __ BEQ $13c3 ; (nformf.s38 + 0)
.s1015:
13c1 : 90 27 __ BCC $13ea ; (nformf.s31 + 0)
.s38:
13c3 : a9 00 __ LDA #$00
13c5 : 85 23 __ STA WORK + 0 
13c7 : 85 24 __ STA WORK + 1 
13c9 : a9 20 __ LDA #$20
13cb : 85 25 __ STA WORK + 2 
13cd : a9 41 __ LDA #$41
13cf : 85 26 __ STA WORK + 3 
13d1 : 20 8b 16 JSR $168b ; (freg + 20)
13d4 : 20 71 18 JSR $1871 ; (crt_fdiv + 0)
13d7 : a5 3c __ LDA ACCU + 1 
13d9 : 85 36 __ STA P9 ; (f + 1)
13db : a5 3d __ LDA ACCU + 2 
13dd : 85 37 __ STA P10 ; (f + 2)
13df : a5 3e __ LDA ACCU + 3 
13e1 : 85 38 __ STA P11 ; (f + 3)
13e3 : a6 51 __ LDX T3 + 0 
13e5 : ca __ __ DEX
13e6 : 86 56 __ STX T6 + 0 
13e8 : a6 3b __ LDX ACCU + 0 
.s31:
13ea : 38 __ __ SEC
13eb : a5 55 __ LDA T5 + 0 
13ed : e5 56 __ SBC T6 + 0 
13ef : 85 51 __ STA T3 + 0 
13f1 : a9 14 __ LDA #$14
13f3 : c5 55 __ CMP T5 + 0 
13f5 : b0 02 __ BCS $13f9 ; (nformf.s49 + 0)
.s47:
13f7 : 85 55 __ STA T5 + 0 
.s49:
13f9 : a5 51 __ LDA T3 + 0 
13fb : d0 08 __ BNE $1405 ; (nformf.s91 + 0)
.s50:
13fd : a9 30 __ LDA #$30
13ff : a4 58 __ LDY T9 + 0 
1401 : 91 33 __ STA (P6),y ; (str + 0)
1403 : e6 58 __ INC T9 + 0 
.s91:
1405 : a9 00 __ LDA #$00
1407 : 85 5a __ STA T11 + 0 
1409 : c5 51 __ CMP T3 + 0 
140b : f0 6f __ BEQ $147c ; (nformf.l57 + 0)
.s59:
140d : c9 07 __ CMP #$07
140f : 90 04 __ BCC $1415 ; (nformf.s61 + 0)
.l60:
1411 : a9 30 __ LDA #$30
1413 : b0 55 __ BCS $146a ; (nformf.l53 + 0)
.s61:
1415 : 86 3b __ STX ACCU + 0 
1417 : 86 47 __ STX T0 + 0 
1419 : a5 36 __ LDA P9 ; (f + 1)
141b : 85 3c __ STA ACCU + 1 
141d : 85 48 __ STA T0 + 1 
141f : a5 37 __ LDA P10 ; (f + 2)
1421 : 85 3d __ STA ACCU + 2 
1423 : 85 49 __ STA T0 + 2 
1425 : a5 38 __ LDA P11 ; (f + 3)
1427 : 85 3e __ STA ACCU + 3 
1429 : 85 4a __ STA T0 + 3 
142b : 20 0b 1a JSR $1a0b ; (f32_to_i16 + 0)
142e : a5 3b __ LDA ACCU + 0 
1430 : 85 57 __ STA T7 + 0 
1432 : 20 59 1a JSR $1a59 ; (sint16_to_float + 0)
1435 : a2 47 __ LDX #$47
1437 : 20 7b 16 JSR $167b ; (freg + 4)
143a : a5 3e __ LDA ACCU + 3 
143c : 49 80 __ EOR #$80
143e : 85 3e __ STA ACCU + 3 
1440 : 20 c2 16 JSR $16c2 ; (faddsub + 6)
1443 : a9 00 __ LDA #$00
1445 : 85 23 __ STA WORK + 0 
1447 : 85 24 __ STA WORK + 1 
1449 : a9 20 __ LDA #$20
144b : 85 25 __ STA WORK + 2 
144d : a9 41 __ LDA #$41
144f : 85 26 __ STA WORK + 3 
1451 : 20 8b 16 JSR $168b ; (freg + 20)
1454 : 20 a9 17 JSR $17a9 ; (crt_fmul + 0)
1457 : a5 3c __ LDA ACCU + 1 
1459 : 85 36 __ STA P9 ; (f + 1)
145b : a5 3d __ LDA ACCU + 2 
145d : 85 37 __ STA P10 ; (f + 2)
145f : a5 3e __ LDA ACCU + 3 
1461 : 85 38 __ STA P11 ; (f + 3)
1463 : 18 __ __ CLC
1464 : a5 57 __ LDA T7 + 0 
1466 : 69 30 __ ADC #$30
1468 : a6 3b __ LDX ACCU + 0 
.l53:
146a : a4 58 __ LDY T9 + 0 
146c : 91 33 __ STA (P6),y ; (str + 0)
146e : e6 58 __ INC T9 + 0 
1470 : e6 5a __ INC T11 + 0 
1472 : a5 5a __ LDA T11 + 0 
1474 : c5 55 __ CMP T5 + 0 
1476 : b0 14 __ BCS $148c ; (nformf.s56 + 0)
.s54:
1478 : c5 51 __ CMP T3 + 0 
147a : d0 91 __ BNE $140d ; (nformf.s59 + 0)
.l57:
147c : a9 2e __ LDA #$2e
147e : a4 58 __ LDY T9 + 0 
1480 : 91 33 __ STA (P6),y ; (str + 0)
1482 : e6 58 __ INC T9 + 0 
1484 : a5 5a __ LDA T11 + 0 
1486 : c9 07 __ CMP #$07
1488 : 90 8b __ BCC $1415 ; (nformf.s61 + 0)
148a : b0 85 __ BCS $1411 ; (nformf.l60 + 0)
.s56:
148c : a5 59 __ LDA T10 + 0 
148e : f0 66 __ BEQ $14f6 ; (nformf.s9 + 0)
.s63:
1490 : a0 03 __ LDY #$03
1492 : b1 4f __ LDA (T2 + 0),y 
1494 : 69 03 __ ADC #$03
1496 : a4 58 __ LDY T9 + 0 
1498 : 91 33 __ STA (P6),y ; (str + 0)
149a : c8 __ __ INY
149b : 84 58 __ STY T9 + 0 
149d : 24 54 __ BIT T4 + 1 
149f : 30 06 __ BMI $14a7 ; (nformf.s66 + 0)
.s67:
14a1 : a9 2b __ LDA #$2b
14a3 : 91 33 __ STA (P6),y ; (str + 0)
14a5 : d0 11 __ BNE $14b8 ; (nformf.s68 + 0)
.s66:
14a7 : a9 2d __ LDA #$2d
14a9 : 91 33 __ STA (P6),y ; (str + 0)
14ab : 38 __ __ SEC
14ac : a9 00 __ LDA #$00
14ae : e5 53 __ SBC T4 + 0 
14b0 : 85 53 __ STA T4 + 0 
14b2 : a9 00 __ LDA #$00
14b4 : e5 54 __ SBC T4 + 1 
14b6 : 85 54 __ STA T4 + 1 
.s68:
14b8 : e6 58 __ INC T9 + 0 
14ba : a5 53 __ LDA T4 + 0 
14bc : 85 3b __ STA ACCU + 0 
14be : a5 54 __ LDA T4 + 1 
14c0 : 85 3c __ STA ACCU + 1 
14c2 : a9 0a __ LDA #$0a
14c4 : 85 23 __ STA WORK + 0 
14c6 : a9 00 __ LDA #$00
14c8 : 85 24 __ STA WORK + 1 
14ca : 20 1f 19 JSR $191f ; (divs16 + 0)
14cd : 18 __ __ CLC
14ce : a5 3b __ LDA ACCU + 0 
14d0 : 69 30 __ ADC #$30
14d2 : a4 58 __ LDY T9 + 0 
14d4 : 91 33 __ STA (P6),y ; (str + 0)
14d6 : e6 58 __ INC T9 + 0 
14d8 : a5 53 __ LDA T4 + 0 
14da : 85 3b __ STA ACCU + 0 
14dc : a5 54 __ LDA T4 + 1 
14de : 85 3c __ STA ACCU + 1 
14e0 : a9 0a __ LDA #$0a
14e2 : 85 23 __ STA WORK + 0 
14e4 : a9 00 __ LDA #$00
14e6 : 85 24 __ STA WORK + 1 
14e8 : 20 de 19 JSR $19de ; (mods16 + 0)
14eb : 18 __ __ CLC
14ec : a5 25 __ LDA WORK + 2 
14ee : 69 30 __ ADC #$30
14f0 : a4 58 __ LDY T9 + 0 
14f2 : 91 33 __ STA (P6),y ; (str + 0)
14f4 : e6 58 __ INC T9 + 0 
.s9:
14f6 : a5 58 __ LDA T9 + 0 
14f8 : a0 01 __ LDY #$01
14fa : d1 31 __ CMP (P4),y ; (si + 0)
14fc : b0 5f __ BCS $155d ; (nformf.s1001 + 0)
.s69:
14fe : a0 07 __ LDY #$07
1500 : b1 31 __ LDA (P4),y ; (si + 0)
1502 : f0 04 __ BEQ $1508 ; (nformf.s73 + 0)
.s1083:
1504 : a6 58 __ LDX T9 + 0 
1506 : 90 5c __ BCC $1564 ; (nformf.l75 + 0)
.s73:
1508 : a5 58 __ LDA T9 + 0 
150a : f0 32 __ BEQ $153e ; (nformf.s82 + 0)
.s112:
150c : a9 01 __ LDA #$01
150e : 85 55 __ STA T5 + 0 
1510 : 85 4f __ STA T2 + 0 
1512 : a6 34 __ LDX P7 ; (str + 1)
1514 : 38 __ __ SEC
.l1116:
1515 : a0 01 __ LDY #$01
1517 : b1 31 __ LDA (P4),y ; (si + 0)
1519 : e5 4f __ SBC T2 + 0 
151b : 85 51 __ STA T3 + 0 
151d : 8a __ __ TXA
151e : 69 ff __ ADC #$ff
1520 : 85 52 __ STA T3 + 1 
1522 : 38 __ __ SEC
1523 : a5 58 __ LDA T9 + 0 
1525 : e5 4f __ SBC T2 + 0 
1527 : 85 53 __ STA T4 + 0 
1529 : 8a __ __ TXA
152a : 69 ff __ ADC #$ff
152c : 85 54 __ STA T4 + 1 
152e : a4 33 __ LDY P6 ; (str + 0)
1530 : b1 53 __ LDA (T4 + 0),y 
1532 : 91 51 __ STA (T3 + 0),y 
1534 : e6 4f __ INC T2 + 0 
1536 : e6 55 __ INC T5 + 0 
1538 : a5 58 __ LDA T9 + 0 
153a : c5 55 __ CMP T5 + 0 
153c : b0 d7 __ BCS $1515 ; (nformf.l1116 + 0)
.s82:
153e : a9 00 __ LDA #$00
1540 : 85 53 __ STA T4 + 0 
1542 : 90 08 __ BCC $154c ; (nformf.l83 + 0)
.s84:
1544 : a9 20 __ LDA #$20
1546 : a4 53 __ LDY T4 + 0 
1548 : 91 33 __ STA (P6),y ; (str + 0)
154a : e6 53 __ INC T4 + 0 
.l83:
154c : a0 01 __ LDY #$01
154e : b1 31 __ LDA (P4),y ; (si + 0)
1550 : 38 __ __ SEC
1551 : e5 58 __ SBC T9 + 0 
1553 : 90 ef __ BCC $1544 ; (nformf.s84 + 0)
.s1005:
1555 : c5 53 __ CMP T4 + 0 
1557 : 90 02 __ BCC $155b ; (nformf.s74 + 0)
.s1118:
1559 : d0 e9 __ BNE $1544 ; (nformf.s84 + 0)
.s74:
155b : b1 31 __ LDA (P4),y ; (si + 0)
.s1001:
155d : 85 3b __ STA ACCU + 0 
155f : a9 00 __ LDA #$00
1561 : 85 3c __ STA ACCU + 1 
1563 : 60 __ __ RTS
.l75:
1564 : 8a __ __ TXA
1565 : a0 01 __ LDY #$01
1567 : d1 31 __ CMP (P4),y ; (si + 0)
1569 : b0 f0 __ BCS $155b ; (nformf.s74 + 0)
.s76:
156b : a8 __ __ TAY
156c : a9 20 __ LDA #$20
156e : 91 33 __ STA (P6),y ; (str + 0)
1570 : e8 __ __ INX
1571 : 90 f1 __ BCC $1564 ; (nformf.l75 + 0)
.s30:
1573 : a5 55 __ LDA T5 + 0 
1575 : c9 07 __ CMP #$07
1577 : 90 14 __ BCC $158d ; (nformf.s41 + 0)
.s42:
1579 : ad 95 1b LDA $1b95 ; (fround5 + 24)
157c : 85 4b __ STA T1 + 0 
157e : ad 96 1b LDA $1b96 ; (fround5 + 25)
1581 : 85 4c __ STA T1 + 1 
1583 : ad 97 1b LDA $1b97 ; (fround5 + 26)
1586 : 85 4d __ STA T1 + 2 
1588 : ad 98 1b LDA $1b98 ; (fround5 + 27)
158b : b0 15 __ BCS $15a2 ; (nformf.s312 + 0)
.s41:
158d : 0a __ __ ASL
158e : 0a __ __ ASL
158f : aa __ __ TAX
1590 : bd 79 1b LDA $1b79,x ; (divmod32 + 213)
1593 : 85 4b __ STA T1 + 0 
1595 : bd 7a 1b LDA $1b7a,x ; (divmod32 + 214)
1598 : 85 4c __ STA T1 + 1 
159a : bd 7b 1b LDA $1b7b,x ; (spentry + 0)
159d : 85 4d __ STA T1 + 2 
159f : bd 7c 1b LDA $1b7c,x ; (giocharmap + 0)
.s312:
15a2 : 85 4e __ STA T1 + 3 
15a4 : a5 47 __ LDA T0 + 0 
15a6 : 85 3b __ STA ACCU + 0 
15a8 : a5 48 __ LDA T0 + 1 
15aa : 85 3c __ STA ACCU + 1 
15ac : a5 49 __ LDA T0 + 2 
15ae : 85 3d __ STA ACCU + 2 
15b0 : a5 4a __ LDA T0 + 3 
15b2 : 85 3e __ STA ACCU + 3 
15b4 : a2 4b __ LDX #$4b
15b6 : 20 7b 16 JSR $167b ; (freg + 4)
15b9 : 20 c2 16 JSR $16c2 ; (faddsub + 6)
15bc : a5 3c __ LDA ACCU + 1 
15be : 85 36 __ STA P9 ; (f + 1)
15c0 : a5 3d __ LDA ACCU + 2 
15c2 : 85 37 __ STA P10 ; (f + 2)
15c4 : a6 3b __ LDX ACCU + 0 
15c6 : a5 3e __ LDA ACCU + 3 
15c8 : 85 38 __ STA P11 ; (f + 3)
15ca : 10 03 __ BPL $15cf ; (nformf.s1019 + 0)
15cc : 4c ea 13 JMP $13ea ; (nformf.s31 + 0)
.s1019:
15cf : c9 41 __ CMP #$41
15d1 : d0 0d __ BNE $15e0 ; (nformf.s1023 + 0)
.s1020:
15d3 : a5 37 __ LDA P10 ; (f + 2)
15d5 : c9 20 __ CMP #$20
15d7 : d0 07 __ BNE $15e0 ; (nformf.s1023 + 0)
.s1021:
15d9 : a5 36 __ LDA P9 ; (f + 1)
15db : d0 03 __ BNE $15e0 ; (nformf.s1023 + 0)
.s1022:
15dd : 8a __ __ TXA
15de : f0 02 __ BEQ $15e2 ; (nformf.s44 + 0)
.s1023:
15e0 : 90 ea __ BCC $15cc ; (nformf.s312 + 42)
.s44:
15e2 : a9 00 __ LDA #$00
15e4 : 85 23 __ STA WORK + 0 
15e6 : 85 24 __ STA WORK + 1 
15e8 : a9 20 __ LDA #$20
15ea : 85 25 __ STA WORK + 2 
15ec : a9 41 __ LDA #$41
15ee : 85 26 __ STA WORK + 3 
15f0 : 20 8b 16 JSR $168b ; (freg + 20)
15f3 : 20 71 18 JSR $1871 ; (crt_fdiv + 0)
15f6 : a5 3c __ LDA ACCU + 1 
15f8 : 85 36 __ STA P9 ; (f + 1)
15fa : a5 3d __ LDA ACCU + 2 
15fc : 85 37 __ STA P10 ; (f + 2)
15fe : a5 3e __ LDA ACCU + 3 
1600 : 85 38 __ STA P11 ; (f + 3)
1602 : a6 3b __ LDX ACCU + 0 
1604 : e6 53 __ INC T4 + 0 
1606 : d0 c4 __ BNE $15cc ; (nformf.s312 + 42)
.s1121:
1608 : e6 54 __ INC T4 + 1 
160a : 4c ea 13 JMP $13ea ; (nformf.s31 + 0)
.s7:
160d : 85 4b __ STA T1 + 0 
160f : a0 03 __ LDY #$03
1611 : b1 31 __ LDA (P4),y ; (si + 0)
1613 : 18 __ __ CLC
1614 : 69 08 __ ADC #$08
1616 : a4 47 __ LDY T0 + 0 
1618 : 91 33 __ STA (P6),y ; (str + 0)
161a : 18 __ __ CLC
161b : a0 03 __ LDY #$03
161d : b1 31 __ LDA (P4),y ; (si + 0)
161f : 69 0d __ ADC #$0d
1621 : a4 47 __ LDY T0 + 0 
1623 : c8 __ __ INY
1624 : 91 33 __ STA (P6),y ; (str + 0)
1626 : a0 03 __ LDY #$03
1628 : b1 31 __ LDA (P4),y ; (si + 0)
162a : 18 __ __ CLC
162b : 69 05 __ ADC #$05
162d : a4 4b __ LDY T1 + 0 
162f : 91 33 __ STA (P6),y ; (str + 0)
1631 : 18 __ __ CLC
1632 : a5 58 __ LDA T9 + 0 
1634 : 69 03 __ ADC #$03
1636 : 85 58 __ STA T9 + 0 
1638 : 4c f6 14 JMP $14f6 ; (nformf.s9 + 0)
.s300:
163b : 20 51 16 JSR $1651 ; (isinf.s0 + 0)
163e : aa __ __ TAX
163f : a9 01 __ LDA #$01
1641 : 85 58 __ STA T9 + 0 
1643 : 8a __ __ TXA
1644 : d0 03 __ BNE $1649 ; (nformf.s226 + 0)
1646 : 4c 73 11 JMP $1173 ; (nformf.s8 + 0)
.s226:
1649 : a9 01 __ LDA #$01
164b : 85 47 __ STA T0 + 0 
164d : a9 03 __ LDA #$03
164f : d0 bc __ BNE $160d ; (nformf.s7 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
.s0:
1651 : 06 2f __ ASL P2 ; (f + 2)
1653 : a5 30 __ LDA P3 ; (f + 3)
1655 : 2a __ __ ROL
1656 : c9 ff __ CMP #$ff
1658 : d0 03 __ BNE $165d ; (isinf.s1003 + 0)
.s1002:
165a : a9 01 __ LDA #$01
165c : 60 __ __ RTS
.s1003:
165d : a9 00 __ LDA #$00
.s1001:
165f : 60 __ __ RTS
--------------------------------------------------------------------
1660 : __ __ __ BYT 50 52 45 53 53 20 4b 45 59 20 54 4f 20 53 54 4f : PRESS KEY TO STO
1670 : __ __ __ BYT 50 20 25 6c 64 0a 00                            : P %ld..
--------------------------------------------------------------------
freg: ; freg
1677 : b1 39 __ LDA (IP + 0),y 
1679 : c8 __ __ INY
167a : aa __ __ TAX
167b : b5 00 __ LDA $00,x 
167d : 85 23 __ STA WORK + 0 
167f : b5 01 __ LDA $01,x 
1681 : 85 24 __ STA WORK + 1 
1683 : b5 02 __ LDA $02,x 
1685 : 85 25 __ STA WORK + 2 
1687 : b5 03 __ LDA $03,x 
1689 : 85 26 __ STA WORK + 3 
168b : a5 25 __ LDA WORK + 2 
168d : 0a __ __ ASL
168e : a5 26 __ LDA WORK + 3 
1690 : 2a __ __ ROL
1691 : 85 28 __ STA WORK + 5 
1693 : f0 06 __ BEQ $169b ; (freg + 36)
1695 : a5 25 __ LDA WORK + 2 
1697 : 09 80 __ ORA #$80
1699 : 85 25 __ STA WORK + 2 
169b : a5 3d __ LDA ACCU + 2 
169d : 0a __ __ ASL
169e : a5 3e __ LDA ACCU + 3 
16a0 : 2a __ __ ROL
16a1 : 85 27 __ STA WORK + 4 
16a3 : f0 06 __ BEQ $16ab ; (freg + 52)
16a5 : a5 3d __ LDA ACCU + 2 
16a7 : 09 80 __ ORA #$80
16a9 : 85 3d __ STA ACCU + 2 
16ab : 60 __ __ RTS
16ac : 06 3e __ ASL ACCU + 3 
16ae : a5 27 __ LDA WORK + 4 
16b0 : 6a __ __ ROR
16b1 : 85 3e __ STA ACCU + 3 
16b3 : b0 06 __ BCS $16bb ; (freg + 68)
16b5 : a5 3d __ LDA ACCU + 2 
16b7 : 29 7f __ AND #$7f
16b9 : 85 3d __ STA ACCU + 2 
16bb : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
16bc : a5 26 __ LDA WORK + 3 
16be : 49 80 __ EOR #$80
16c0 : 85 26 __ STA WORK + 3 
16c2 : a9 ff __ LDA #$ff
16c4 : c5 27 __ CMP WORK + 4 
16c6 : f0 04 __ BEQ $16cc ; (faddsub + 16)
16c8 : c5 28 __ CMP WORK + 5 
16ca : d0 11 __ BNE $16dd ; (faddsub + 33)
16cc : a5 3e __ LDA ACCU + 3 
16ce : 09 7f __ ORA #$7f
16d0 : 85 3e __ STA ACCU + 3 
16d2 : a9 80 __ LDA #$80
16d4 : 85 3d __ STA ACCU + 2 
16d6 : a9 00 __ LDA #$00
16d8 : 85 3b __ STA ACCU + 0 
16da : 85 3c __ STA ACCU + 1 
16dc : 60 __ __ RTS
16dd : 38 __ __ SEC
16de : a5 27 __ LDA WORK + 4 
16e0 : e5 28 __ SBC WORK + 5 
16e2 : f0 38 __ BEQ $171c ; (faddsub + 96)
16e4 : aa __ __ TAX
16e5 : b0 25 __ BCS $170c ; (faddsub + 80)
16e7 : e0 e9 __ CPX #$e9
16e9 : b0 0e __ BCS $16f9 ; (faddsub + 61)
16eb : a5 28 __ LDA WORK + 5 
16ed : 85 27 __ STA WORK + 4 
16ef : a9 00 __ LDA #$00
16f1 : 85 3b __ STA ACCU + 0 
16f3 : 85 3c __ STA ACCU + 1 
16f5 : 85 3d __ STA ACCU + 2 
16f7 : f0 23 __ BEQ $171c ; (faddsub + 96)
16f9 : a5 3d __ LDA ACCU + 2 
16fb : 4a __ __ LSR
16fc : 66 3c __ ROR ACCU + 1 
16fe : 66 3b __ ROR ACCU + 0 
1700 : e8 __ __ INX
1701 : d0 f8 __ BNE $16fb ; (faddsub + 63)
1703 : 85 3d __ STA ACCU + 2 
1705 : a5 28 __ LDA WORK + 5 
1707 : 85 27 __ STA WORK + 4 
1709 : 4c 1c 17 JMP $171c ; (faddsub + 96)
170c : e0 18 __ CPX #$18
170e : b0 33 __ BCS $1743 ; (faddsub + 135)
1710 : a5 25 __ LDA WORK + 2 
1712 : 4a __ __ LSR
1713 : 66 24 __ ROR WORK + 1 
1715 : 66 23 __ ROR WORK + 0 
1717 : ca __ __ DEX
1718 : d0 f8 __ BNE $1712 ; (faddsub + 86)
171a : 85 25 __ STA WORK + 2 
171c : a5 3e __ LDA ACCU + 3 
171e : 29 80 __ AND #$80
1720 : 85 3e __ STA ACCU + 3 
1722 : 45 26 __ EOR WORK + 3 
1724 : 30 31 __ BMI $1757 ; (faddsub + 155)
1726 : 18 __ __ CLC
1727 : a5 3b __ LDA ACCU + 0 
1729 : 65 23 __ ADC WORK + 0 
172b : 85 3b __ STA ACCU + 0 
172d : a5 3c __ LDA ACCU + 1 
172f : 65 24 __ ADC WORK + 1 
1731 : 85 3c __ STA ACCU + 1 
1733 : a5 3d __ LDA ACCU + 2 
1735 : 65 25 __ ADC WORK + 2 
1737 : 85 3d __ STA ACCU + 2 
1739 : 90 08 __ BCC $1743 ; (faddsub + 135)
173b : 66 3d __ ROR ACCU + 2 
173d : 66 3c __ ROR ACCU + 1 
173f : 66 3b __ ROR ACCU + 0 
1741 : e6 27 __ INC WORK + 4 
1743 : a5 27 __ LDA WORK + 4 
1745 : c9 ff __ CMP #$ff
1747 : f0 83 __ BEQ $16cc ; (faddsub + 16)
1749 : 4a __ __ LSR
174a : 05 3e __ ORA ACCU + 3 
174c : 85 3e __ STA ACCU + 3 
174e : b0 06 __ BCS $1756 ; (faddsub + 154)
1750 : a5 3d __ LDA ACCU + 2 
1752 : 29 7f __ AND #$7f
1754 : 85 3d __ STA ACCU + 2 
1756 : 60 __ __ RTS
1757 : 38 __ __ SEC
1758 : a5 3b __ LDA ACCU + 0 
175a : e5 23 __ SBC WORK + 0 
175c : 85 3b __ STA ACCU + 0 
175e : a5 3c __ LDA ACCU + 1 
1760 : e5 24 __ SBC WORK + 1 
1762 : 85 3c __ STA ACCU + 1 
1764 : a5 3d __ LDA ACCU + 2 
1766 : e5 25 __ SBC WORK + 2 
1768 : 85 3d __ STA ACCU + 2 
176a : b0 19 __ BCS $1785 ; (faddsub + 201)
176c : 38 __ __ SEC
176d : a9 00 __ LDA #$00
176f : e5 3b __ SBC ACCU + 0 
1771 : 85 3b __ STA ACCU + 0 
1773 : a9 00 __ LDA #$00
1775 : e5 3c __ SBC ACCU + 1 
1777 : 85 3c __ STA ACCU + 1 
1779 : a9 00 __ LDA #$00
177b : e5 3d __ SBC ACCU + 2 
177d : 85 3d __ STA ACCU + 2 
177f : a5 3e __ LDA ACCU + 3 
1781 : 49 80 __ EOR #$80
1783 : 85 3e __ STA ACCU + 3 
1785 : a5 3d __ LDA ACCU + 2 
1787 : 30 ba __ BMI $1743 ; (faddsub + 135)
1789 : 05 3c __ ORA ACCU + 1 
178b : 05 3b __ ORA ACCU + 0 
178d : f0 0f __ BEQ $179e ; (faddsub + 226)
178f : c6 27 __ DEC WORK + 4 
1791 : f0 0b __ BEQ $179e ; (faddsub + 226)
1793 : 06 3b __ ASL ACCU + 0 
1795 : 26 3c __ ROL ACCU + 1 
1797 : 26 3d __ ROL ACCU + 2 
1799 : 10 f4 __ BPL $178f ; (faddsub + 211)
179b : 4c 43 17 JMP $1743 ; (faddsub + 135)
179e : a9 00 __ LDA #$00
17a0 : 85 3b __ STA ACCU + 0 
17a2 : 85 3c __ STA ACCU + 1 
17a4 : 85 3d __ STA ACCU + 2 
17a6 : 85 3e __ STA ACCU + 3 
17a8 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
17a9 : a5 3b __ LDA ACCU + 0 
17ab : 05 3c __ ORA ACCU + 1 
17ad : 05 3d __ ORA ACCU + 2 
17af : f0 0e __ BEQ $17bf ; (crt_fmul + 22)
17b1 : a5 23 __ LDA WORK + 0 
17b3 : 05 24 __ ORA WORK + 1 
17b5 : 05 25 __ ORA WORK + 2 
17b7 : d0 09 __ BNE $17c2 ; (crt_fmul + 25)
17b9 : 85 3b __ STA ACCU + 0 
17bb : 85 3c __ STA ACCU + 1 
17bd : 85 3d __ STA ACCU + 2 
17bf : 85 3e __ STA ACCU + 3 
17c1 : 60 __ __ RTS
17c2 : a5 3e __ LDA ACCU + 3 
17c4 : 45 26 __ EOR WORK + 3 
17c6 : 29 80 __ AND #$80
17c8 : 85 3e __ STA ACCU + 3 
17ca : a9 ff __ LDA #$ff
17cc : c5 27 __ CMP WORK + 4 
17ce : f0 42 __ BEQ $1812 ; (crt_fmul + 105)
17d0 : c5 28 __ CMP WORK + 5 
17d2 : f0 3e __ BEQ $1812 ; (crt_fmul + 105)
17d4 : a9 00 __ LDA #$00
17d6 : 85 29 __ STA WORK + 6 
17d8 : 85 2a __ STA WORK + 7 
17da : 85 2b __ STA WORK + 8 
17dc : a4 3b __ LDY ACCU + 0 
17de : a5 23 __ LDA WORK + 0 
17e0 : d0 06 __ BNE $17e8 ; (crt_fmul + 63)
17e2 : a5 24 __ LDA WORK + 1 
17e4 : f0 0a __ BEQ $17f0 ; (crt_fmul + 71)
17e6 : d0 05 __ BNE $17ed ; (crt_fmul + 68)
17e8 : 20 43 18 JSR $1843 ; (crt_fmul8 + 0)
17eb : a5 24 __ LDA WORK + 1 
17ed : 20 43 18 JSR $1843 ; (crt_fmul8 + 0)
17f0 : a5 25 __ LDA WORK + 2 
17f2 : 20 43 18 JSR $1843 ; (crt_fmul8 + 0)
17f5 : 38 __ __ SEC
17f6 : a5 2b __ LDA WORK + 8 
17f8 : 30 06 __ BMI $1800 ; (crt_fmul + 87)
17fa : 06 29 __ ASL WORK + 6 
17fc : 26 2a __ ROL WORK + 7 
17fe : 2a __ __ ROL
17ff : 18 __ __ CLC
1800 : 29 7f __ AND #$7f
1802 : 85 2b __ STA WORK + 8 
1804 : a5 27 __ LDA WORK + 4 
1806 : 65 28 __ ADC WORK + 5 
1808 : 90 19 __ BCC $1823 ; (crt_fmul + 122)
180a : e9 7f __ SBC #$7f
180c : b0 04 __ BCS $1812 ; (crt_fmul + 105)
180e : c9 ff __ CMP #$ff
1810 : d0 15 __ BNE $1827 ; (crt_fmul + 126)
1812 : a5 3e __ LDA ACCU + 3 
1814 : 09 7f __ ORA #$7f
1816 : 85 3e __ STA ACCU + 3 
1818 : a9 80 __ LDA #$80
181a : 85 3d __ STA ACCU + 2 
181c : a9 00 __ LDA #$00
181e : 85 3b __ STA ACCU + 0 
1820 : 85 3c __ STA ACCU + 1 
1822 : 60 __ __ RTS
1823 : e9 7e __ SBC #$7e
1825 : 90 15 __ BCC $183c ; (crt_fmul + 147)
1827 : 4a __ __ LSR
1828 : 05 3e __ ORA ACCU + 3 
182a : 85 3e __ STA ACCU + 3 
182c : a9 00 __ LDA #$00
182e : 6a __ __ ROR
182f : 05 2b __ ORA WORK + 8 
1831 : 85 3d __ STA ACCU + 2 
1833 : a5 2a __ LDA WORK + 7 
1835 : 85 3c __ STA ACCU + 1 
1837 : a5 29 __ LDA WORK + 6 
1839 : 85 3b __ STA ACCU + 0 
183b : 60 __ __ RTS
183c : a9 00 __ LDA #$00
183e : 85 3e __ STA ACCU + 3 
1840 : f0 d8 __ BEQ $181a ; (crt_fmul + 113)
1842 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
1843 : 38 __ __ SEC
1844 : 6a __ __ ROR
1845 : 90 1e __ BCC $1865 ; (crt_fmul8 + 34)
1847 : aa __ __ TAX
1848 : 18 __ __ CLC
1849 : 98 __ __ TYA
184a : 65 29 __ ADC WORK + 6 
184c : 85 29 __ STA WORK + 6 
184e : a5 2a __ LDA WORK + 7 
1850 : 65 3c __ ADC ACCU + 1 
1852 : 85 2a __ STA WORK + 7 
1854 : a5 2b __ LDA WORK + 8 
1856 : 65 3d __ ADC ACCU + 2 
1858 : 6a __ __ ROR
1859 : 85 2b __ STA WORK + 8 
185b : 8a __ __ TXA
185c : 66 2a __ ROR WORK + 7 
185e : 66 29 __ ROR WORK + 6 
1860 : 4a __ __ LSR
1861 : f0 0d __ BEQ $1870 ; (crt_fmul8 + 45)
1863 : b0 e2 __ BCS $1847 ; (crt_fmul8 + 4)
1865 : 66 2b __ ROR WORK + 8 
1867 : 66 2a __ ROR WORK + 7 
1869 : 66 29 __ ROR WORK + 6 
186b : 4a __ __ LSR
186c : 90 f7 __ BCC $1865 ; (crt_fmul8 + 34)
186e : d0 d7 __ BNE $1847 ; (crt_fmul8 + 4)
1870 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
1871 : a5 3b __ LDA ACCU + 0 
1873 : 05 3c __ ORA ACCU + 1 
1875 : 05 3d __ ORA ACCU + 2 
1877 : d0 03 __ BNE $187c ; (crt_fdiv + 11)
1879 : 85 3e __ STA ACCU + 3 
187b : 60 __ __ RTS
187c : a5 3e __ LDA ACCU + 3 
187e : 45 26 __ EOR WORK + 3 
1880 : 29 80 __ AND #$80
1882 : 85 3e __ STA ACCU + 3 
1884 : a5 28 __ LDA WORK + 5 
1886 : f0 62 __ BEQ $18ea ; (crt_fdiv + 121)
1888 : a5 27 __ LDA WORK + 4 
188a : c9 ff __ CMP #$ff
188c : f0 5c __ BEQ $18ea ; (crt_fdiv + 121)
188e : a9 00 __ LDA #$00
1890 : 85 29 __ STA WORK + 6 
1892 : 85 2a __ STA WORK + 7 
1894 : 85 2b __ STA WORK + 8 
1896 : a2 18 __ LDX #$18
1898 : a5 3b __ LDA ACCU + 0 
189a : c5 23 __ CMP WORK + 0 
189c : a5 3c __ LDA ACCU + 1 
189e : e5 24 __ SBC WORK + 1 
18a0 : a5 3d __ LDA ACCU + 2 
18a2 : e5 25 __ SBC WORK + 2 
18a4 : 90 13 __ BCC $18b9 ; (crt_fdiv + 72)
18a6 : a5 3b __ LDA ACCU + 0 
18a8 : e5 23 __ SBC WORK + 0 
18aa : 85 3b __ STA ACCU + 0 
18ac : a5 3c __ LDA ACCU + 1 
18ae : e5 24 __ SBC WORK + 1 
18b0 : 85 3c __ STA ACCU + 1 
18b2 : a5 3d __ LDA ACCU + 2 
18b4 : e5 25 __ SBC WORK + 2 
18b6 : 85 3d __ STA ACCU + 2 
18b8 : 38 __ __ SEC
18b9 : 26 29 __ ROL WORK + 6 
18bb : 26 2a __ ROL WORK + 7 
18bd : 26 2b __ ROL WORK + 8 
18bf : ca __ __ DEX
18c0 : f0 0a __ BEQ $18cc ; (crt_fdiv + 91)
18c2 : 06 3b __ ASL ACCU + 0 
18c4 : 26 3c __ ROL ACCU + 1 
18c6 : 26 3d __ ROL ACCU + 2 
18c8 : b0 dc __ BCS $18a6 ; (crt_fdiv + 53)
18ca : 90 cc __ BCC $1898 ; (crt_fdiv + 39)
18cc : 38 __ __ SEC
18cd : a5 2b __ LDA WORK + 8 
18cf : 30 06 __ BMI $18d7 ; (crt_fdiv + 102)
18d1 : 06 29 __ ASL WORK + 6 
18d3 : 26 2a __ ROL WORK + 7 
18d5 : 2a __ __ ROL
18d6 : 18 __ __ CLC
18d7 : 29 7f __ AND #$7f
18d9 : 85 2b __ STA WORK + 8 
18db : a5 27 __ LDA WORK + 4 
18dd : e5 28 __ SBC WORK + 5 
18df : 90 1a __ BCC $18fb ; (crt_fdiv + 138)
18e1 : 18 __ __ CLC
18e2 : 69 7f __ ADC #$7f
18e4 : b0 04 __ BCS $18ea ; (crt_fdiv + 121)
18e6 : c9 ff __ CMP #$ff
18e8 : d0 15 __ BNE $18ff ; (crt_fdiv + 142)
18ea : a5 3e __ LDA ACCU + 3 
18ec : 09 7f __ ORA #$7f
18ee : 85 3e __ STA ACCU + 3 
18f0 : a9 80 __ LDA #$80
18f2 : 85 3d __ STA ACCU + 2 
18f4 : a9 00 __ LDA #$00
18f6 : 85 3c __ STA ACCU + 1 
18f8 : 85 3b __ STA ACCU + 0 
18fa : 60 __ __ RTS
18fb : 69 7f __ ADC #$7f
18fd : 90 15 __ BCC $1914 ; (crt_fdiv + 163)
18ff : 4a __ __ LSR
1900 : 05 3e __ ORA ACCU + 3 
1902 : 85 3e __ STA ACCU + 3 
1904 : a9 00 __ LDA #$00
1906 : 6a __ __ ROR
1907 : 05 2b __ ORA WORK + 8 
1909 : 85 3d __ STA ACCU + 2 
190b : a5 2a __ LDA WORK + 7 
190d : 85 3c __ STA ACCU + 1 
190f : a5 29 __ LDA WORK + 6 
1911 : 85 3b __ STA ACCU + 0 
1913 : 60 __ __ RTS
1914 : a9 00 __ LDA #$00
1916 : 85 3e __ STA ACCU + 3 
1918 : 85 3d __ STA ACCU + 2 
191a : 85 3c __ STA ACCU + 1 
191c : 85 3b __ STA ACCU + 0 
191e : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
191f : 24 3c __ BIT ACCU + 1 
1921 : 10 0d __ BPL $1930 ; (divs16 + 17)
1923 : 20 3d 19 JSR $193d ; (negaccu + 0)
1926 : 24 24 __ BIT WORK + 1 
1928 : 10 0d __ BPL $1937 ; (divs16 + 24)
192a : 20 4b 19 JSR $194b ; (negtmp + 0)
192d : 4c 59 19 JMP $1959 ; (divmod + 0)
1930 : 24 24 __ BIT WORK + 1 
1932 : 10 f9 __ BPL $192d ; (divs16 + 14)
1934 : 20 4b 19 JSR $194b ; (negtmp + 0)
1937 : 20 59 19 JSR $1959 ; (divmod + 0)
193a : 4c 3d 19 JMP $193d ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
193d : 38 __ __ SEC
193e : a9 00 __ LDA #$00
1940 : e5 3b __ SBC ACCU + 0 
1942 : 85 3b __ STA ACCU + 0 
1944 : a9 00 __ LDA #$00
1946 : e5 3c __ SBC ACCU + 1 
1948 : 85 3c __ STA ACCU + 1 
194a : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
194b : 38 __ __ SEC
194c : a9 00 __ LDA #$00
194e : e5 23 __ SBC WORK + 0 
1950 : 85 23 __ STA WORK + 0 
1952 : a9 00 __ LDA #$00
1954 : e5 24 __ SBC WORK + 1 
1956 : 85 24 __ STA WORK + 1 
1958 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
1959 : a5 3c __ LDA ACCU + 1 
195b : d0 31 __ BNE $198e ; (divmod + 53)
195d : a5 24 __ LDA WORK + 1 
195f : d0 1e __ BNE $197f ; (divmod + 38)
1961 : 85 26 __ STA WORK + 3 
1963 : a2 04 __ LDX #$04
1965 : 06 3b __ ASL ACCU + 0 
1967 : 2a __ __ ROL
1968 : c5 23 __ CMP WORK + 0 
196a : 90 02 __ BCC $196e ; (divmod + 21)
196c : e5 23 __ SBC WORK + 0 
196e : 26 3b __ ROL ACCU + 0 
1970 : 2a __ __ ROL
1971 : c5 23 __ CMP WORK + 0 
1973 : 90 02 __ BCC $1977 ; (divmod + 30)
1975 : e5 23 __ SBC WORK + 0 
1977 : 26 3b __ ROL ACCU + 0 
1979 : ca __ __ DEX
197a : d0 eb __ BNE $1967 ; (divmod + 14)
197c : 85 25 __ STA WORK + 2 
197e : 60 __ __ RTS
197f : a5 3b __ LDA ACCU + 0 
1981 : 85 25 __ STA WORK + 2 
1983 : a5 3c __ LDA ACCU + 1 
1985 : 85 26 __ STA WORK + 3 
1987 : a9 00 __ LDA #$00
1989 : 85 3b __ STA ACCU + 0 
198b : 85 3c __ STA ACCU + 1 
198d : 60 __ __ RTS
198e : a5 24 __ LDA WORK + 1 
1990 : d0 1f __ BNE $19b1 ; (divmod + 88)
1992 : a5 23 __ LDA WORK + 0 
1994 : 30 1b __ BMI $19b1 ; (divmod + 88)
1996 : a9 00 __ LDA #$00
1998 : 85 26 __ STA WORK + 3 
199a : a2 10 __ LDX #$10
199c : 06 3b __ ASL ACCU + 0 
199e : 26 3c __ ROL ACCU + 1 
19a0 : 2a __ __ ROL
19a1 : c5 23 __ CMP WORK + 0 
19a3 : 90 02 __ BCC $19a7 ; (divmod + 78)
19a5 : e5 23 __ SBC WORK + 0 
19a7 : 26 3b __ ROL ACCU + 0 
19a9 : 26 3c __ ROL ACCU + 1 
19ab : ca __ __ DEX
19ac : d0 f2 __ BNE $19a0 ; (divmod + 71)
19ae : 85 25 __ STA WORK + 2 
19b0 : 60 __ __ RTS
19b1 : a9 00 __ LDA #$00
19b3 : 85 25 __ STA WORK + 2 
19b5 : 85 26 __ STA WORK + 3 
19b7 : 84 22 __ STY $22 
19b9 : a0 10 __ LDY #$10
19bb : 18 __ __ CLC
19bc : 26 3b __ ROL ACCU + 0 
19be : 26 3c __ ROL ACCU + 1 
19c0 : 26 25 __ ROL WORK + 2 
19c2 : 26 26 __ ROL WORK + 3 
19c4 : 38 __ __ SEC
19c5 : a5 25 __ LDA WORK + 2 
19c7 : e5 23 __ SBC WORK + 0 
19c9 : aa __ __ TAX
19ca : a5 26 __ LDA WORK + 3 
19cc : e5 24 __ SBC WORK + 1 
19ce : 90 04 __ BCC $19d4 ; (divmod + 123)
19d0 : 86 25 __ STX WORK + 2 
19d2 : 85 26 __ STA WORK + 3 
19d4 : 88 __ __ DEY
19d5 : d0 e5 __ BNE $19bc ; (divmod + 99)
19d7 : 26 3b __ ROL ACCU + 0 
19d9 : 26 3c __ ROL ACCU + 1 
19db : a4 22 __ LDY $22 
19dd : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
19de : 24 3c __ BIT ACCU + 1 
19e0 : 10 10 __ BPL $19f2 ; (mods16 + 20)
19e2 : 20 3d 19 JSR $193d ; (negaccu + 0)
19e5 : 24 24 __ BIT WORK + 1 
19e7 : 10 03 __ BPL $19ec ; (mods16 + 14)
19e9 : 20 4b 19 JSR $194b ; (negtmp + 0)
19ec : 20 59 19 JSR $1959 ; (divmod + 0)
19ef : 4c fd 19 JMP $19fd ; (negtmpb + 0)
19f2 : 24 24 __ BIT WORK + 1 
19f4 : 10 03 __ BPL $19f9 ; (mods16 + 27)
19f6 : 20 4b 19 JSR $194b ; (negtmp + 0)
19f9 : 4c 59 19 JMP $1959 ; (divmod + 0)
19fc : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
19fd : 38 __ __ SEC
19fe : a9 00 __ LDA #$00
1a00 : e5 25 __ SBC WORK + 2 
1a02 : 85 25 __ STA WORK + 2 
1a04 : a9 00 __ LDA #$00
1a06 : e5 26 __ SBC WORK + 3 
1a08 : 85 26 __ STA WORK + 3 
1a0a : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
1a0b : 20 9b 16 JSR $169b ; (freg + 36)
1a0e : a5 27 __ LDA WORK + 4 
1a10 : c9 7f __ CMP #$7f
1a12 : b0 07 __ BCS $1a1b ; (f32_to_i16 + 16)
1a14 : a9 00 __ LDA #$00
1a16 : 85 3b __ STA ACCU + 0 
1a18 : 85 3c __ STA ACCU + 1 
1a1a : 60 __ __ RTS
1a1b : 38 __ __ SEC
1a1c : e9 8e __ SBC #$8e
1a1e : 90 16 __ BCC $1a36 ; (f32_to_i16 + 43)
1a20 : 24 3e __ BIT ACCU + 3 
1a22 : 30 09 __ BMI $1a2d ; (f32_to_i16 + 34)
1a24 : a9 ff __ LDA #$ff
1a26 : 85 3b __ STA ACCU + 0 
1a28 : a9 7f __ LDA #$7f
1a2a : 85 3c __ STA ACCU + 1 
1a2c : 60 __ __ RTS
1a2d : a9 00 __ LDA #$00
1a2f : 85 3b __ STA ACCU + 0 
1a31 : a9 80 __ LDA #$80
1a33 : 85 3c __ STA ACCU + 1 
1a35 : 60 __ __ RTS
1a36 : aa __ __ TAX
1a37 : 46 3d __ LSR ACCU + 2 
1a39 : 66 3c __ ROR ACCU + 1 
1a3b : e8 __ __ INX
1a3c : d0 f9 __ BNE $1a37 ; (f32_to_i16 + 44)
1a3e : 24 3e __ BIT ACCU + 3 
1a40 : 10 0e __ BPL $1a50 ; (f32_to_i16 + 69)
1a42 : 38 __ __ SEC
1a43 : a9 00 __ LDA #$00
1a45 : e5 3c __ SBC ACCU + 1 
1a47 : 85 3b __ STA ACCU + 0 
1a49 : a9 00 __ LDA #$00
1a4b : e5 3d __ SBC ACCU + 2 
1a4d : 85 3c __ STA ACCU + 1 
1a4f : 60 __ __ RTS
1a50 : a5 3c __ LDA ACCU + 1 
1a52 : 85 3b __ STA ACCU + 0 
1a54 : a5 3d __ LDA ACCU + 2 
1a56 : 85 3c __ STA ACCU + 1 
1a58 : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
1a59 : 24 3c __ BIT ACCU + 1 
1a5b : 30 03 __ BMI $1a60 ; (sint16_to_float + 7)
1a5d : 4c 77 1a JMP $1a77 ; (uint16_to_float + 0)
1a60 : 38 __ __ SEC
1a61 : a9 00 __ LDA #$00
1a63 : e5 3b __ SBC ACCU + 0 
1a65 : 85 3b __ STA ACCU + 0 
1a67 : a9 00 __ LDA #$00
1a69 : e5 3c __ SBC ACCU + 1 
1a6b : 85 3c __ STA ACCU + 1 
1a6d : 20 77 1a JSR $1a77 ; (uint16_to_float + 0)
1a70 : a5 3e __ LDA ACCU + 3 
1a72 : 09 80 __ ORA #$80
1a74 : 85 3e __ STA ACCU + 3 
1a76 : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
1a77 : a5 3b __ LDA ACCU + 0 
1a79 : 05 3c __ ORA ACCU + 1 
1a7b : d0 05 __ BNE $1a82 ; (uint16_to_float + 11)
1a7d : 85 3d __ STA ACCU + 2 
1a7f : 85 3e __ STA ACCU + 3 
1a81 : 60 __ __ RTS
1a82 : a2 8e __ LDX #$8e
1a84 : a5 3c __ LDA ACCU + 1 
1a86 : 30 06 __ BMI $1a8e ; (uint16_to_float + 23)
1a88 : ca __ __ DEX
1a89 : 06 3b __ ASL ACCU + 0 
1a8b : 2a __ __ ROL
1a8c : 10 fa __ BPL $1a88 ; (uint16_to_float + 17)
1a8e : 29 7f __ AND #$7f
1a90 : 85 3d __ STA ACCU + 2 
1a92 : a5 3b __ LDA ACCU + 0 
1a94 : 85 3c __ STA ACCU + 1 
1a96 : 8a __ __ TXA
1a97 : 4a __ __ LSR
1a98 : 85 3e __ STA ACCU + 3 
1a9a : a9 00 __ LDA #$00
1a9c : 85 3b __ STA ACCU + 0 
1a9e : 6a __ __ ROR
1a9f : 05 3d __ ORA ACCU + 2 
1aa1 : 85 3d __ STA ACCU + 2 
1aa3 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
1aa4 : 84 22 __ STY $22 
1aa6 : a0 20 __ LDY #$20
1aa8 : a9 00 __ LDA #$00
1aaa : 85 27 __ STA WORK + 4 
1aac : 85 28 __ STA WORK + 5 
1aae : 85 29 __ STA WORK + 6 
1ab0 : 85 2a __ STA WORK + 7 
1ab2 : a5 25 __ LDA WORK + 2 
1ab4 : 05 26 __ ORA WORK + 3 
1ab6 : d0 78 __ BNE $1b30 ; (divmod32 + 140)
1ab8 : a5 24 __ LDA WORK + 1 
1aba : d0 27 __ BNE $1ae3 ; (divmod32 + 63)
1abc : 18 __ __ CLC
1abd : 26 3b __ ROL ACCU + 0 
1abf : 26 3c __ ROL ACCU + 1 
1ac1 : 26 3d __ ROL ACCU + 2 
1ac3 : 26 3e __ ROL ACCU + 3 
1ac5 : 2a __ __ ROL
1ac6 : 90 05 __ BCC $1acd ; (divmod32 + 41)
1ac8 : e5 23 __ SBC WORK + 0 
1aca : 38 __ __ SEC
1acb : b0 06 __ BCS $1ad3 ; (divmod32 + 47)
1acd : c5 23 __ CMP WORK + 0 
1acf : 90 02 __ BCC $1ad3 ; (divmod32 + 47)
1ad1 : e5 23 __ SBC WORK + 0 
1ad3 : 88 __ __ DEY
1ad4 : d0 e7 __ BNE $1abd ; (divmod32 + 25)
1ad6 : 85 27 __ STA WORK + 4 
1ad8 : 26 3b __ ROL ACCU + 0 
1ada : 26 3c __ ROL ACCU + 1 
1adc : 26 3d __ ROL ACCU + 2 
1ade : 26 3e __ ROL ACCU + 3 
1ae0 : a4 22 __ LDY $22 
1ae2 : 60 __ __ RTS
1ae3 : a5 3e __ LDA ACCU + 3 
1ae5 : d0 10 __ BNE $1af7 ; (divmod32 + 83)
1ae7 : a6 3d __ LDX ACCU + 2 
1ae9 : 86 3e __ STX ACCU + 3 
1aeb : a6 3c __ LDX ACCU + 1 
1aed : 86 3d __ STX ACCU + 2 
1aef : a6 3b __ LDX ACCU + 0 
1af1 : 86 3c __ STX ACCU + 1 
1af3 : 85 3b __ STA ACCU + 0 
1af5 : a0 18 __ LDY #$18
1af7 : 18 __ __ CLC
1af8 : 26 3b __ ROL ACCU + 0 
1afa : 26 3c __ ROL ACCU + 1 
1afc : 26 3d __ ROL ACCU + 2 
1afe : 26 3e __ ROL ACCU + 3 
1b00 : 26 27 __ ROL WORK + 4 
1b02 : 26 28 __ ROL WORK + 5 
1b04 : 90 0c __ BCC $1b12 ; (divmod32 + 110)
1b06 : a5 27 __ LDA WORK + 4 
1b08 : e5 23 __ SBC WORK + 0 
1b0a : aa __ __ TAX
1b0b : a5 28 __ LDA WORK + 5 
1b0d : e5 24 __ SBC WORK + 1 
1b0f : 38 __ __ SEC
1b10 : b0 0c __ BCS $1b1e ; (divmod32 + 122)
1b12 : 38 __ __ SEC
1b13 : a5 27 __ LDA WORK + 4 
1b15 : e5 23 __ SBC WORK + 0 
1b17 : aa __ __ TAX
1b18 : a5 28 __ LDA WORK + 5 
1b1a : e5 24 __ SBC WORK + 1 
1b1c : 90 04 __ BCC $1b22 ; (divmod32 + 126)
1b1e : 86 27 __ STX WORK + 4 
1b20 : 85 28 __ STA WORK + 5 
1b22 : 88 __ __ DEY
1b23 : d0 d3 __ BNE $1af8 ; (divmod32 + 84)
1b25 : 26 3b __ ROL ACCU + 0 
1b27 : 26 3c __ ROL ACCU + 1 
1b29 : 26 3d __ ROL ACCU + 2 
1b2b : 26 3e __ ROL ACCU + 3 
1b2d : a4 22 __ LDY $22 
1b2f : 60 __ __ RTS
1b30 : a0 10 __ LDY #$10
1b32 : a5 3e __ LDA ACCU + 3 
1b34 : 85 28 __ STA WORK + 5 
1b36 : a5 3d __ LDA ACCU + 2 
1b38 : 85 27 __ STA WORK + 4 
1b3a : a9 00 __ LDA #$00
1b3c : 85 3d __ STA ACCU + 2 
1b3e : 85 3e __ STA ACCU + 3 
1b40 : 18 __ __ CLC
1b41 : 26 3b __ ROL ACCU + 0 
1b43 : 26 3c __ ROL ACCU + 1 
1b45 : 26 27 __ ROL WORK + 4 
1b47 : 26 28 __ ROL WORK + 5 
1b49 : 26 29 __ ROL WORK + 6 
1b4b : 26 2a __ ROL WORK + 7 
1b4d : a5 27 __ LDA WORK + 4 
1b4f : c5 23 __ CMP WORK + 0 
1b51 : a5 28 __ LDA WORK + 5 
1b53 : e5 24 __ SBC WORK + 1 
1b55 : a5 29 __ LDA WORK + 6 
1b57 : e5 25 __ SBC WORK + 2 
1b59 : aa __ __ TAX
1b5a : a5 2a __ LDA WORK + 7 
1b5c : e5 26 __ SBC WORK + 3 
1b5e : 90 11 __ BCC $1b71 ; (divmod32 + 205)
1b60 : 86 29 __ STX WORK + 6 
1b62 : 85 2a __ STA WORK + 7 
1b64 : a5 27 __ LDA WORK + 4 
1b66 : e5 23 __ SBC WORK + 0 
1b68 : 85 27 __ STA WORK + 4 
1b6a : a5 28 __ LDA WORK + 5 
1b6c : e5 24 __ SBC WORK + 1 
1b6e : 85 28 __ STA WORK + 5 
1b70 : 38 __ __ SEC
1b71 : 88 __ __ DEY
1b72 : d0 cd __ BNE $1b41 ; (divmod32 + 157)
1b74 : 26 3b __ ROL ACCU + 0 
1b76 : 26 3c __ ROL ACCU + 1 
1b78 : a4 22 __ LDY $22 
1b7a : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
1b7b : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
1b7c : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
fround5:
1b7d : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
1b8d : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
