;--------------------------------------------------------
; File Created by C51
; Version 1.0.0 #1170 (Feb 16 2022) (MSVC)
; This file was generated Wed Feb 25 12:33:17 2026
;--------------------------------------------------------
$name Capacitance_Measure_EFM8
$optc51 --model-small
	R_DSEG    segment data
	R_CSEG    segment code
	R_BSEG    segment bit
	R_XSEG    segment xdata
	R_PSEG    segment xdata
	R_ISEG    segment idata
	R_OSEG    segment data overlay
	BIT_BANK  segment data overlay
	R_HOME    segment code
	R_GSINIT  segment code
	R_IXSEG   segment xdata
	R_CONST   segment code
	R_XINIT   segment code
	R_DINIT   segment code

;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	public _main
	public _getsn
	public _getCapacitor
	public _LCDprint
	public _LCD_4BIT
	public _WriteCommand
	public _WriteData
	public _LCD_byte
	public _LCD_pulse
	public _TIMER0_Init
	public _waitms
	public _Timer3us
	public __c51_external_startup
	public _LCDprint_PARM_3
	public _getsn_PARM_2
	public _LCDprint_PARM_2
	public _overflow_count
;--------------------------------------------------------
; Special Function Registers
;--------------------------------------------------------
_ACC            DATA 0xe0
_ADC0ASAH       DATA 0xb6
_ADC0ASAL       DATA 0xb5
_ADC0ASCF       DATA 0xa1
_ADC0ASCT       DATA 0xc7
_ADC0CF0        DATA 0xbc
_ADC0CF1        DATA 0xb9
_ADC0CF2        DATA 0xdf
_ADC0CN0        DATA 0xe8
_ADC0CN1        DATA 0xb2
_ADC0CN2        DATA 0xb3
_ADC0GTH        DATA 0xc4
_ADC0GTL        DATA 0xc3
_ADC0H          DATA 0xbe
_ADC0L          DATA 0xbd
_ADC0LTH        DATA 0xc6
_ADC0LTL        DATA 0xc5
_ADC0MX         DATA 0xbb
_B              DATA 0xf0
_CKCON0         DATA 0x8e
_CKCON1         DATA 0xa6
_CLEN0          DATA 0xc6
_CLIE0          DATA 0xc7
_CLIF0          DATA 0xe8
_CLKSEL         DATA 0xa9
_CLOUT0         DATA 0xd1
_CLU0CF         DATA 0xb1
_CLU0FN         DATA 0xaf
_CLU0MX         DATA 0x84
_CLU1CF         DATA 0xb3
_CLU1FN         DATA 0xb2
_CLU1MX         DATA 0x85
_CLU2CF         DATA 0xb6
_CLU2FN         DATA 0xb5
_CLU2MX         DATA 0x91
_CLU3CF         DATA 0xbf
_CLU3FN         DATA 0xbe
_CLU3MX         DATA 0xae
_CMP0CN0        DATA 0x9b
_CMP0CN1        DATA 0x99
_CMP0MD         DATA 0x9d
_CMP0MX         DATA 0x9f
_CMP1CN0        DATA 0xbf
_CMP1CN1        DATA 0xac
_CMP1MD         DATA 0xab
_CMP1MX         DATA 0xaa
_CRC0CN0        DATA 0xce
_CRC0CN1        DATA 0x86
_CRC0CNT        DATA 0xd3
_CRC0DAT        DATA 0xcb
_CRC0FLIP       DATA 0xcf
_CRC0IN         DATA 0xca
_CRC0ST         DATA 0xd2
_DAC0CF0        DATA 0x91
_DAC0CF1        DATA 0x92
_DAC0H          DATA 0x85
_DAC0L          DATA 0x84
_DAC1CF0        DATA 0x93
_DAC1CF1        DATA 0x94
_DAC1H          DATA 0x8a
_DAC1L          DATA 0x89
_DAC2CF0        DATA 0x95
_DAC2CF1        DATA 0x96
_DAC2H          DATA 0x8c
_DAC2L          DATA 0x8b
_DAC3CF0        DATA 0x9a
_DAC3CF1        DATA 0x9c
_DAC3H          DATA 0x8e
_DAC3L          DATA 0x8d
_DACGCF0        DATA 0x88
_DACGCF1        DATA 0x98
_DACGCF2        DATA 0xa2
_DERIVID        DATA 0xad
_DEVICEID       DATA 0xb5
_DPH            DATA 0x83
_DPL            DATA 0x82
_EIE1           DATA 0xe6
_EIE2           DATA 0xf3
_EIP1           DATA 0xbb
_EIP1H          DATA 0xee
_EIP2           DATA 0xed
_EIP2H          DATA 0xf6
_EMI0CN         DATA 0xe7
_FLKEY          DATA 0xb7
_HFO0CAL        DATA 0xc7
_HFO1CAL        DATA 0xd6
_HFOCN          DATA 0xef
_I2C0ADM        DATA 0xff
_I2C0CN0        DATA 0xba
_I2C0DIN        DATA 0xbc
_I2C0DOUT       DATA 0xbb
_I2C0FCN0       DATA 0xad
_I2C0FCN1       DATA 0xab
_I2C0FCT        DATA 0xf5
_I2C0SLAD       DATA 0xbd
_I2C0STAT       DATA 0xb9
_IE             DATA 0xa8
_IP             DATA 0xb8
_IPH            DATA 0xf2
_IT01CF         DATA 0xe4
_LFO0CN         DATA 0xb1
_P0             DATA 0x80
_P0MASK         DATA 0xfe
_P0MAT          DATA 0xfd
_P0MDIN         DATA 0xf1
_P0MDOUT        DATA 0xa4
_P0SKIP         DATA 0xd4
_P1             DATA 0x90
_P1MASK         DATA 0xee
_P1MAT          DATA 0xed
_P1MDIN         DATA 0xf2
_P1MDOUT        DATA 0xa5
_P1SKIP         DATA 0xd5
_P2             DATA 0xa0
_P2MASK         DATA 0xfc
_P2MAT          DATA 0xfb
_P2MDIN         DATA 0xf3
_P2MDOUT        DATA 0xa6
_P2SKIP         DATA 0xcc
_P3             DATA 0xb0
_P3MDIN         DATA 0xf4
_P3MDOUT        DATA 0x9c
_PCA0CENT       DATA 0x9e
_PCA0CLR        DATA 0x9c
_PCA0CN0        DATA 0xd8
_PCA0CPH0       DATA 0xfc
_PCA0CPH1       DATA 0xea
_PCA0CPH2       DATA 0xec
_PCA0CPH3       DATA 0xf5
_PCA0CPH4       DATA 0x85
_PCA0CPH5       DATA 0xde
_PCA0CPL0       DATA 0xfb
_PCA0CPL1       DATA 0xe9
_PCA0CPL2       DATA 0xeb
_PCA0CPL3       DATA 0xf4
_PCA0CPL4       DATA 0x84
_PCA0CPL5       DATA 0xdd
_PCA0CPM0       DATA 0xda
_PCA0CPM1       DATA 0xdb
_PCA0CPM2       DATA 0xdc
_PCA0CPM3       DATA 0xae
_PCA0CPM4       DATA 0xaf
_PCA0CPM5       DATA 0xcc
_PCA0H          DATA 0xfa
_PCA0L          DATA 0xf9
_PCA0MD         DATA 0xd9
_PCA0POL        DATA 0x96
_PCA0PWM        DATA 0xf7
_PCON0          DATA 0x87
_PCON1          DATA 0xcd
_PFE0CN         DATA 0xc1
_PRTDRV         DATA 0xf6
_PSCTL          DATA 0x8f
_PSTAT0         DATA 0xaa
_PSW            DATA 0xd0
_REF0CN         DATA 0xd1
_REG0CN         DATA 0xc9
_REVID          DATA 0xb6
_RSTSRC         DATA 0xef
_SBCON1         DATA 0x94
_SBRLH1         DATA 0x96
_SBRLL1         DATA 0x95
_SBUF           DATA 0x99
_SBUF0          DATA 0x99
_SBUF1          DATA 0x92
_SCON           DATA 0x98
_SCON0          DATA 0x98
_SCON1          DATA 0xc8
_SFRPAGE        DATA 0xa7
_SFRPGCN        DATA 0xbc
_SFRSTACK       DATA 0xd7
_SMB0ADM        DATA 0xd6
_SMB0ADR        DATA 0xd7
_SMB0CF         DATA 0xc1
_SMB0CN0        DATA 0xc0
_SMB0DAT        DATA 0xc2
_SMB0FCN0       DATA 0xc3
_SMB0FCN1       DATA 0xc4
_SMB0FCT        DATA 0xef
_SMB0RXLN       DATA 0xc5
_SMB0TC         DATA 0xac
_SMOD1          DATA 0x93
_SP             DATA 0x81
_SPI0CFG        DATA 0xa1
_SPI0CKR        DATA 0xa2
_SPI0CN0        DATA 0xf8
_SPI0DAT        DATA 0xa3
_SPI0FCN0       DATA 0x9a
_SPI0FCN1       DATA 0x9b
_SPI0FCT        DATA 0xf7
_SPI0PCF        DATA 0xdf
_TCON           DATA 0x88
_TH0            DATA 0x8c
_TH1            DATA 0x8d
_TL0            DATA 0x8a
_TL1            DATA 0x8b
_TMOD           DATA 0x89
_TMR2CN0        DATA 0xc8
_TMR2CN1        DATA 0xfd
_TMR2H          DATA 0xcf
_TMR2L          DATA 0xce
_TMR2RLH        DATA 0xcb
_TMR2RLL        DATA 0xca
_TMR3CN0        DATA 0x91
_TMR3CN1        DATA 0xfe
_TMR3H          DATA 0x95
_TMR3L          DATA 0x94
_TMR3RLH        DATA 0x93
_TMR3RLL        DATA 0x92
_TMR4CN0        DATA 0x98
_TMR4CN1        DATA 0xff
_TMR4H          DATA 0xa5
_TMR4L          DATA 0xa4
_TMR4RLH        DATA 0xa3
_TMR4RLL        DATA 0xa2
_TMR5CN0        DATA 0xc0
_TMR5CN1        DATA 0xf1
_TMR5H          DATA 0xd5
_TMR5L          DATA 0xd4
_TMR5RLH        DATA 0xd3
_TMR5RLL        DATA 0xd2
_UART0PCF       DATA 0xd9
_UART1FCN0      DATA 0x9d
_UART1FCN1      DATA 0xd8
_UART1FCT       DATA 0xfa
_UART1LIN       DATA 0x9e
_UART1PCF       DATA 0xda
_VDM0CN         DATA 0xff
_WDTCN          DATA 0x97
_XBR0           DATA 0xe1
_XBR1           DATA 0xe2
_XBR2           DATA 0xe3
_XOSC0CN        DATA 0x86
_DPTR           DATA 0x8382
_TMR2RL         DATA 0xcbca
_TMR3RL         DATA 0x9392
_TMR4RL         DATA 0xa3a2
_TMR5RL         DATA 0xd3d2
_TMR0           DATA 0x8c8a
_TMR1           DATA 0x8d8b
_TMR2           DATA 0xcfce
_TMR3           DATA 0x9594
_TMR4           DATA 0xa5a4
_TMR5           DATA 0xd5d4
_SBRL1          DATA 0x9695
_PCA0           DATA 0xfaf9
_PCA0CP0        DATA 0xfcfb
_PCA0CP1        DATA 0xeae9
_PCA0CP2        DATA 0xeceb
_PCA0CP3        DATA 0xf5f4
_PCA0CP4        DATA 0x8584
_PCA0CP5        DATA 0xdedd
_ADC0ASA        DATA 0xb6b5
_ADC0GT         DATA 0xc4c3
_ADC0           DATA 0xbebd
_ADC0LT         DATA 0xc6c5
_DAC0           DATA 0x8584
_DAC1           DATA 0x8a89
_DAC2           DATA 0x8c8b
_DAC3           DATA 0x8e8d
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
_ACC_0          BIT 0xe0
_ACC_1          BIT 0xe1
_ACC_2          BIT 0xe2
_ACC_3          BIT 0xe3
_ACC_4          BIT 0xe4
_ACC_5          BIT 0xe5
_ACC_6          BIT 0xe6
_ACC_7          BIT 0xe7
_TEMPE          BIT 0xe8
_ADGN0          BIT 0xe9
_ADGN1          BIT 0xea
_ADWINT         BIT 0xeb
_ADBUSY         BIT 0xec
_ADINT          BIT 0xed
_IPOEN          BIT 0xee
_ADEN           BIT 0xef
_B_0            BIT 0xf0
_B_1            BIT 0xf1
_B_2            BIT 0xf2
_B_3            BIT 0xf3
_B_4            BIT 0xf4
_B_5            BIT 0xf5
_B_6            BIT 0xf6
_B_7            BIT 0xf7
_C0FIF          BIT 0xe8
_C0RIF          BIT 0xe9
_C1FIF          BIT 0xea
_C1RIF          BIT 0xeb
_C2FIF          BIT 0xec
_C2RIF          BIT 0xed
_C3FIF          BIT 0xee
_C3RIF          BIT 0xef
_D1SRC0         BIT 0x88
_D1SRC1         BIT 0x89
_D1AMEN         BIT 0x8a
_D01REFSL       BIT 0x8b
_D3SRC0         BIT 0x8c
_D3SRC1         BIT 0x8d
_D3AMEN         BIT 0x8e
_D23REFSL       BIT 0x8f
_D0UDIS         BIT 0x98
_D1UDIS         BIT 0x99
_D2UDIS         BIT 0x9a
_D3UDIS         BIT 0x9b
_EX0            BIT 0xa8
_ET0            BIT 0xa9
_EX1            BIT 0xaa
_ET1            BIT 0xab
_ES0            BIT 0xac
_ET2            BIT 0xad
_ESPI0          BIT 0xae
_EA             BIT 0xaf
_PX0            BIT 0xb8
_PT0            BIT 0xb9
_PX1            BIT 0xba
_PT1            BIT 0xbb
_PS0            BIT 0xbc
_PT2            BIT 0xbd
_PSPI0          BIT 0xbe
_P0_0           BIT 0x80
_P0_1           BIT 0x81
_P0_2           BIT 0x82
_P0_3           BIT 0x83
_P0_4           BIT 0x84
_P0_5           BIT 0x85
_P0_6           BIT 0x86
_P0_7           BIT 0x87
_P1_0           BIT 0x90
_P1_1           BIT 0x91
_P1_2           BIT 0x92
_P1_3           BIT 0x93
_P1_4           BIT 0x94
_P1_5           BIT 0x95
_P1_6           BIT 0x96
_P1_7           BIT 0x97
_P2_0           BIT 0xa0
_P2_1           BIT 0xa1
_P2_2           BIT 0xa2
_P2_3           BIT 0xa3
_P2_4           BIT 0xa4
_P2_5           BIT 0xa5
_P2_6           BIT 0xa6
_P3_0           BIT 0xb0
_P3_1           BIT 0xb1
_P3_2           BIT 0xb2
_P3_3           BIT 0xb3
_P3_4           BIT 0xb4
_P3_7           BIT 0xb7
_CCF0           BIT 0xd8
_CCF1           BIT 0xd9
_CCF2           BIT 0xda
_CCF3           BIT 0xdb
_CCF4           BIT 0xdc
_CCF5           BIT 0xdd
_CR             BIT 0xde
_CF             BIT 0xdf
_PARITY         BIT 0xd0
_F1             BIT 0xd1
_OV             BIT 0xd2
_RS0            BIT 0xd3
_RS1            BIT 0xd4
_F0             BIT 0xd5
_AC             BIT 0xd6
_CY             BIT 0xd7
_RI             BIT 0x98
_TI             BIT 0x99
_RB8            BIT 0x9a
_TB8            BIT 0x9b
_REN            BIT 0x9c
_CE             BIT 0x9d
_SMODE          BIT 0x9e
_RI1            BIT 0xc8
_TI1            BIT 0xc9
_RBX1           BIT 0xca
_TBX1           BIT 0xcb
_REN1           BIT 0xcc
_PERR1          BIT 0xcd
_OVR1           BIT 0xce
_SI             BIT 0xc0
_ACK            BIT 0xc1
_ARBLOST        BIT 0xc2
_ACKRQ          BIT 0xc3
_STO            BIT 0xc4
_STA            BIT 0xc5
_TXMODE         BIT 0xc6
_MASTER         BIT 0xc7
_SPIEN          BIT 0xf8
_TXNF           BIT 0xf9
_NSSMD0         BIT 0xfa
_NSSMD1         BIT 0xfb
_RXOVRN         BIT 0xfc
_MODF           BIT 0xfd
_WCOL           BIT 0xfe
_SPIF           BIT 0xff
_IT0            BIT 0x88
_IE0            BIT 0x89
_IT1            BIT 0x8a
_IE1            BIT 0x8b
_TR0            BIT 0x8c
_TF0            BIT 0x8d
_TR1            BIT 0x8e
_TF1            BIT 0x8f
_T2XCLK0        BIT 0xc8
_T2XCLK1        BIT 0xc9
_TR2            BIT 0xca
_T2SPLIT        BIT 0xcb
_TF2CEN         BIT 0xcc
_TF2LEN         BIT 0xcd
_TF2L           BIT 0xce
_TF2H           BIT 0xcf
_T4XCLK0        BIT 0x98
_T4XCLK1        BIT 0x99
_TR4            BIT 0x9a
_T4SPLIT        BIT 0x9b
_TF4CEN         BIT 0x9c
_TF4LEN         BIT 0x9d
_TF4L           BIT 0x9e
_TF4H           BIT 0x9f
_T5XCLK0        BIT 0xc0
_T5XCLK1        BIT 0xc1
_TR5            BIT 0xc2
_T5SPLIT        BIT 0xc3
_TF5CEN         BIT 0xc4
_TF5LEN         BIT 0xc5
_TF5L           BIT 0xc6
_TF5H           BIT 0xc7
_RIE            BIT 0xd8
_RXTO0          BIT 0xd9
_RXTO1          BIT 0xda
_RFRQ           BIT 0xdb
_TIE            BIT 0xdc
_TXHOLD         BIT 0xdd
_TXNF1          BIT 0xde
_TFRQ           BIT 0xdf
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	rbank0 segment data overlay
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	rseg R_DSEG
_overflow_count:
	ds 1
_LCDprint_PARM_2:
	ds 1
_getsn_PARM_2:
	ds 2
_getsn_buff_1_73:
	ds 3
_getsn_sloc0_1_0:
	ds 2
_main_F_1_79:
	ds 4
_main_C_times_100_1_79:
	ds 4
_main_F_prev_1_79:
	ds 4
_main_counter_1_79:
	ds 2
_main_capacitor_1_79:
	ds 2
_main_K_1_79:
	ds 4
_main_buff_1_79:
	ds 12
_main_temp_1_79:
	ds 19
_main_C_unit_1_79:
	ds 1
_main_sloc0_1_0:
	ds 4
_main_sloc1_1_0:
	ds 4
_main_sloc2_1_0:
	ds 4
;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
	rseg	R_OSEG
	rseg	R_OSEG
;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	rseg R_ISEG
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	DSEG
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	rseg R_BSEG
_LCDprint_PARM_3:
	DBIT	1
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	rseg R_PSEG
;--------------------------------------------------------
; external ram data
;--------------------------------------------------------
	rseg R_XSEG
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	XSEG
;--------------------------------------------------------
; external initialized ram data
;--------------------------------------------------------
	rseg R_IXSEG
	rseg R_HOME
	rseg R_GSINIT
	rseg R_CSEG
;--------------------------------------------------------
; Reset entry point and interrupt vectors
;--------------------------------------------------------
	CSEG at 0x0000
	ljmp	_crt0
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	rseg R_HOME
	rseg R_GSINIT
	rseg R_GSINIT
;--------------------------------------------------------
; data variables initialization
;--------------------------------------------------------
	rseg R_DINIT
	; The linker places a 'ret' at the end of segment R_DINIT.
;--------------------------------------------------------
; code
;--------------------------------------------------------
	rseg R_CSEG
;------------------------------------------------------------
;Allocation info for local variables in function '_c51_external_startup'
;------------------------------------------------------------
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:30: char _c51_external_startup (void)
;	-----------------------------------------
;	 function _c51_external_startup
;	-----------------------------------------
__c51_external_startup:
	using	0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:33: SFRPAGE = 0x00;
	mov	_SFRPAGE,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:34: WDTCN = 0xDE; //First key
	mov	_WDTCN,#0xDE
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:35: WDTCN = 0xAD; //Second key
	mov	_WDTCN,#0xAD
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:37: VDM0CN |= 0x80;
	orl	_VDM0CN,#0x80
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:38: RSTSRC = 0x02;
	mov	_RSTSRC,#0x02
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:45: SFRPAGE = 0x10;
	mov	_SFRPAGE,#0x10
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:46: PFE0CN  = 0x20; // SYSCLK < 75 MHz.
	mov	_PFE0CN,#0x20
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:47: SFRPAGE = 0x00;
	mov	_SFRPAGE,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:68: CLKSEL = 0x00;
	mov	_CLKSEL,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:69: CLKSEL = 0x00;
	mov	_CLKSEL,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:70: while ((CLKSEL & 0x80) == 0);
L002001?:
	mov	a,_CLKSEL
	jnb	acc.7,L002001?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:71: CLKSEL = 0x03;
	mov	_CLKSEL,#0x03
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:72: CLKSEL = 0x03;
	mov	_CLKSEL,#0x03
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:73: while ((CLKSEL & 0x80) == 0);
L002004?:
	mov	a,_CLKSEL
	jnb	acc.7,L002004?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:78: P0MDOUT |= 0x10; // Enable UART0 TX as push-pull output
	orl	_P0MDOUT,#0x10
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:79: XBR0     = 0x01; // Enable UART0 on P0.4(TX) and P0.5(RX)                     
	mov	_XBR0,#0x01
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:80: XBR1     = 0X10; // Enable T0 on P0.0
	mov	_XBR1,#0x10
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:81: XBR2     = 0x40; // Enable crossbar and weak pull-ups
	mov	_XBR2,#0x40
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:87: SCON0 = 0x10;
	mov	_SCON0,#0x10
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:88: CKCON0 |= 0b_0000_0000 ; // Timer 1 uses the system clock divided by 12.
	mov	_CKCON0,_CKCON0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:89: TH1 = 0x100-((SYSCLK/BAUDRATE)/(2L*12L));
	mov	_TH1,#0xE6
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:90: TL1 = TH1;      // Init Timer1
	mov	_TL1,_TH1
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:91: TMOD &= ~0xf0;  // TMOD: timer 1 in 8-bit auto-reload
	anl	_TMOD,#0x0F
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:92: TMOD |=  0x20;                       
	orl	_TMOD,#0x20
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:93: TR1 = 1; // START Timer1
	setb	_TR1
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:94: TI = 1;  // Indicate TX0 ready
	setb	_TI
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:96: return 0;
	mov	dpl,#0x00
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'Timer3us'
;------------------------------------------------------------
;us                        Allocated to registers r2 
;i                         Allocated to registers r3 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:100: void Timer3us(unsigned char us)
;	-----------------------------------------
;	 function Timer3us
;	-----------------------------------------
_Timer3us:
	mov	r2,dpl
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:105: CKCON0|=0b_0100_0000;
	orl	_CKCON0,#0x40
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:107: TMR3RL = (-(SYSCLK)/1000000L); // Set Timer3 to overflow in 1us.
	mov	_TMR3RL,#0xB8
	mov	(_TMR3RL >> 8),#0xFF
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:108: TMR3 = TMR3RL;                 // Initialize Timer3 for first overflow
	mov	_TMR3,_TMR3RL
	mov	(_TMR3 >> 8),(_TMR3RL >> 8)
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:110: TMR3CN0 = 0x04;                 // Sart Timer3 and clear overflow flag
	mov	_TMR3CN0,#0x04
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:111: for (i = 0; i < us; i++)       // Count <us> overflows
	mov	r3,#0x00
L003006?:
	clr	c
	mov	a,r3
	subb	a,r2
	jnc	L003009?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:113: while (!(TMR3CN0 & 0x80));  // Wait for overflow
L003001?:
	mov	a,_TMR3CN0
	jnb	acc.7,L003001?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:114: TMR3CN0 &= ~(0x80);         // Clear overflow indicator
	anl	_TMR3CN0,#0x7F
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:115: if (TF0)
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:117: TF0=0;
	jbc	_TF0,L003019?
	sjmp	L003008?
L003019?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:118: overflow_count++;
	inc	_overflow_count
L003008?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:111: for (i = 0; i < us; i++)       // Count <us> overflows
	inc	r3
	sjmp	L003006?
L003009?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:121: TMR3CN0 = 0 ;                   // Stop Timer3 and clear overflow flag
	mov	_TMR3CN0,#0x00
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'waitms'
;------------------------------------------------------------
;ms                        Allocated to registers 
;j                         Allocated to registers r2 r3 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:124: void waitms (unsigned int ms)
;	-----------------------------------------
;	 function waitms
;	-----------------------------------------
_waitms:
	mov	r2,dpl
	mov	r3,dph
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:127: for(j=ms; j!=0; j--)
L004006?:
	cjne	r2,#0x00,L004016?
	cjne	r3,#0x00,L004016?
	ret
L004016?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:130: if(j <= 20)
	clr	c
	mov	a,#0x14
	subb	a,r2
	clr	a
	subb	a,r3
	jnc	L004005?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:132: if(CHANGE_BUTTON == 0)
	jb	_P2_2,L004005?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:133: j=20;
	mov	r2,#0x14
	mov	r3,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:134: button_end:
L004005?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:135: Timer3us(249);
	mov	dpl,#0xF9
	push	ar2
	push	ar3
	lcall	_Timer3us
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:136: Timer3us(249);
	mov	dpl,#0xF9
	lcall	_Timer3us
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:137: Timer3us(249);
	mov	dpl,#0xF9
	lcall	_Timer3us
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:138: Timer3us(250);
	mov	dpl,#0xFA
	lcall	_Timer3us
	pop	ar3
	pop	ar2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:127: for(j=ms; j!=0; j--)
	dec	r2
	cjne	r2,#0xff,L004019?
	dec	r3
L004019?:
	sjmp	L004006?
;------------------------------------------------------------
;Allocation info for local variables in function 'TIMER0_Init'
;------------------------------------------------------------
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:142: void TIMER0_Init(void)
;	-----------------------------------------
;	 function TIMER0_Init
;	-----------------------------------------
_TIMER0_Init:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:144: TMOD&=0b_1111_0000; // Set the bits of Timer/Counter 0 to zero
	anl	_TMOD,#0xF0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:145: TMOD|=0b_0000_0101; // Timer/Counter 0 used as a 16-bit counter
	orl	_TMOD,#0x05
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:146: TR0=0; // Stop Timer/Counter 0
	clr	_TR0
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'LCD_pulse'
;------------------------------------------------------------
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:149: void LCD_pulse (void)
;	-----------------------------------------
;	 function LCD_pulse
;	-----------------------------------------
_LCD_pulse:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:151: LCD_E=1;
	setb	_P2_0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:152: Timer3us(40);
	mov	dpl,#0x28
	lcall	_Timer3us
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:153: LCD_E=0;
	clr	_P2_0
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'LCD_byte'
;------------------------------------------------------------
;x                         Allocated to registers r2 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:156: void LCD_byte (unsigned char x)
;	-----------------------------------------
;	 function LCD_byte
;	-----------------------------------------
_LCD_byte:
	mov	r2,dpl
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:159: ACC=x; //Send high nible
	mov	_ACC,r2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:160: LCD_D7=ACC_7;
	mov	c,_ACC_7
	mov	_P1_0,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:161: LCD_D6=ACC_6;
	mov	c,_ACC_6
	mov	_P1_1,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:162: LCD_D5=ACC_5;
	mov	c,_ACC_5
	mov	_P1_2,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:163: LCD_D4=ACC_4;
	mov	c,_ACC_4
	mov	_P1_3,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:164: LCD_pulse();
	push	ar2
	lcall	_LCD_pulse
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:165: Timer3us(40);
	mov	dpl,#0x28
	lcall	_Timer3us
	pop	ar2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:166: ACC=x; //Send low nible
	mov	_ACC,r2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:167: LCD_D7=ACC_3;
	mov	c,_ACC_3
	mov	_P1_0,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:168: LCD_D6=ACC_2;
	mov	c,_ACC_2
	mov	_P1_1,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:169: LCD_D5=ACC_1;
	mov	c,_ACC_1
	mov	_P1_2,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:170: LCD_D4=ACC_0;
	mov	c,_ACC_0
	mov	_P1_3,c
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:171: LCD_pulse();
	ljmp	_LCD_pulse
;------------------------------------------------------------
;Allocation info for local variables in function 'WriteData'
;------------------------------------------------------------
;x                         Allocated to registers r2 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:174: void WriteData (unsigned char x)
;	-----------------------------------------
;	 function WriteData
;	-----------------------------------------
_WriteData:
	mov	r2,dpl
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:176: LCD_RS=1;
	setb	_P1_7
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:177: LCD_byte(x);
	mov	dpl,r2
	lcall	_LCD_byte
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:178: waitms(2);
	mov	dptr,#0x0002
	ljmp	_waitms
;------------------------------------------------------------
;Allocation info for local variables in function 'WriteCommand'
;------------------------------------------------------------
;x                         Allocated to registers r2 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:181: void WriteCommand (unsigned char x)
;	-----------------------------------------
;	 function WriteCommand
;	-----------------------------------------
_WriteCommand:
	mov	r2,dpl
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:183: LCD_RS=0;
	clr	_P1_7
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:184: LCD_byte(x);
	mov	dpl,r2
	lcall	_LCD_byte
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:185: waitms(5);
	mov	dptr,#0x0005
	ljmp	_waitms
;------------------------------------------------------------
;Allocation info for local variables in function 'LCD_4BIT'
;------------------------------------------------------------
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:188: void LCD_4BIT (void)
;	-----------------------------------------
;	 function LCD_4BIT
;	-----------------------------------------
_LCD_4BIT:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:190: LCD_E=0; // Resting state of LCD's enable is zero
	clr	_P2_0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:192: waitms(20);
	mov	dptr,#0x0014
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:194: WriteCommand(0x33);
	mov	dpl,#0x33
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:195: WriteCommand(0x33);
	mov	dpl,#0x33
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:196: WriteCommand(0x32); // Change to 4-bit mode
	mov	dpl,#0x32
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:199: WriteCommand(0x28);
	mov	dpl,#0x28
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:200: WriteCommand(0x0c);
	mov	dpl,#0x0C
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:201: WriteCommand(0x01); // Clear screen command (takes some time)
	mov	dpl,#0x01
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:202: waitms(20); // Wait for clear screen command to finsih.
	mov	dptr,#0x0014
	ljmp	_waitms
;------------------------------------------------------------
;Allocation info for local variables in function 'LCDprint'
;------------------------------------------------------------
;line                      Allocated with name '_LCDprint_PARM_2'
;string                    Allocated to registers r2 r3 r4 
;j                         Allocated to registers r5 r6 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:205: void LCDprint(char * string, unsigned char line, bit clear)
;	-----------------------------------------
;	 function LCDprint
;	-----------------------------------------
_LCDprint:
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:209: WriteCommand(line==2?0xc0:0x80);
	mov	a,#0x02
	cjne	a,_LCDprint_PARM_2,L011013?
	mov	r5,#0xC0
	sjmp	L011014?
L011013?:
	mov	r5,#0x80
L011014?:
	mov	dpl,r5
	push	ar2
	push	ar3
	push	ar4
	lcall	_WriteCommand
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:210: waitms(5);
	mov	dptr,#0x0005
	lcall	_waitms
	pop	ar4
	pop	ar3
	pop	ar2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:211: for(j=0; string[j]!=0; j++)	WriteData(string[j]);// Write the message
	mov	r5,#0x00
	mov	r6,#0x00
L011003?:
	mov	a,r5
	add	a,r2
	mov	r7,a
	mov	a,r6
	addc	a,r3
	mov	r0,a
	mov	ar1,r4
	mov	dpl,r7
	mov	dph,r0
	mov	b,r1
	lcall	__gptrget
	mov	r7,a
	jz	L011006?
	mov	dpl,r7
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	push	ar6
	lcall	_WriteData
	pop	ar6
	pop	ar5
	pop	ar4
	pop	ar3
	pop	ar2
	inc	r5
	cjne	r5,#0x00,L011003?
	inc	r6
	sjmp	L011003?
L011006?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:212: if(clear) for(; j<CHARS_PER_LINE; j++) WriteData(' '); // Clear the rest of the line
	jnb	_LCDprint_PARM_3,L011011?
	mov	ar2,r5
	mov	ar3,r6
L011007?:
	clr	c
	mov	a,r2
	subb	a,#0x10
	mov	a,r3
	xrl	a,#0x80
	subb	a,#0x80
	jnc	L011011?
	mov	dpl,#0x20
	push	ar2
	push	ar3
	lcall	_WriteData
	pop	ar3
	pop	ar2
	inc	r2
	cjne	r2,#0x00,L011007?
	inc	r3
	sjmp	L011007?
L011011?:
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'getCapacitor'
;------------------------------------------------------------
;C                         Allocated to registers r2 r3 r4 r5 
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:215: int getCapacitor( unsigned long C)
;	-----------------------------------------
;	 function getCapacitor
;	-----------------------------------------
_getCapacitor:
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:217: if(C < 1300 && C > 800)
	clr	c
	mov	a,r2
	subb	a,#0x14
	mov	a,r3
	subb	a,#0x05
	mov	a,r4
	subb	a,#0x00
	mov	a,r5
	subb	a,#0x00
	jnc	L012018?
	clr	c
	mov	a,#0x20
	subb	a,r2
	mov	a,#0x03
	subb	a,r3
	clr	a
	subb	a,r4
	clr	a
	subb	a,r5
	jnc	L012018?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:219: return 102;
	mov	dptr,#0x0066
	ret
L012018?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:221: else if(C < 13000 && C > 8000)
	clr	c
	mov	a,r2
	subb	a,#0xC8
	mov	a,r3
	subb	a,#0x32
	mov	a,r4
	subb	a,#0x00
	mov	a,r5
	subb	a,#0x00
	jnc	L012014?
	clr	c
	mov	a,#0x40
	subb	a,r2
	mov	a,#0x1F
	subb	a,r3
	clr	a
	subb	a,r4
	clr	a
	subb	a,r5
	jnc	L012014?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:223: return 103;
	mov	dptr,#0x0067
	ret
L012014?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:225: else if(C < 130000 && C > 80000)
	clr	c
	mov	a,r2
	subb	a,#0xD0
	mov	a,r3
	subb	a,#0xFB
	mov	a,r4
	subb	a,#0x01
	mov	a,r5
	subb	a,#0x00
	jnc	L012010?
	clr	c
	mov	a,#0x80
	subb	a,r2
	mov	a,#0x38
	subb	a,r3
	mov	a,#0x01
	subb	a,r4
	clr	a
	subb	a,r5
	jnc	L012010?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:227: return 104;
	mov	dptr,#0x0068
	ret
L012010?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:229: else if(C < 1200000 && C > 800000)
	clr	c
	mov	a,r2
	subb	a,#0x80
	mov	a,r3
	subb	a,#0x4F
	mov	a,r4
	subb	a,#0x12
	mov	a,r5
	subb	a,#0x00
	jnc	L012006?
	clr	c
	clr	a
	subb	a,r2
	mov	a,#0x35
	subb	a,r3
	mov	a,#0x0C
	subb	a,r4
	clr	a
	subb	a,r5
	jnc	L012006?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:231: return 105;
	mov	dptr,#0x0069
	ret
L012006?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:233: else if(C < 12000000 && C > 8000000)
	clr	c
	mov	a,r3
	subb	a,#0x1B
	mov	a,r4
	subb	a,#0xB7
	mov	a,r5
	subb	a,#0x00
	jnc	L012002?
	clr	c
	clr	a
	subb	a,r2
	mov	a,#0x12
	subb	a,r3
	mov	a,#0x7A
	subb	a,r4
	clr	a
	subb	a,r5
	jnc	L012002?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:235: return 106;
	mov	dptr,#0x006A
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:239: return 100;
	ret
L012002?:
	mov	dptr,#0x0064
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'getsn'
;------------------------------------------------------------
;len                       Allocated with name '_getsn_PARM_2'
;buff                      Allocated with name '_getsn_buff_1_73'
;j                         Allocated with name '_getsn_sloc0_1_0'
;c                         Allocated to registers r3 
;sloc0                     Allocated with name '_getsn_sloc0_1_0'
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:244: int getsn (char * buff, int len)
;	-----------------------------------------
;	 function getsn
;	-----------------------------------------
_getsn:
	mov	_getsn_buff_1_73,dpl
	mov	(_getsn_buff_1_73 + 1),dph
	mov	(_getsn_buff_1_73 + 2),b
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:249: for(j=0; j<(len-1); j++)
	clr	a
	mov	_getsn_sloc0_1_0,a
	mov	(_getsn_sloc0_1_0 + 1),a
	mov	a,_getsn_PARM_2
	add	a,#0xff
	mov	r7,a
	mov	a,(_getsn_PARM_2 + 1)
	addc	a,#0xff
	mov	r0,a
	mov	r1,#0x00
	mov	r2,#0x00
L013005?:
	clr	c
	mov	a,r1
	subb	a,r7
	mov	a,r2
	xrl	a,#0x80
	mov	b,r0
	xrl	b,#0x80
	subb	a,b
	jnc	L013008?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:251: c=getchar();
	push	ar2
	push	ar7
	push	ar0
	push	ar1
	lcall	_getchar
	mov	r3,dpl
	pop	ar1
	pop	ar0
	pop	ar7
	pop	ar2
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:252: if ( (c=='\n') || (c=='\r') )
	cjne	r3,#0x0A,L013015?
	sjmp	L013001?
L013015?:
	cjne	r3,#0x0D,L013002?
L013001?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:254: buff[j]=0;
	mov	a,_getsn_sloc0_1_0
	add	a,_getsn_buff_1_73
	mov	r4,a
	mov	a,(_getsn_sloc0_1_0 + 1)
	addc	a,(_getsn_buff_1_73 + 1)
	mov	r5,a
	mov	r6,(_getsn_buff_1_73 + 2)
	mov	dpl,r4
	mov	dph,r5
	mov	b,r6
	clr	a
	lcall	__gptrput
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:255: return j;
	mov	dpl,_getsn_sloc0_1_0
	mov	dph,(_getsn_sloc0_1_0 + 1)
	ret
L013002?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:259: buff[j]=c;
	mov	a,r1
	add	a,_getsn_buff_1_73
	mov	r4,a
	mov	a,r2
	addc	a,(_getsn_buff_1_73 + 1)
	mov	r5,a
	mov	r6,(_getsn_buff_1_73 + 2)
	mov	dpl,r4
	mov	dph,r5
	mov	b,r6
	mov	a,r3
	lcall	__gptrput
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:249: for(j=0; j<(len-1); j++)
	inc	r1
	cjne	r1,#0x00,L013018?
	inc	r2
L013018?:
	mov	_getsn_sloc0_1_0,r1
	mov	(_getsn_sloc0_1_0 + 1),r2
	sjmp	L013005?
L013008?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:262: buff[j]=0;
	mov	a,_getsn_sloc0_1_0
	add	a,_getsn_buff_1_73
	mov	r2,a
	mov	a,(_getsn_sloc0_1_0 + 1)
	addc	a,(_getsn_buff_1_73 + 1)
	mov	r3,a
	mov	r4,(_getsn_buff_1_73 + 2)
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	clr	a
	lcall	__gptrput
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:263: return len;
	mov	dpl,_getsn_PARM_2
	mov	dph,(_getsn_PARM_2 + 1)
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;F                         Allocated with name '_main_F_1_79'
;C                         Allocated with name '_main_sloc2_1_0'
;C_times_100               Allocated with name '_main_C_times_100_1_79'
;F_prev                    Allocated with name '_main_F_prev_1_79'
;counter                   Allocated with name '_main_counter_1_79'
;capacitor                 Allocated with name '_main_capacitor_1_79'
;K                         Allocated with name '_main_K_1_79'
;buff                      Allocated with name '_main_buff_1_79'
;temp                      Allocated with name '_main_temp_1_79'
;C_unit                    Allocated with name '_main_C_unit_1_79'
;sloc0                     Allocated with name '_main_sloc0_1_0'
;sloc1                     Allocated with name '_main_sloc1_1_0'
;sloc2                     Allocated with name '_main_sloc2_1_0'
;------------------------------------------------------------
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:266: void main (void) 
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:268: unsigned long F = 0;
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:272: int counter = 0;
	clr	a
	mov	_main_F_1_79,a
	mov	(_main_F_1_79 + 1),a
	mov	(_main_F_1_79 + 2),a
	mov	(_main_F_1_79 + 3),a
	mov	_main_counter_1_79,a
	mov	(_main_counter_1_79 + 1),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:275: double K = 1.44;
	mov	_main_K_1_79,#0xEC
	mov	(_main_K_1_79 + 1),#0x51
	mov	(_main_K_1_79 + 2),#0xB8
	mov	(_main_K_1_79 + 3),#0x3F
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:283: LCD_4BIT();
	lcall	_LCD_4BIT
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:285: LCDprint("                ", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_0
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:286: LCDprint("                ", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_0
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:288: TIMER0_Init();
	lcall	_TIMER0_Init
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:290: waitms(500); // Give PuTTY a chance to start.
	mov	dptr,#0x01F4
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:291: printf("\x1b[2J"); // Clear screen using ANSI escape sequence.
	mov	a,#__str_1
	push	acc
	mov	a,#(__str_1 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:296: __FILE__, __DATE__, __TIME__);
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:295: "Compiled: %s, %s\n\n",
	mov	a,#__str_5
	push	acc
	mov	a,#(__str_5 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#__str_4
	push	acc
	mov	a,#(__str_4 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#__str_3
	push	acc
	mov	a,#(__str_3 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#__str_2
	push	acc
	mov	a,#(__str_2 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf4
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:298: waitms(500);
	mov	dptr,#0x01F4
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:299: LCDprint("This is a...", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_6
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:300: waitms(1000);
	mov	dptr,#0x03E8
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:301: LCDprint("Capacitor Reader", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_7
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:302: waitms(2000);
	mov	dptr,#0x07D0
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:304: LCDprint("Capacitor Reader", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_7
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:305: LCDprint("                ", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_0
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:307: while(1)
L014098?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:309: TL0=0;
	mov	_TL0,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:310: TH0=0;
	mov	_TH0,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:311: overflow_count=0;
	mov	_overflow_count,#0x00
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:312: TF0=0;
	clr	_TF0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:313: TR0=1; // Start Timer/Counter 0
	setb	_TR0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:314: waitms(1000);
	mov	dptr,#0x03E8
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:315: TR0=0; // Stop Timer/Counter 0
	clr	_TR0
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:317: F_prev = F;
	mov	_main_F_prev_1_79,_main_F_1_79
	mov	(_main_F_prev_1_79 + 1),(_main_F_1_79 + 1)
	mov	(_main_F_prev_1_79 + 2),(_main_F_1_79 + 2)
	mov	(_main_F_prev_1_79 + 3),(_main_F_1_79 + 3)
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:318: F=overflow_count*0x10000L+TH0*0x100L+TL0;
	mov	r4,_overflow_count
	mov	r5,#0x00
	mov	ar7,r5
	mov	ar6,r4
	mov	r5,#0x00
	mov	r4,#0x00
	mov	r2,_TH0
	mov	r3,#0x00
	mov	r0,#0x00
	mov	ar1,r0
	mov	ar0,r3
	mov	ar3,r2
	clr	a
	add	a,r4
	mov	r4,a
	mov	a,r3
	addc	a,r5
	mov	r5,a
	mov	a,r0
	addc	a,r6
	mov	r6,a
	mov	a,r1
	addc	a,r7
	mov	r7,a
	mov	r2,_TL0
	clr	a
	mov	r3,a
	rlc	a
	subb	a,acc
	mov	r0,a
	mov	r1,a
	mov	a,r2
	add	a,r4
	mov	_main_F_1_79,a
	mov	a,r3
	addc	a,r5
	mov	(_main_F_1_79 + 1),a
	mov	a,r0
	addc	a,r6
	mov	(_main_F_1_79 + 2),a
	mov	a,r1
	addc	a,r7
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:320: C=(K)/(5.1*3*F) * 1000000000;
	mov	(_main_F_1_79 + 3),a
	mov	dpl,_main_F_1_79
	mov	dph,(_main_F_1_79 + 1)
	mov	b,(_main_F_1_79 + 2)
	lcall	___ulong2fs
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	dptr,#0xCCCD
	mov	b,#0x74
	mov	a,#0x41
	lcall	___fsmul
	mov	_main_sloc0_1_0,dpl
	mov	(_main_sloc0_1_0 + 1),dph
	mov	(_main_sloc0_1_0 + 2),b
	mov	(_main_sloc0_1_0 + 3),a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	mov	dpl,_main_K_1_79
	mov	dph,(_main_K_1_79 + 1)
	mov	b,(_main_K_1_79 + 2)
	mov	a,(_main_K_1_79 + 3)
	lcall	___fsdiv
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	dptr,#0x6B28
	mov	b,#0x6E
	mov	a,#0x4E
	lcall	___fsmul
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	mov	dpl,r6
	mov	dph,r7
	mov	b,r0
	mov	a,r1
	lcall	___fs2ulong
	mov	_main_sloc2_1_0,dpl
	mov	(_main_sloc2_1_0 + 1),dph
	mov	(_main_sloc2_1_0 + 2),b
	mov	(_main_sloc2_1_0 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:321: C_times_100=(K*100)/(5.1*3*F) * 1000000000;
	push	_main_K_1_79
	push	(_main_K_1_79 + 1)
	push	(_main_K_1_79 + 2)
	push	(_main_K_1_79 + 3)
	mov	dptr,#0x0000
	mov	b,#0xC8
	mov	a,#0x42
	lcall	___fsmul
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	mov	a,r5
	lcall	___fsdiv
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	dptr,#0x6B28
	mov	b,#0x6E
	mov	a,#0x4E
	lcall	___fsmul
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	mov	a,r5
	lcall	___fs2ulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:323: sprintf(temp, "C = %lu.%02lu pF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	_main_sloc0_1_0,dpl
	mov	(_main_sloc0_1_0 + 1),dph
	mov	(_main_sloc0_1_0 + 2),b
	mov	(_main_sloc0_1_0 + 3),a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	a,#__str_8
	push	acc
	mov	a,#(__str_8 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:324: C_unit = 'p';
	mov	_main_C_unit_1_79,#0x70
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:326: capacitor =	getCapacitor(C);
	mov	dpl,_main_sloc2_1_0
	mov	dph,(_main_sloc2_1_0 + 1)
	mov	b,(_main_sloc2_1_0 + 2)
	mov	a,(_main_sloc2_1_0 + 3)
	lcall	_getCapacitor
	mov	_main_capacitor_1_79,dpl
	mov	(_main_capacitor_1_79 + 1),dph
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:328: if(BUY_BUTTON == 0)
	jnb	_P2_5,L014140?
	ljmp	L014036?
L014140?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:330: while(BUY_BUTTON == 0){}
L014001?:
	jnb	_P2_5,L014001?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:333: buy_mode_start:
	mov	a,#0x64
	cjne	a,_main_capacitor_1_79,L014142?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014142?
	mov	a,#0x01
	sjmp	L014143?
L014142?:
	clr	a
L014143?:
	mov	r5,a
L014004?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:334: printf("\x1b[2J\x1b[H");
	push	ar5
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:336: printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
	mov	a,#__str_10
	push	acc
	mov	a,#(__str_10 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:337: printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
	mov	a,#__str_11
	push	acc
	mov	a,#(__str_11 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:338: printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
	mov	a,#__str_12
	push	acc
	mov	a,#(__str_12 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:339: printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
	mov	a,#__str_13
	push	acc
	mov	a,#(__str_13 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:340: printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
	mov	a,#__str_14
	push	acc
	mov	a,#(__str_14 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:341: printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
	mov	a,#__str_15
	push	acc
	mov	a,#(__str_15 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:342: printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
	mov	a,#__str_16
	push	acc
	mov	a,#(__str_16 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:343: printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
	mov	a,#__str_17
	push	acc
	mov	a,#(__str_17 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:345: printf("--------------------------------------------------------\n");
	mov	a,#__str_18
	push	acc
	mov	a,#(__str_18 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	pop	ar5
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:348: if(capacitor == 100)
	mov	a,r5
	jnz	L014144?
	ljmp	L014006?
L014144?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:350: printf("Capacitance = %lu.%02lu %cF \nCapacitor: NULL\n\nNo Capacitor Found. Going Back.", C_times_100/100, C_times_100%100, C_unit);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	_main_sloc0_1_0,dpl
	mov	(_main_sloc0_1_0 + 1),dph
	mov	(_main_sloc0_1_0 + 2),b
	mov	(_main_sloc0_1_0 + 3),a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	r7,dpl
	mov	r0,dph
	mov	r1,b
	mov	r2,a
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	push	ar7
	push	ar0
	push	ar1
	push	ar2
	mov	a,#__str_19
	push	acc
	mov	a,#(__str_19 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf3
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:351: LCDprint("Capacitor : NULL", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_20
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:352: LCDprint("error going back", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_21
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:353: waitms(2000);
	mov	dptr,#0x07D0
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:354: goto button_start;
	ljmp	L014036?
L014006?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:358: printf("Capacitance = %lu.%02lu %cF \nCapacitor: %d\n\nWhat do you want to: ", C_times_100/100, C_times_100%100, C_unit, capacitor);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar5
	lcall	__modulong
	mov	_main_sloc0_1_0,dpl
	mov	(_main_sloc0_1_0 + 1),dph
	mov	(_main_sloc0_1_0 + 2),b
	mov	(_main_sloc0_1_0 + 3),a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_sloc1_1_0,dpl
	mov	(_main_sloc1_1_0 + 1),dph
	mov	(_main_sloc1_1_0 + 2),b
	mov	(_main_sloc1_1_0 + 3),a
	push	_main_capacitor_1_79
	push	(_main_capacitor_1_79 + 1)
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	push	_main_sloc1_1_0
	push	(_main_sloc1_1_0 + 1)
	push	(_main_sloc1_1_0 + 2)
	push	(_main_sloc1_1_0 + 3)
	mov	a,#__str_22
	push	acc
	mov	a,#(__str_22 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf1
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:359: sprintf(temp, "Capacitor : %d", capacitor);
	push	_main_capacitor_1_79
	push	(_main_capacitor_1_79 + 1)
	mov	a,#__str_23
	push	acc
	mov	a,#(__str_23 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf8
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:360: LCDprint(temp, 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#_main_temp_1_79
	mov	b,#0x40
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:361: LCDprint("input command", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_24
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:365: getsn(buff, sizeof(buff));
	mov	_getsn_PARM_2,#0x0C
	clr	a
	mov	(_getsn_PARM_2 + 1),a
	mov	dptr,#_main_buff_1_79
	mov	b,#0x40
	lcall	_getsn
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:367: if(strcmp(buff, "buy") == 0)
	mov	_strcmp_PARM_2,#__str_25
	mov	(_strcmp_PARM_2 + 1),#(__str_25 >> 8)
	mov	(_strcmp_PARM_2 + 2),#0x80
	mov	dptr,#_main_buff_1_79
	mov	b,#0x40
	lcall	_strcmp
	mov	a,dpl
	mov	b,dph
	pop	ar5
	orl	a,b
	jz	L014145?
	ljmp	L014026?
L014145?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:369: printf("\x1b[2J\x1b[H");
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:370: printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
	mov	a,#__str_10
	push	acc
	mov	a,#(__str_10 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:371: printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
	mov	a,#__str_11
	push	acc
	mov	a,#(__str_11 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:372: printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
	mov	a,#__str_12
	push	acc
	mov	a,#(__str_12 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:373: printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
	mov	a,#__str_13
	push	acc
	mov	a,#(__str_13 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:374: printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
	mov	a,#__str_14
	push	acc
	mov	a,#(__str_14 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:375: printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
	mov	a,#__str_15
	push	acc
	mov	a,#(__str_15 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:376: printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
	mov	a,#__str_16
	push	acc
	mov	a,#(__str_16 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:377: printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
	mov	a,#__str_17
	push	acc
	mov	a,#(__str_17 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:378: printf("--------------------------------------------------------\n");
	mov	a,#__str_18
	push	acc
	mov	a,#(__str_18 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:379: printf("   BUY CAPACITOR: %d ( %lu.%02lu %cF ) HERE\n", capacitor, C_times_100/100, C_times_100%100, C_unit);
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	_main_sloc0_1_0
	push	(_main_sloc0_1_0 + 1)
	push	(_main_sloc0_1_0 + 2)
	push	(_main_sloc0_1_0 + 3)
	push	_main_sloc1_1_0
	push	(_main_sloc1_1_0 + 1)
	push	(_main_sloc1_1_0 + 2)
	push	(_main_sloc1_1_0 + 3)
	push	_main_capacitor_1_79
	push	(_main_capacitor_1_79 + 1)
	mov	a,#__str_26
	push	acc
	mov	a,#(__str_26 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf1
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:380: printf("--------------------------------------------------------\n\n");
	mov	a,#__str_27
	push	acc
	mov	a,#(__str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:381: if(capacitor == 102)
	mov	a,#0x66
	cjne	a,_main_capacitor_1_79,L014146?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014146?
	sjmp	L014147?
L014146?:
	sjmp	L014020?
L014147?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:383: printf("Link  : https://www.amazon.ca/100PCS-Ceramic-Capacitor-102-1000PF/dp/B09JWZG88Z\n\n");
	mov	a,#__str_28
	push	acc
	mov	a,#(__str_28 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:384: printf("Price Total : $6.89 for 100\n");
	mov	a,#__str_29
	push	acc
	mov	a,#(__str_29 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:385: printf("Price Per : $0.07 each\n\n");
	mov	a,#__str_30
	push	acc
	mov	a,#(__str_30 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	ljmp	L014021?
L014020?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:388: else if(capacitor == 103)
	mov	a,#0x67
	cjne	a,_main_capacitor_1_79,L014148?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014148?
	sjmp	L014149?
L014148?:
	sjmp	L014017?
L014149?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:390: printf("Link  : https://www.amazon.ca/Projects-B-0004-H15-Ceramic-Capacitor-0-01uF/dp/B07SXRLHLR/ref=sr_1_4?s=industrial&sr=1-4\n\n");
	mov	a,#__str_31
	push	acc
	mov	a,#(__str_31 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:391: printf("Price Total : $8.91 for 25\n");
	mov	a,#__str_32
	push	acc
	mov	a,#(__str_32 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:392: printf("Price Per : $0.36 each\n\n");
	mov	a,#__str_33
	push	acc
	mov	a,#(__str_33 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	ljmp	L014021?
L014017?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:394: else if(capacitor == 104)
	mov	a,#0x68
	cjne	a,_main_capacitor_1_79,L014150?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014150?
	sjmp	L014151?
L014150?:
	sjmp	L014014?
L014151?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:396: printf("Link  : https://www.amazon.ca/Uxcell-a14111100ux0177-Through-Ceramic-Capacitor/dp/B00W8TM7FW/ref=sr_1_7?s=industrial&sr=1-7\n\n");
	mov	a,#__str_34
	push	acc
	mov	a,#(__str_34 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:397: printf("Price Total : $9.99 for 50\n");
	mov	a,#__str_35
	push	acc
	mov	a,#(__str_35 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:398: printf("Price Per : $0.20 each\n\n");
	mov	a,#__str_36
	push	acc
	mov	a,#(__str_36 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	ljmp	L014021?
L014014?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:400: else if(capacitor == 105)
	mov	a,#0x69
	cjne	a,_main_capacitor_1_79,L014152?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014152?
	sjmp	L014153?
L014152?:
	sjmp	L014011?
L014153?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:402: printf("Link  : https://www.amazon.ca/uxcell%C2%AE-Aluminum-Electrolytic-Capacitor-Celsius/dp/B07JL9HJ54/ref=sr_1_8?s=industrial&sr=1-8\n\n");
	mov	a,#__str_37
	push	acc
	mov	a,#(__str_37 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:403: printf("Price Total : $8.59 for 10\n");
	mov	a,#__str_38
	push	acc
	mov	a,#(__str_38 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:404: printf("Price Per : $0.86 each\n\n");
	mov	a,#__str_39
	push	acc
	mov	a,#(__str_39 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	sjmp	L014021?
L014011?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:406: else if(capacitor == 106)
	mov	a,#0x6A
	cjne	a,_main_capacitor_1_79,L014154?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014154?
	sjmp	L014155?
L014154?:
	sjmp	L014021?
L014155?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:408: printf("Link  : https://www.amazon.ca/ALLECIN-Electrolytic-Capacitors-Aluminum-Capacitor/dp/B0CMQC2N2D/ref=sr_1_2_sspa?s=industrial&sr=1-2-spons&sp_csd=d2lkZ2V0TmFtZT1zcF9hdGY\n\n");
	mov	a,#__str_40
	push	acc
	mov	a,#(__str_40 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:409: printf("Price Total : $12.99 for 5\n");
	mov	a,#__str_41
	push	acc
	mov	a,#(__str_41 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:410: printf("Price Per : $2.60 each\n\n");
	mov	a,#__str_42
	push	acc
	mov	a,#(__str_42 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
L014021?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:413: LCDprint(buff, 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#_main_buff_1_79
	mov	b,#0x40
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:414: printf("Press button one to esc.");
	mov	a,#__str_43
	push	acc
	mov	a,#(__str_43 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	ljmp	L014027?
L014026?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:417: else if(strcmp(buff, "exit") == 0)
	mov	_strcmp_PARM_2,#__str_44
	mov	(_strcmp_PARM_2 + 1),#(__str_44 >> 8)
	mov	(_strcmp_PARM_2 + 2),#0x80
	mov	dptr,#_main_buff_1_79
	mov	b,#0x40
	push	ar5
	lcall	_strcmp
	mov	a,dpl
	mov	b,dph
	pop	ar5
	orl	a,b
	jz	L014156?
	ljmp	L014023?
L014156?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:419: printf("\x1b[2J\x1b[H");
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:420: printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
	mov	a,#__str_10
	push	acc
	mov	a,#(__str_10 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:421: printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
	mov	a,#__str_11
	push	acc
	mov	a,#(__str_11 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:422: printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
	mov	a,#__str_12
	push	acc
	mov	a,#(__str_12 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:423: printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
	mov	a,#__str_13
	push	acc
	mov	a,#(__str_13 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:424: printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
	mov	a,#__str_14
	push	acc
	mov	a,#(__str_14 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:425: printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
	mov	a,#__str_15
	push	acc
	mov	a,#(__str_15 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:426: printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
	mov	a,#__str_16
	push	acc
	mov	a,#(__str_16 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:427: printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
	mov	a,#__str_17
	push	acc
	mov	a,#(__str_17 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:428: printf("--------------------------------------------------------\n");
	mov	a,#__str_18
	push	acc
	mov	a,#(__str_18 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:429: printf("Exit command. Going back now.");
	mov	a,#__str_45
	push	acc
	mov	a,#(__str_45 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:430: LCDprint("Exiting now...", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_46
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:431: waitms(3000);
	mov	dptr,#0x0BB8
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:432: goto button_start;
	ljmp	L014036?
L014023?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:436: printf("\x1b[2J\x1b[H");
	push	ar5
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:437: printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
	mov	a,#__str_10
	push	acc
	mov	a,#(__str_10 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:438: printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
	mov	a,#__str_11
	push	acc
	mov	a,#(__str_11 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:439: printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
	mov	a,#__str_12
	push	acc
	mov	a,#(__str_12 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:440: printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
	mov	a,#__str_13
	push	acc
	mov	a,#(__str_13 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:441: printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
	mov	a,#__str_14
	push	acc
	mov	a,#(__str_14 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:442: printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
	mov	a,#__str_15
	push	acc
	mov	a,#(__str_15 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:443: printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
	mov	a,#__str_16
	push	acc
	mov	a,#(__str_16 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:444: printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
	mov	a,#__str_17
	push	acc
	mov	a,#(__str_17 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:445: printf("--------------------------------------------------------\n");
	mov	a,#__str_18
	push	acc
	mov	a,#(__str_18 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:446: printf("Not a valid command. Try again.");
	mov	a,#__str_47
	push	acc
	mov	a,#(__str_47 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:447: LCDprint("error going back", 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_21
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:448: waitms(2000);
	mov	dptr,#0x07D0
	lcall	_waitms
	pop	ar5
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:449: goto buy_mode_start;
	ljmp	L014004?
L014027?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:455: waitms(50);
	mov	dptr,#0x0032
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:456: while(BUY_BUTTON == 1)
L014028?:
	jb	_P2_5,L014028?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:460: waitms(50);
	mov	dptr,#0x0032
	lcall	_waitms
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:461: while(BUY_BUTTON == 0){}
L014031?:
	jnb	_P2_5,L014031?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:464: button_start:
L014036?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:468: if(CHANGE_BUTTON == 0)
	jnb	_P2_2,L014159?
	ljmp	L014072?
L014159?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:470: counter++;
	inc	_main_counter_1_79
	clr	a
	cjne	a,_main_counter_1_79,L014160?
	inc	(_main_counter_1_79 + 1)
L014160?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:471: while(CHANGE_BUTTON == 0){
L014060?:
	jnb	_P2_2,L014161?
	ljmp	L014072?
L014161?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:472: if(BUY_BUTTON == 0)
	jb	_P2_5,L014060?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:474: while(BUY_BUTTON == 0){}
L014037?:
	jnb	_P2_5,L014037?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:475: while(CHANGE_BUTTON == 0){}
L014040?:
	jnb	_P2_2,L014040?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:477: counter = 0;
	clr	a
	mov	_main_counter_1_79,a
	mov	(_main_counter_1_79 + 1),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:480: printf("\x1b[2J\x1b[H"); // clears terminal
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:482: printf("                      ,,                                      ,,          \n");
	mov	a,#__str_48
	push	acc
	mov	a,#(__str_48 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:483: printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
	mov	a,#__str_49
	push	acc
	mov	a,#(__str_49 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:484: printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
	mov	a,#__str_50
	push	acc
	mov	a,#(__str_50 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:485: printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
	mov	a,#__str_51
	push	acc
	mov	a,#(__str_51 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:486: printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
	mov	a,#__str_52
	push	acc
	mov	a,#(__str_52 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:487: printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
	mov	a,#__str_53
	push	acc
	mov	a,#(__str_53 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:488: printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
	mov	a,#__str_54
	push	acc
	mov	a,#(__str_54 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:489: printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");
	mov	a,#__str_55
	push	acc
	mov	a,#(__str_55 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:491: printf("--------------------------------------------------------\n\n");
	mov	a,#__str_27
	push	acc
	mov	a,#(__str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:494: printf("Press button 1 to INC and button 2 to DEC.\n", C_times_100/100, C_times_100%100, C_unit);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	_main_sloc1_1_0,dpl
	mov	(_main_sloc1_1_0 + 1),dph
	mov	(_main_sloc1_1_0 + 2),b
	mov	(_main_sloc1_1_0 + 3),a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	_main_sloc1_1_0
	push	(_main_sloc1_1_0 + 1)
	push	(_main_sloc1_1_0 + 2)
	push	(_main_sloc1_1_0 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	a,#__str_56
	push	acc
	mov	a,#(__str_56 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf3
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:496: LCDprint("Calibrating:", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_57
	mov	b,#0x80
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:498: while(1)
L014056?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:500: C=(K)/(5.1*3*F_prev) * 1000000000;
	mov	dpl,_main_F_prev_1_79
	mov	dph,(_main_F_prev_1_79 + 1)
	mov	b,(_main_F_prev_1_79 + 2)
	mov	a,(_main_F_prev_1_79 + 3)
	lcall	___ulong2fs
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	dptr,#0xCCCD
	mov	b,#0x74
	mov	a,#0x41
	lcall	___fsmul
	mov	_main_sloc1_1_0,dpl
	mov	(_main_sloc1_1_0 + 1),dph
	mov	(_main_sloc1_1_0 + 2),b
	mov	(_main_sloc1_1_0 + 3),a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	_main_sloc1_1_0
	push	(_main_sloc1_1_0 + 1)
	push	(_main_sloc1_1_0 + 2)
	push	(_main_sloc1_1_0 + 3)
	mov	dpl,_main_K_1_79
	mov	dph,(_main_K_1_79 + 1)
	mov	b,(_main_K_1_79 + 2)
	mov	a,(_main_K_1_79 + 3)
	lcall	___fsdiv
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	dptr,#0x6B28
	mov	b,#0x6E
	mov	a,#0x4E
	lcall	___fsmul
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	mov	a,r5
	lcall	___fs2ulong
	mov	_main_sloc2_1_0,dpl
	mov	(_main_sloc2_1_0 + 1),dph
	mov	(_main_sloc2_1_0 + 2),b
	mov	(_main_sloc2_1_0 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:501: C_times_100=(K*100)/(5.1*3*F_prev) * 1000000000;
	push	_main_K_1_79
	push	(_main_K_1_79 + 1)
	push	(_main_K_1_79 + 2)
	push	(_main_K_1_79 + 3)
	mov	dptr,#0x0000
	mov	b,#0xC8
	mov	a,#0x42
	lcall	___fsmul
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	_main_sloc1_1_0
	push	(_main_sloc1_1_0 + 1)
	push	(_main_sloc1_1_0 + 2)
	push	(_main_sloc1_1_0 + 3)
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	mov	a,r5
	lcall	___fsdiv
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	mov	dptr,#0x6B28
	mov	b,#0x6E
	mov	a,#0x4E
	lcall	___fsmul
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	mov	a,r5
	lcall	___fs2ulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:503: sprintf(temp, "C = %lu.%02lu pF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_8
	push	acc
	mov	a,#(__str_8 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:504: C_unit = 'p';
	mov	_main_C_unit_1_79,#0x70
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:505: LCDprint(temp, 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#_main_temp_1_79
	mov	b,#0x40
	lcall	_LCDprint
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:507: if(BUY_BUTTON == 0)
	jnb	_P2_5,L014165?
	ljmp	L014047?
L014165?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:509: while(BUY_BUTTON == 0){}
L014043?:
	jnb	_P2_5,L014043?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:510: K += 0.01;
	mov	a,#0x0A
	push	acc
	mov	a,#0xD7
	push	acc
	mov	a,#0x23
	push	acc
	mov	a,#0x3C
	push	acc
	mov	dpl,_main_K_1_79
	mov	dph,(_main_K_1_79 + 1)
	mov	b,(_main_K_1_79 + 2)
	mov	a,(_main_K_1_79 + 3)
	lcall	___fsadd
	mov	_main_K_1_79,dpl
	mov	(_main_K_1_79 + 1),dph
	mov	(_main_K_1_79 + 2),b
	mov	(_main_K_1_79 + 3),a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:511: printf("\x1b[2J\x1b[H"); // clears terminal
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:512: printf("                      ,,                                      ,,          \n");
	mov	a,#__str_48
	push	acc
	mov	a,#(__str_48 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:513: printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
	mov	a,#__str_49
	push	acc
	mov	a,#(__str_49 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:514: printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
	mov	a,#__str_50
	push	acc
	mov	a,#(__str_50 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:515: printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
	mov	a,#__str_51
	push	acc
	mov	a,#(__str_51 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:516: printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
	mov	a,#__str_52
	push	acc
	mov	a,#(__str_52 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:517: printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
	mov	a,#__str_53
	push	acc
	mov	a,#(__str_53 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:518: printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
	mov	a,#__str_54
	push	acc
	mov	a,#(__str_54 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:519: printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");
	mov	a,#__str_55
	push	acc
	mov	a,#(__str_55 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:521: printf("--------------------------------------------------------\n\n");
	mov	a,#__str_27
	push	acc
	mov	a,#(__str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:523: printf("Capacitance = %lu.%02lu %cF\n", C_times_100/100, C_times_100%100, C_unit);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	pop	ar5
	pop	ar4
	pop	ar3
	pop	ar2
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_58
	push	acc
	mov	a,#(__str_58 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf3
	mov	sp,a
L014047?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:525: if(CHANGE_BUTTON == 0)
	jnb	_P2_2,L014167?
	ljmp	L014056?
L014167?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:527: while(CHANGE_BUTTON == 0)
L014050?:
	jb	_P2_2,L014052?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:529: if(BUY_BUTTON == 0)
	jb	_P2_5,L014050?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:531: goto done_editing;
	ljmp	L014066?
L014052?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:534: printf("\x1b[2J\x1b[H"); // clears terminal
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:535: printf("                      ,,                                      ,,          \n");
	mov	a,#__str_48
	push	acc
	mov	a,#(__str_48 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:536: printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
	mov	a,#__str_49
	push	acc
	mov	a,#(__str_49 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:537: printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
	mov	a,#__str_50
	push	acc
	mov	a,#(__str_50 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:538: printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
	mov	a,#__str_51
	push	acc
	mov	a,#(__str_51 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:539: printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
	mov	a,#__str_52
	push	acc
	mov	a,#(__str_52 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:540: printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
	mov	a,#__str_53
	push	acc
	mov	a,#(__str_53 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:541: printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
	mov	a,#__str_54
	push	acc
	mov	a,#(__str_54 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:542: printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");
	mov	a,#__str_55
	push	acc
	mov	a,#(__str_55 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:544: printf("--------------------------------------------------------\n\n");
	mov	a,#__str_27
	push	acc
	mov	a,#(__str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:546: printf("Capacitance = %lu.%02lu %cF\n", C_times_100/100, C_times_100%100, C_unit);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	pop	ar5
	pop	ar4
	pop	ar3
	pop	ar2
	mov	a,#0x70
	push	acc
	clr	a
	push	acc
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_58
	push	acc
	mov	a,#(__str_58 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xf3
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:547: K -= 0.01;
	mov	a,#0x0A
	push	acc
	mov	a,#0xD7
	push	acc
	mov	a,#0x23
	push	acc
	mov	a,#0x3C
	push	acc
	mov	dpl,_main_K_1_79
	mov	dph,(_main_K_1_79 + 1)
	mov	b,(_main_K_1_79 + 2)
	mov	a,(_main_K_1_79 + 3)
	lcall	___fssub
	mov	_main_K_1_79,dpl
	mov	(_main_K_1_79 + 1),dph
	mov	(_main_K_1_79 + 2),b
	mov	(_main_K_1_79 + 3),a
	mov	a,sp
	add	a,#0xfc
	mov	sp,a
	ljmp	L014056?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:558: while(BUY_BUTTON == 0){}
L014066?:
	jnb	_P2_5,L014066?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:559: while(CHANGE_BUTTON == 0){}
L014069?:
	jnb	_P2_2,L014069?
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:561: done_editing_2:
L014072?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:563: F_prev = F_prev*10/F;
	mov	__mullong_PARM_2,_main_F_prev_1_79
	mov	(__mullong_PARM_2 + 1),(_main_F_prev_1_79 + 1)
	mov	(__mullong_PARM_2 + 2),(_main_F_prev_1_79 + 2)
	mov	(__mullong_PARM_2 + 3),(_main_F_prev_1_79 + 3)
	mov	dptr,#(0x0A&0x00ff)
	clr	a
	mov	b,a
	lcall	__mullong
	mov	__divulong_PARM_2,_main_F_1_79
	mov	(__divulong_PARM_2 + 1),(_main_F_1_79 + 1)
	mov	(__divulong_PARM_2 + 2),(_main_F_1_79 + 2)
	mov	(__divulong_PARM_2 + 3),(_main_F_1_79 + 3)
	lcall	__divulong
	mov	_main_F_prev_1_79,dpl
	mov	(_main_F_prev_1_79 + 1),dph
	mov	(_main_F_prev_1_79 + 2),b
	mov	(_main_F_prev_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:565: if(F_prev > 12 || F_prev < 8)
	clr	c
	mov	a,#0x0C
	subb	a,_main_F_prev_1_79
	clr	a
	subb	a,(_main_F_prev_1_79 + 1)
	clr	a
	subb	a,(_main_F_prev_1_79 + 2)
	clr	a
	subb	a,(_main_F_prev_1_79 + 3)
	jc	L014073?
	mov	a,_main_F_prev_1_79
	subb	a,#0x08
	mov	a,(_main_F_prev_1_79 + 1)
	subb	a,#0x00
	mov	a,(_main_F_prev_1_79 + 2)
	subb	a,#0x00
	mov	a,(_main_F_prev_1_79 + 3)
	subb	a,#0x00
	jnc	L014074?
L014073?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:566: LCDprint("Unstable check! ", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_59
	mov	b,#0x80
	lcall	_LCDprint
	sjmp	L014075?
L014074?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:568: LCDprint("Capacitor Reader", 1, 1);
	mov	_LCDprint_PARM_2,#0x01
	setb	_LCDprint_PARM_3
	mov	dptr,#__str_7
	mov	b,#0x80
	lcall	_LCDprint
L014075?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:570: if(counter == 2)
	mov	a,#0x02
	cjne	a,_main_counter_1_79,L014174?
	clr	a
	cjne	a,(_main_counter_1_79 + 1),L014174?
	sjmp	L014175?
L014174?:
	ljmp	L014078?
L014175?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:572: C_times_100=C_times_100/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:573: sprintf(temp, "C = %lu.%02lu nF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_60
	push	acc
	mov	a,#(__str_60 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:574: C_unit = 'n';
	mov	_main_C_unit_1_79,#0x6E
L014078?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:576: if(counter == 3)
	mov	a,#0x03
	cjne	a,_main_counter_1_79,L014176?
	clr	a
	cjne	a,(_main_counter_1_79 + 1),L014176?
	sjmp	L014177?
L014176?:
	ljmp	L014080?
L014177?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:578: C_times_100=C_times_100/1000000;
	mov	__divulong_PARM_2,#0x40
	mov	(__divulong_PARM_2 + 1),#0x42
	mov	(__divulong_PARM_2 + 2),#0x0F
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:579: sprintf(temp, "C = %lu.%02lu uF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_61
	push	acc
	mov	a,#(__str_61 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:580: C_unit = 'u';
	mov	_main_C_unit_1_79,#0x75
L014080?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:582: if(counter == 4)
	mov	a,#0x04
	cjne	a,_main_counter_1_79,L014178?
	clr	a
	cjne	a,(_main_counter_1_79 + 1),L014178?
	sjmp	L014179?
L014178?:
	ljmp	L014082?
L014179?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:584: C_times_100=C_times_100/1000000000;
	mov	__divulong_PARM_2,#0x00
	mov	(__divulong_PARM_2 + 1),#0xCA
	mov	(__divulong_PARM_2 + 2),#0x9A
	mov	(__divulong_PARM_2 + 3),#0x3B
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:585: sprintf(temp, "C = %lu.%02lu mF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_62
	push	acc
	mov	a,#(__str_62 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:586: C_unit = 'm';
	mov	_main_C_unit_1_79,#0x6D
L014082?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:588: if(counter == 5)
	mov	a,#0x05
	cjne	a,_main_counter_1_79,L014180?
	clr	a
	cjne	a,(_main_counter_1_79 + 1),L014180?
	sjmp	L014181?
L014180?:
	sjmp	L014084?
L014181?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:589: counter = 0;
	clr	a
	mov	_main_counter_1_79,a
	mov	(_main_counter_1_79 + 1),a
L014084?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:591: if(counter > 0)
	clr	c
	clr	a
	subb	a,_main_counter_1_79
	clr	a
	xrl	a,#0x80
	mov	b,(_main_counter_1_79 + 1)
	xrl	b,#0x80
	subb	a,b
	jnc	L014182?
	ljmp	L014093?
L014182?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:595: if(C >= 1000)
	clr	c
	mov	a,_main_sloc2_1_0
	subb	a,#0xE8
	mov	a,(_main_sloc2_1_0 + 1)
	subb	a,#0x03
	mov	a,(_main_sloc2_1_0 + 2)
	subb	a,#0x00
	mov	a,(_main_sloc2_1_0 + 3)
	subb	a,#0x00
	jnc	L014183?
	ljmp	L014088?
L014183?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:597: C_times_100=C_times_100/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:598: C=C/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_sloc2_1_0
	mov	dph,(_main_sloc2_1_0 + 1)
	mov	b,(_main_sloc2_1_0 + 2)
	mov	a,(_main_sloc2_1_0 + 3)
	lcall	__divulong
	mov	_main_sloc2_1_0,dpl
	mov	(_main_sloc2_1_0 + 1),dph
	mov	(_main_sloc2_1_0 + 2),b
	mov	(_main_sloc2_1_0 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:599: sprintf(temp, "C = %lu.%02lu nF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_60
	push	acc
	mov	a,#(__str_60 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:600: C_unit = 'n';
	mov	_main_C_unit_1_79,#0x6E
L014088?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:603: if(C >= 1000)
	clr	c
	mov	a,_main_sloc2_1_0
	subb	a,#0xE8
	mov	a,(_main_sloc2_1_0 + 1)
	subb	a,#0x03
	mov	a,(_main_sloc2_1_0 + 2)
	subb	a,#0x00
	mov	a,(_main_sloc2_1_0 + 3)
	subb	a,#0x00
	jnc	L014184?
	ljmp	L014090?
L014184?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:605: C_times_100=C_times_100/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:606: C=C/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_sloc2_1_0
	mov	dph,(_main_sloc2_1_0 + 1)
	mov	b,(_main_sloc2_1_0 + 2)
	mov	a,(_main_sloc2_1_0 + 3)
	lcall	__divulong
	mov	_main_sloc2_1_0,dpl
	mov	(_main_sloc2_1_0 + 1),dph
	mov	(_main_sloc2_1_0 + 2),b
	mov	(_main_sloc2_1_0 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:607: sprintf(temp, "C = %lu.%02lu uF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_61
	push	acc
	mov	a,#(__str_61 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:608: C_unit = 'u';
	mov	_main_C_unit_1_79,#0x75
L014090?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:611: if(C >= 1000)
	clr	c
	mov	a,_main_sloc2_1_0
	subb	a,#0xE8
	mov	a,(_main_sloc2_1_0 + 1)
	subb	a,#0x03
	mov	a,(_main_sloc2_1_0 + 2)
	subb	a,#0x00
	mov	a,(_main_sloc2_1_0 + 3)
	subb	a,#0x00
	jnc	L014185?
	ljmp	L014093?
L014185?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:613: C_times_100=C_times_100/1000;
	mov	__divulong_PARM_2,#0xE8
	mov	(__divulong_PARM_2 + 1),#0x03
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__divulong
	mov	_main_C_times_100_1_79,dpl
	mov	(_main_C_times_100_1_79 + 1),dph
	mov	(_main_C_times_100_1_79 + 2),b
	mov	(_main_C_times_100_1_79 + 3),a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:615: sprintf(temp, "C = %lu.%02lu mF", C_times_100/100, C_times_100%100);
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r2,dpl
	mov	r3,dph
	mov	r4,b
	mov	r5,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar2
	push	ar3
	push	ar4
	push	ar5
	lcall	__divulong
	mov	r6,dpl
	mov	r7,dph
	mov	r0,b
	mov	r1,a
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	mov	a,#__str_62
	push	acc
	mov	a,#(__str_62 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_main_temp_1_79
	push	acc
	mov	a,#(_main_temp_1_79 >> 8)
	push	acc
	mov	a,#0x40
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf2
	mov	sp,a
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:616: C_unit = 'm';
	mov	_main_C_unit_1_79,#0x6D
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:619: end:
L014093?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:621: printf("\x1b[2J\x1b[H"); // clears terminal
	mov	a,#__str_9
	push	acc
	mov	a,#(__str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:623: printf(" ____     ___   ____  ___        ___ ___   ___   ___      ___ \n");
	mov	a,#__str_63
	push	acc
	mov	a,#(__str_63 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:624: printf("|    \\   /  _] /    T|   \\      |   T   T /   \\ |   \\    /  _]\n");
	mov	a,#__str_64
	push	acc
	mov	a,#(__str_64 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:625: printf("|  D  ) /  [_ Y  o  ||    \\     | _   _ |Y     Y|    \\  /  [_ \n");
	mov	a,#__str_65
	push	acc
	mov	a,#(__str_65 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:626: printf("|    / Y    _]|     ||  D  Y    |  \\_/  ||  O  ||  D  YY    _]\n");
	mov	a,#__str_66
	push	acc
	mov	a,#(__str_66 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:627: printf("|    \\ |   [_ |  _  ||     |    |   |   ||     ||     ||   [_ \n");
	mov	a,#__str_67
	push	acc
	mov	a,#(__str_67 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:628: printf("|  .  Y|     T|  |  ||     |    |   |   |l     !|     ||     T\n");
	mov	a,#__str_68
	push	acc
	mov	a,#(__str_68 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:629: printf("l__j\\_jl_____jl__j__jl_____j    l___j___j \\___/ l_____jl_____j\n\n");
	mov	a,#__str_69
	push	acc
	mov	a,#(__str_69 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:631: printf("--------------------------------------------------------\n\n");
	mov	a,#__str_27
	push	acc
	mov	a,#(__str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:633: if(capacitor == 100)
	mov	a,#0x64
	cjne	a,_main_capacitor_1_79,L014186?
	clr	a
	cjne	a,(_main_capacitor_1_79 + 1),L014186?
	sjmp	L014187?
L014186?:
	ljmp	L014095?
L014187?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:634: printf("\rFrequency = %luHz \nCapacitance = %lu.%02lu %cF \nCapacitor: NULL\n", F, C_times_100/100, C_times_100%100, C_unit);
	mov	a,_main_C_unit_1_79
	mov	_main_sloc2_1_0,a
	rlc	a
	subb	a,acc
	mov	(_main_sloc2_1_0 + 1),a
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r4,dpl
	mov	r5,dph
	mov	r6,b
	mov	r7,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	lcall	__divulong
	mov	r0,dpl
	mov	r1,dph
	mov	r2,b
	mov	r3,a
	pop	ar7
	pop	ar6
	pop	ar5
	pop	ar4
	push	_main_sloc2_1_0
	push	(_main_sloc2_1_0 + 1)
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	push	ar2
	push	ar3
	push	_main_F_1_79
	push	(_main_F_1_79 + 1)
	push	(_main_F_1_79 + 2)
	push	(_main_F_1_79 + 3)
	mov	a,#__str_70
	push	acc
	mov	a,#(__str_70 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xef
	mov	sp,a
	ljmp	L014096?
L014095?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:636: printf("\rFrequency = %luHz \nCapacitance = %lu.%02lu %cF \nCapacitor: %d\n", F, C_times_100/100, C_times_100%100, C_unit, capacitor);
	mov	a,_main_C_unit_1_79
	mov	_main_sloc2_1_0,a
	rlc	a
	subb	a,acc
	mov	(_main_sloc2_1_0 + 1),a
	mov	__modulong_PARM_2,#0x64
	clr	a
	mov	(__modulong_PARM_2 + 1),a
	mov	(__modulong_PARM_2 + 2),a
	mov	(__modulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	lcall	__modulong
	mov	r4,dpl
	mov	r5,dph
	mov	r6,b
	mov	r7,a
	mov	__divulong_PARM_2,#0x64
	clr	a
	mov	(__divulong_PARM_2 + 1),a
	mov	(__divulong_PARM_2 + 2),a
	mov	(__divulong_PARM_2 + 3),a
	mov	dpl,_main_C_times_100_1_79
	mov	dph,(_main_C_times_100_1_79 + 1)
	mov	b,(_main_C_times_100_1_79 + 2)
	mov	a,(_main_C_times_100_1_79 + 3)
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	lcall	__divulong
	mov	r0,dpl
	mov	r1,dph
	mov	r2,b
	mov	r3,a
	pop	ar7
	pop	ar6
	pop	ar5
	pop	ar4
	push	_main_capacitor_1_79
	push	(_main_capacitor_1_79 + 1)
	push	_main_sloc2_1_0
	push	(_main_sloc2_1_0 + 1)
	push	ar4
	push	ar5
	push	ar6
	push	ar7
	push	ar0
	push	ar1
	push	ar2
	push	ar3
	push	_main_F_1_79
	push	(_main_F_1_79 + 1)
	push	(_main_F_1_79 + 2)
	push	(_main_F_1_79 + 3)
	mov	a,#__str_71
	push	acc
	mov	a,#(__str_71 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xed
	mov	sp,a
L014096?:
;	C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c:638: LCDprint(temp, 2, 1);
	mov	_LCDprint_PARM_2,#0x02
	setb	_LCDprint_PARM_3
	mov	dptr,#_main_temp_1_79
	mov	b,#0x40
	lcall	_LCDprint
	ljmp	L014098?
	rseg R_CSEG

	rseg R_XINIT

	rseg R_CONST
__str_0:
	db '                '
	db 0x00
__str_1:
	db 0x1B
	db '[2J'
	db 0x00
__str_2:
	db 'EFM8 Frequency measurement using Timer/Counter 0.'
	db 0x0A
	db 'File: %s'
	db 0x0A
	db 'C'
	db 'ompiled: %s, %s'
	db 0x0A
	db 0x0A
	db 0x00
__str_3:
	db 'C:'
	db 0x5C
	db 'Users'
	db 0x5C
	db 'pamel'
	db 0x5C
	db 'OneDrive'
	db 0x5C
	db 'Desktop'
	db 0x5C
	db 'School'
	db 0x5C
	db 'CrossIDE'
	db 0x5C
	db '07_Capacitor'
	db '_Reader'
	db 0x5C
	db 'Capacitance_Measure_EFM8.c'
	db 0x00
__str_4:
	db 'Feb 25 2026'
	db 0x00
__str_5:
	db '12:33:15'
	db 0x00
__str_6:
	db 'This is a...'
	db 0x00
__str_7:
	db 'Capacitor Reader'
	db 0x00
__str_8:
	db 'C = %lu.%02lu pF'
	db 0x00
__str_9:
	db 0x1B
	db '[2J'
	db 0x1B
	db '[H'
	db 0x00
__str_10:
	db ' /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$         '
	db '        /$$          '
	db 0x0A
	db 0x00
__str_11:
	db '| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$         '
	db '       | $$          '
	db 0x0A
	db 0x00
__str_12:
	db '| $$  '
	db 0x5C
	db ' $$| $$  | $$ '
	db 0x5C
	db '  $$ /$$/       | $$$$  /$$$$  /$$$$$$'
	db '   /$$$$$$$  /$$$$$$ '
	db 0x0A
	db 0x00
__str_13:
	db '| $$$$$$$ | $$  | $$  '
	db 0x5C
	db '  $$$$/        | $$ $$/$$ $$ /$$__  $'
	db '$ /$$__  $$ /$$__  $$'
	db 0x0A
	db 0x00
__str_14:
	db '| $$__  $$| $$  | $$   '
	db 0x5C
	db '  $$/         | $$  $$$| $$| $$  '
	db 0x5C
	db ' $'
	db '$| $$  | $$| $$$$$$$$'
	db 0x0A
	db 0x00
__str_15:
	db '| $$  '
	db 0x5C
	db ' $$| $$  | $$    | $$          | $$'
	db 0x5C
	db '  $ | $$| $$  | $'
	db '$| $$  | $$| $$_____/'
	db 0x0A
	db 0x00
__str_16:
	db '| $$$$$$$/|  $$$$$$/    | $$          | $$ '
	db 0x5C
	db '/  | $$|  $$$$$$'
	db '/|  $$$$$$$|  $$$$$$$'
	db 0x0A
	db 0x00
__str_17:
	db '|_______/  '
	db 0x5C
	db '______/     |__/          |__/     |__/ '
	db 0x5C
	db '______/'
	db '  '
	db 0x5C
	db '_______/ '
	db 0x5C
	db '_______/'
	db 0x0A
	db 0x0A
	db 0x00
__str_18:
	db '--------------------------------------------------------'
	db 0x0A
	db 0x00
__str_19:
	db 'Capacitance = %lu.%02lu %cF '
	db 0x0A
	db 'Capacitor: NULL'
	db 0x0A
	db 0x0A
	db 'No Capacitor F'
	db 'ound. Going Back.'
	db 0x00
__str_20:
	db 'Capacitor : NULL'
	db 0x00
__str_21:
	db 'error going back'
	db 0x00
__str_22:
	db 'Capacitance = %lu.%02lu %cF '
	db 0x0A
	db 'Capacitor: %d'
	db 0x0A
	db 0x0A
	db 'What do you want'
	db ' to: '
	db 0x00
__str_23:
	db 'Capacitor : %d'
	db 0x00
__str_24:
	db 'input command'
	db 0x00
__str_25:
	db 'buy'
	db 0x00
__str_26:
	db '   BUY CAPACITOR: %d ( %lu.%02lu %cF ) HERE'
	db 0x0A
	db 0x00
__str_27:
	db '--------------------------------------------------------'
	db 0x0A
	db 0x0A
	db 0x00
__str_28:
	db 'Link  : https://www.amazon.ca/100PCS-Ceramic-Capacitor-102-1'
	db '000PF/dp/B09JWZG88Z'
	db 0x0A
	db 0x0A
	db 0x00
__str_29:
	db 'Price Total : $6.89 for 100'
	db 0x0A
	db 0x00
__str_30:
	db 'Price Per : $0.07 each'
	db 0x0A
	db 0x0A
	db 0x00
__str_31:
	db 'Link  : https://www.amazon.ca/Projects-B-0004-H15-Ceramic-Ca'
	db 'pacitor-0-01uF/dp/B07SXRLHLR/ref=sr_1_4?s=industrial&sr=1-4'
	db 0x0A
	db 0x0A
	db 0x00
__str_32:
	db 'Price Total : $8.91 for 25'
	db 0x0A
	db 0x00
__str_33:
	db 'Price Per : $0.36 each'
	db 0x0A
	db 0x0A
	db 0x00
__str_34:
	db 'Link  : https://www.amazon.ca/Uxcell-a14111100ux0177-Through'
	db '-Ceramic-Capacitor/dp/B00W8TM7FW/ref=sr_1_7?s=industrial&sr='
	db '1-7'
	db 0x0A
	db 0x0A
	db 0x00
__str_35:
	db 'Price Total : $9.99 for 50'
	db 0x0A
	db 0x00
__str_36:
	db 'Price Per : $0.20 each'
	db 0x0A
	db 0x0A
	db 0x00
__str_37:
	db 'Link  : https://www.amazon.ca/uxcell%C2%AE-Aluminum-Electrol'
	db 'ytic-Capacitor-Celsius/dp/B07JL9HJ54/ref=sr_1_8?s=industrial'
	db '&sr=1-8'
	db 0x0A
	db 0x0A
	db 0x00
__str_38:
	db 'Price Total : $8.59 for 10'
	db 0x0A
	db 0x00
__str_39:
	db 'Price Per : $0.86 each'
	db 0x0A
	db 0x0A
	db 0x00
__str_40:
	db 'Link  : https://www.amazon.ca/ALLECIN-Electrolytic-Capacitor'
	db 's-Aluminum-Capacitor/dp/B0CMQC2N2D/ref=sr_1_2_sspa?s=industr'
	db 'ial&sr=1-2-spons&sp_csd=d2lkZ2V0TmFtZT1zcF9hdGY'
	db 0x0A
	db 0x0A
	db 0x00
__str_41:
	db 'Price Total : $12.99 for 5'
	db 0x0A
	db 0x00
__str_42:
	db 'Price Per : $2.60 each'
	db 0x0A
	db 0x0A
	db 0x00
__str_43:
	db 'Press button one to esc.'
	db 0x00
__str_44:
	db 'exit'
	db 0x00
__str_45:
	db 'Exit command. Going back now.'
	db 0x00
__str_46:
	db 'Exiting now...'
	db 0x00
__str_47:
	db 'Not a valid command. Try again.'
	db 0x00
__str_48:
	db '                      ,,                                    '
	db '  ,,          '
	db 0x0A
	db 0x00
__str_49:
	db '  .g8'
	db 0x22
	db 0x22
	db 0x22
	db 'bgd         `7MM      `7MMM.     ,MMF'
	db 0x27
	db '              '
	db '`7MM          '
	db 0x0A
	db 0x00
__str_50:
	db '.dP'
	db 0x27
	db '     `M           MM        MMMb    dPMM                '
	db '  MM          '
	db 0x0A
	db 0x00
__str_51:
	db 'dM'
	db 0x27
	db '       ` ,6'
	db 0x22
	db 'Yb.    MM        M YM   ,M MM  ,pW'
	db 0x22
	db 'Wq.    ,M'
	db 0x22
	db 0x22
	db 'bMM  .gP'
	db 0x22
	db 'Ya  '
	db 0x0A
	db 0x00
__str_52:
	db 'MM         8)   MM    MM        M  Mb  M'
	db 0x27
	db ' MM 6W'
	db 0x27
	db '   `Wb ,AP  '
	db '  MM ,M'
	db 0x27
	db '   Yb '
	db 0x0A
	db 0x00
__str_53:
	db 'MM.         ,pm9MM    MM        M  YM.P'
	db 0x27
	db '  MM 8M     M8 8MI  '
	db '  MM 8M'
	db 0x22
	db 0x22
	db 0x22
	db 0x22
	db 0x22
	db 0x22
	db ' '
	db 0x0A
	db 0x00
__str_54:
	db '`Mb.     ,'
	db 0x27
	db '8M   MM    MM        M  `YM'
	db 0x27
	db '   MM YA.   ,A9 `Mb  '
	db '  MM YM.    , '
	db 0x0A
	db 0x00
__str_55:
	db '  `'
	db 0x22
	db 'bmmmd'
	db 0x27
	db ' `Moo9^Yo..JMML.    .JML. `'
	db 0x27
	db '  .JMML.`Ybmd9'
	db 0x27
	db '   `Wbm'
	db 'd'
	db 0x22
	db 'MML.`Mbmmd'
	db 0x27
	db ' '
	db 0x0A
	db 0x0A
	db 0x00
__str_56:
	db 'Press button 1 to INC and button 2 to DEC.'
	db 0x0A
	db 0x00
__str_57:
	db 'Calibrating:'
	db 0x00
__str_58:
	db 'Capacitance = %lu.%02lu %cF'
	db 0x0A
	db 0x00
__str_59:
	db 'Unstable check! '
	db 0x00
__str_60:
	db 'C = %lu.%02lu nF'
	db 0x00
__str_61:
	db 'C = %lu.%02lu uF'
	db 0x00
__str_62:
	db 'C = %lu.%02lu mF'
	db 0x00
__str_63:
	db ' ____     ___   ____  ___        ___ ___   ___   ___      __'
	db '_ '
	db 0x0A
	db 0x00
__str_64:
	db '|    '
	db 0x5C
	db '   /  _] /    T|   '
	db 0x5C
	db '      |   T   T /   '
	db 0x5C
	db ' |   '
	db 0x5C
	db '    /  '
	db '_]'
	db 0x0A
	db 0x00
__str_65:
	db '|  D  ) /  [_ Y  o  ||    '
	db 0x5C
	db '     | _   _ |Y     Y|    '
	db 0x5C
	db '  /  ['
	db '_ '
	db 0x0A
	db 0x00
__str_66:
	db '|    / Y    _]|     ||  D  Y    |  '
	db 0x5C
	db '_/  ||  O  ||  D  YY    '
	db '_]'
	db 0x0A
	db 0x00
__str_67:
	db '|    '
	db 0x5C
	db ' |   [_ |  _  ||     |    |   |   ||     ||     ||   ['
	db '_ '
	db 0x0A
	db 0x00
__str_68:
	db '|  .  Y|     T|  |  ||     |    |   |   |l     !|     ||    '
	db ' T'
	db 0x0A
	db 0x00
__str_69:
	db 'l__j'
	db 0x5C
	db '_jl_____jl__j__jl_____j    l___j___j '
	db 0x5C
	db '___/ l_____jl____'
	db '_j'
	db 0x0A
	db 0x0A
	db 0x00
__str_70:
	db 0x0D
	db 'Frequency = %luHz '
	db 0x0A
	db 'Capacitance = %lu.%02lu %cF '
	db 0x0A
	db 'Capacitor: '
	db 'NULL'
	db 0x0A
	db 0x00
__str_71:
	db 0x0D
	db 'Frequency = %luHz '
	db 0x0A
	db 'Capacitance = %lu.%02lu %cF '
	db 0x0A
	db 'Capacitor: '
	db '%d'
	db 0x0A
	db 0x00

	CSEG

end
