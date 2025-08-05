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
080e : 8e 1a 09 STX $091a ; (spentry + 0)
0811 : a2 09 __ LDX #$09
0813 : a0 1e __ LDY #$1e
0815 : a9 00 __ LDA #$00
0817 : 85 39 __ STA IP + 0 
0819 : 86 3a __ STX IP + 1 
081b : e0 09 __ CPX #$09
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 39 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 39 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 1e __ CPY #$1e
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 fe __ LDA #$fe
083d : 85 43 __ STA SP + 0 
083f : a9 9e __ LDA #$9e
0841 : 85 44 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.l1 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA $13 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA $16 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
.l1:
0880 : 20 f3 08 JSR $08f3 ; (rand.s0 + 0)
0883 : a5 3b __ LDA ACCU + 0 
0885 : 29 01 __ AND #$01
0887 : 18 __ __ CLC
0888 : 69 cd __ ADC #$cd
088a : 20 90 08 JSR $0890 ; (putpch.s0 + 0)
088d : 4c 80 08 JMP $0880 ; (main.l1 + 0)
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
.s0:
0890 : 85 2d __ STA P0 ; (c + 0)
0892 : ad 1b 09 LDA $091b ; (giocharmap + 0)
0895 : f0 32 __ BEQ $08c9 ; (putpch.s3 + 0)
.s1:
0897 : a5 2d __ LDA P0 ; (c + 0)
0899 : c9 0a __ CMP #$0a
089b : d0 04 __ BNE $08a1 ; (putpch.s5 + 0)
.s4:
089d : a9 0d __ LDA #$0d
089f : d0 32 __ BNE $08d3 ; (putpch.s55 + 0)
.s5:
08a1 : c9 09 __ CMP #$09
08a3 : f0 36 __ BEQ $08db ; (putpch.s7 + 0)
.s8:
08a5 : ad 1b 09 LDA $091b ; (giocharmap + 0)
08a8 : c9 02 __ CMP #$02
08aa : 90 1d __ BCC $08c9 ; (putpch.s3 + 0)
.s16:
08ac : a5 2d __ LDA P0 ; (c + 0)
08ae : c9 41 __ CMP #$41
08b0 : 90 17 __ BCC $08c9 ; (putpch.s3 + 0)
.s22:
08b2 : c9 7b __ CMP #$7b
08b4 : b0 13 __ BCS $08c9 ; (putpch.s3 + 0)
.s19:
08b6 : c9 61 __ CMP #$61
08b8 : b0 04 __ BCS $08be ; (putpch.s23 + 0)
.s26:
08ba : c9 5b __ CMP #$5b
08bc : b0 0b __ BCS $08c9 ; (putpch.s3 + 0)
.s23:
08be : 49 20 __ EOR #$20
08c0 : 85 2d __ STA P0 ; (c + 0)
08c2 : ad 1b 09 LDA $091b ; (giocharmap + 0)
08c5 : c9 02 __ CMP #$02
08c7 : f0 06 __ BEQ $08cf ; (putpch.s27 + 0)
.s3:
08c9 : a5 2d __ LDA P0 ; (c + 0)
08cb : 20 d2 ff JSR $ffd2 
.s1001:
08ce : 60 __ __ RTS
.s27:
08cf : a5 2d __ LDA P0 ; (c + 0)
08d1 : 29 5f __ AND #$5f
.s55:
08d3 : 85 47 __ STA T0 + 0 
08d5 : a5 47 __ LDA T0 + 0 
08d7 : 20 d2 ff JSR $ffd2 
08da : 60 __ __ RTS
.s7:
08db : a5 d3 __ LDA $d3 
08dd : 29 03 __ AND #$03
08df : 85 47 __ STA T0 + 0 
08e1 : a9 20 __ LDA #$20
08e3 : 85 48 __ STA T1 + 0 
.l12:
08e5 : a5 48 __ LDA T1 + 0 
08e7 : 20 d2 ff JSR $ffd2 
08ea : e6 47 __ INC T0 + 0 
08ec : a5 47 __ LDA T0 + 0 
08ee : c9 04 __ CMP #$04
08f0 : 90 f3 __ BCC $08e5 ; (putpch.l12 + 0)
08f2 : 60 __ __ RTS
--------------------------------------------------------------------
rand: ; rand()->u16
.s0:
08f3 : ad 1d 09 LDA $091d ; (seed + 1)
08f6 : 4a __ __ LSR
08f7 : ad 1c 09 LDA $091c ; (seed + 0)
08fa : 6a __ __ ROR
08fb : aa __ __ TAX
08fc : a9 00 __ LDA #$00
08fe : 6a __ __ ROR
08ff : 4d 1c 09 EOR $091c ; (seed + 0)
0902 : 85 3b __ STA ACCU + 0 
0904 : 8a __ __ TXA
0905 : 4d 1d 09 EOR $091d ; (seed + 1)
0908 : 85 3c __ STA ACCU + 1 
090a : 4a __ __ LSR
090b : 45 3b __ EOR ACCU + 0 
090d : 8d 1c 09 STA $091c ; (seed + 0)
0910 : 85 3b __ STA ACCU + 0 
0912 : 45 3c __ EOR ACCU + 1 
0914 : 8d 1d 09 STA $091d ; (seed + 1)
0917 : 85 3c __ STA ACCU + 1 
.s1001:
0919 : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
091a : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
091b : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
seed:
091c : __ __ __ BYT 00 7a                                           : .z
