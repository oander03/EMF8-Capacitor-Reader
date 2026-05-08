// Using the EFM8: Measure the frequency of a signal on pin T0.
//
// By:  Owen Anderson and Matthieu Moisan
//
// The next line clears the "C51 command line options:" field when compiling with CrossIDE
//  ~C51~

#include <EFM8LB1.h>
#include <stdio.h>
#include <string.h>


#define SYSCLK      72000000L  // SYSCLK frequency in Hz
#define BAUDRATE      115200L  // Baud rate of UART in bps

#define LCD_RS P1_7
// #define LCD_RW Px_x // Not used in this code.  Connect to GND
#define LCD_E  P2_0
#define LCD_D4 P1_3
#define LCD_D5 P1_2
#define LCD_D6 P1_1
#define LCD_D7 P1_0
#define CHARS_PER_LINE 16

#define CHANGE_BUTTON P2_2
#define BUY_BUTTON P2_5

unsigned char overflow_count;

char _c51_external_startup (void)
{
	// Disable Watchdog with key sequence
	SFRPAGE = 0x00;
	WDTCN = 0xDE; //First key
	WDTCN = 0xAD; //Second key
  
	VDM0CN |= 0x80;
	RSTSRC = 0x02;

	#if (SYSCLK == 48000000L)	
		SFRPAGE = 0x10;
		PFE0CN  = 0x10; // SYSCLK < 50 MHz.
		SFRPAGE = 0x00;
	#elif (SYSCLK == 72000000L)
		SFRPAGE = 0x10;
		PFE0CN  = 0x20; // SYSCLK < 75 MHz.
		SFRPAGE = 0x00;
	#endif
	
	#if (SYSCLK == 12250000L)
		CLKSEL = 0x10;
		CLKSEL = 0x10;
		while ((CLKSEL & 0x80) == 0);
	#elif (SYSCLK == 24500000L)
		CLKSEL = 0x00;
		CLKSEL = 0x00;
		while ((CLKSEL & 0x80) == 0);
	#elif (SYSCLK == 48000000L)	
		// Before setting clock to 48 MHz, must transition to 24.5 MHz first
		CLKSEL = 0x00;
		CLKSEL = 0x00;
		while ((CLKSEL & 0x80) == 0);
		CLKSEL = 0x07;
		CLKSEL = 0x07;
		while ((CLKSEL & 0x80) == 0);
	#elif (SYSCLK == 72000000L)
		// Before setting clock to 72 MHz, must transition to 24.5 MHz first
		CLKSEL = 0x00;
		CLKSEL = 0x00;
		while ((CLKSEL & 0x80) == 0);
		CLKSEL = 0x03;
		CLKSEL = 0x03;
		while ((CLKSEL & 0x80) == 0);
	#else
		#error SYSCLK must be either 12250000L, 24500000L, 48000000L, or 72000000L
	#endif
	
	P0MDOUT |= 0x10; // Enable UART0 TX as push-pull output
	XBR0     = 0x01; // Enable UART0 on P0.4(TX) and P0.5(RX)                     
	XBR1     = 0X10; // Enable T0 on P0.0
	XBR2     = 0x40; // Enable crossbar and weak pull-ups

	#if (((SYSCLK/BAUDRATE)/(2L*12L))>0xFFL)
		#error Timer 0 reload value is incorrect because (SYSCLK/BAUDRATE)/(2L*12L) > 0xFF
	#endif
	// Configure Uart 0
	SCON0 = 0x10;
	CKCON0 |= 0b_0000_0000 ; // Timer 1 uses the system clock divided by 12.
	TH1 = 0x100-((SYSCLK/BAUDRATE)/(2L*12L));
	TL1 = TH1;      // Init Timer1
	TMOD &= ~0xf0;  // TMOD: timer 1 in 8-bit auto-reload
	TMOD |=  0x20;                       
	TR1 = 1; // START Timer1
	TI = 1;  // Indicate TX0 ready
	
	return 0;
}
 
// Uses Timer3 to delay <us> micro-seconds. 
void Timer3us(unsigned char us)
{
	unsigned char i;               // usec counter
	
	// The input for Timer 3 is selected as SYSCLK by setting T3ML (bit 6) of CKCON0:
	CKCON0|=0b_0100_0000;
	
	TMR3RL = (-(SYSCLK)/1000000L); // Set Timer3 to overflow in 1us.
	TMR3 = TMR3RL;                 // Initialize Timer3 for first overflow
	
	TMR3CN0 = 0x04;                 // Sart Timer3 and clear overflow flag
	for (i = 0; i < us; i++)       // Count <us> overflows
	{
		while (!(TMR3CN0 & 0x80));  // Wait for overflow
		TMR3CN0 &= ~(0x80);         // Clear overflow indicator
		if (TF0)
		{
		   TF0=0;
		   overflow_count++;
		}
	}
	TMR3CN0 = 0 ;                   // Stop Timer3 and clear overflow flag
}

void waitms (unsigned int ms)
{
	unsigned int j;
	for(j=ms; j!=0; j--)
	
	{
		if(j <= 20)
			goto button_end;
		if(CHANGE_BUTTON == 0)
			j=20;
		button_end:
		Timer3us(249);
		Timer3us(249);
		Timer3us(249);
		Timer3us(250);
	}
}

void TIMER0_Init(void)
{
	TMOD&=0b_1111_0000; // Set the bits of Timer/Counter 0 to zero
	TMOD|=0b_0000_0101; // Timer/Counter 0 used as a 16-bit counter
	TR0=0; // Stop Timer/Counter 0
}

void LCD_pulse (void)
{
	LCD_E=1;
	Timer3us(40);
	LCD_E=0;
}

void LCD_byte (unsigned char x)
{
	// The accumulator in the C8051Fxxx is bit addressable!
	ACC=x; //Send high nible
	LCD_D7=ACC_7;
	LCD_D6=ACC_6;
	LCD_D5=ACC_5;
	LCD_D4=ACC_4;
	LCD_pulse();
	Timer3us(40);
	ACC=x; //Send low nible
	LCD_D7=ACC_3;
	LCD_D6=ACC_2;
	LCD_D5=ACC_1;
	LCD_D4=ACC_0;
	LCD_pulse();
}

void WriteData (unsigned char x)
{
	LCD_RS=1;
	LCD_byte(x);
	waitms(2);
}

void WriteCommand (unsigned char x)
{
	LCD_RS=0;
	LCD_byte(x);
	waitms(5);
}

void LCD_4BIT (void)
{
	LCD_E=0; // Resting state of LCD's enable is zero
	// LCD_RW=0; // We are only writing to the LCD in this program
	waitms(20);
	// First make sure the LCD is in 8-bit mode and then change to 4-bit mode
	WriteCommand(0x33);
	WriteCommand(0x33);
	WriteCommand(0x32); // Change to 4-bit mode

	// Configure the LCD
	WriteCommand(0x28);
	WriteCommand(0x0c);
	WriteCommand(0x01); // Clear screen command (takes some time)
	waitms(20); // Wait for clear screen command to finsih.
}

void LCDprint(char * string, unsigned char line, bit clear)
{
	int j;

	WriteCommand(line==2?0xc0:0x80);
	waitms(5);
	for(j=0; string[j]!=0; j++)	WriteData(string[j]);// Write the message
	if(clear) for(; j<CHARS_PER_LINE; j++) WriteData(' '); // Clear the rest of the line
}

int getCapacitor( unsigned long C)
{
	if(C < 1300 && C > 800)
	{
		return 102;
	}
	else if(C < 13000 && C > 8000)
	{
		return 103;
	}
	else if(C < 130000 && C > 80000)
	{
		return 104;
	}
	else if(C < 1200000 && C > 800000)
	{
		return 105;
	}
	else if(C < 12000000 && C > 8000000)
	{
		return 106;
	}
	else
	{
		return 100;
	}
}

int getsn (char * buff, int len)
{
	int j;
	char c;
	
	for(j=0; j<(len-1); j++)
	{
		c=getchar();
		if ( (c=='\n') || (c=='\r') )
		{
			buff[j]=0;
			return j;
		}
		else
		{
			buff[j]=c;
		}
	}
	buff[j]=0;
	return len;
}

void main (void) 
{
	unsigned long F = 0;
	unsigned long C = 0;
	unsigned long C_times_100 = 0;
	unsigned long F_prev = 0;
	int counter = 0;
	int capacitor = 100;
	
	double K = 1.44;
	
	char buff[12];
	char temp[19];
	char C_unit = 'p';
	

	// Configure the LCD
	LCD_4BIT();
	
	LCDprint("                ", 1, 1);
	LCDprint("                ", 2, 1);
	
	TIMER0_Init();

	waitms(500); // Give PuTTY a chance to start.
	printf("\x1b[2J"); // Clear screen using ANSI escape sequence.

	printf ("EFM8 Frequency measurement using Timer/Counter 0.\n"
		"File: %s\n"
		"Compiled: %s, %s\n\n",
		__FILE__, __DATE__, __TIME__);
	
	waitms(500);
	LCDprint("This is a...", 1, 1);
	waitms(1000);
	LCDprint("Capacitor Reader", 2, 1);
	waitms(2000);
	
	LCDprint("Capacitor Reader", 1, 1);
	LCDprint("                ", 2, 1);
		
	while(1)
	{	
		TL0=0;
		TH0=0;
		overflow_count=0;
		TF0=0;
		TR0=1; // Start Timer/Counter 0
		waitms(1000);
		TR0=0; // Stop Timer/Counter 0
		
		F_prev = F;
		F=overflow_count*0x10000L+TH0*0x100L+TL0;
		
		C=(K)/(5.1*3*F) * 1000000000;
		C_times_100=(K*100)/(5.1*3*F) * 1000000000;
		
		sprintf(temp, "C = %lu.%02lu pF", C_times_100/100, C_times_100%100);
		C_unit = 'p';
		
		capacitor =	getCapacitor(C);
		
		if(BUY_BUTTON == 0)
		{
			while(BUY_BUTTON == 0){}
			
			
			buy_mode_start:
			printf("\x1b[2J\x1b[H");
			
		    printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
		    printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
		    printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
		    printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
		    printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
		    printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
		    printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
		    printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
		    
		    printf("--------------------------------------------------------\n");


			if(capacitor == 100)
			{
				printf("Capacitance = %lu.%02lu %cF \nCapacitor: NULL\n\nNo Capacitor Found. Going Back.", C_times_100/100, C_times_100%100, C_unit);
				LCDprint("Capacitor : NULL", 1, 1);
				LCDprint("error going back", 2, 1);
				waitms(2000);
				goto button_start;
			}
			else
			{
				printf("Capacitance = %lu.%02lu %cF \nCapacitor: %d\n\nWhat do you want to: ", C_times_100/100, C_times_100%100, C_unit, capacitor);
				sprintf(temp, "Capacitor : %d", capacitor);
				LCDprint(temp, 1, 1);
				LCDprint("input command", 2, 1);
			}
			
			
			getsn(buff, sizeof(buff));
			
			if(strcmp(buff, "buy") == 0)
			{
				printf("\x1b[2J\x1b[H");
				printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
			    printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
			    printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
			    printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
			    printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
			    printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
			    printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
			    printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
				printf("--------------------------------------------------------\n");
				printf("   BUY CAPACITOR: %d ( %lu.%02lu %cF ) HERE\n", capacitor, C_times_100/100, C_times_100%100, C_unit);
				printf("--------------------------------------------------------\n\n");
				if(capacitor == 102)
				{
					printf("Link  : https://www.amazon.ca/100PCS-Ceramic-Capacitor-102-1000PF/dp/B09JWZG88Z\n\n");
					printf("Price Total : $6.89 for 100\n");
					printf("Price Per : $0.07 each\n\n");
					
				}
				else if(capacitor == 103)
				{
					printf("Link  : https://www.amazon.ca/Projects-B-0004-H15-Ceramic-Capacitor-0-01uF/dp/B07SXRLHLR/ref=sr_1_4?s=industrial&sr=1-4\n\n");
					printf("Price Total : $8.91 for 25\n");
					printf("Price Per : $0.36 each\n\n");
				}
				else if(capacitor == 104)
				{
					printf("Link  : https://www.amazon.ca/Uxcell-a14111100ux0177-Through-Ceramic-Capacitor/dp/B00W8TM7FW/ref=sr_1_7?s=industrial&sr=1-7\n\n");
					printf("Price Total : $9.99 for 50\n");
					printf("Price Per : $0.20 each\n\n");
				}
				else if(capacitor == 105)
				{
					printf("Link  : https://www.amazon.ca/uxcell%C2%AE-Aluminum-Electrolytic-Capacitor-Celsius/dp/B07JL9HJ54/ref=sr_1_8?s=industrial&sr=1-8\n\n");
					printf("Price Total : $8.59 for 10\n");
					printf("Price Per : $0.86 each\n\n");
				}
				else if(capacitor == 106)
				{
					printf("Link  : https://www.amazon.ca/ALLECIN-Electrolytic-Capacitors-Aluminum-Capacitor/dp/B0CMQC2N2D/ref=sr_1_2_sspa?s=industrial&sr=1-2-spons&sp_csd=d2lkZ2V0TmFtZT1zcF9hdGY\n\n");
					printf("Price Total : $12.99 for 5\n");
					printf("Price Per : $2.60 each\n\n");
				}
				
				LCDprint(buff, 2, 1);
				printf("Press button one to esc.");
				
			}
			else if(strcmp(buff, "exit") == 0)
			{
				printf("\x1b[2J\x1b[H");
				printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
			    printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
			    printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
			    printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
			    printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
			    printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
			    printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
			    printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
			    printf("--------------------------------------------------------\n");
				printf("Exit command. Going back now.");
				LCDprint("Exiting now...", 2, 1);
				waitms(3000);
				goto button_start;
			}
			else
			{
				printf("\x1b[2J\x1b[H");
				printf(" /$$$$$$$  /$$   /$$ /$$     /$$       /$$      /$$                 /$$          \n");
			    printf("| $$__  $$| $$  | $$|  $$   /$$/      | $$$    /$$$                | $$          \n");
			    printf("| $$  \\ $$| $$  | $$ \\  $$ /$$/       | $$$$  /$$$$  /$$$$$$   /$$$$$$$  /$$$$$$ \n");
			    printf("| $$$$$$$ | $$  | $$  \\  $$$$/        | $$ $$/$$ $$ /$$__  $$ /$$__  $$ /$$__  $$\n");
			    printf("| $$__  $$| $$  | $$   \\  $$/         | $$  $$$| $$| $$  \\ $$| $$  | $$| $$$$$$$$\n");
			    printf("| $$  \\ $$| $$  | $$    | $$          | $$\\  $ | $$| $$  | $$| $$  | $$| $$_____/\n");
			    printf("| $$$$$$$/|  $$$$$$/    | $$          | $$ \\/  | $$|  $$$$$$/|  $$$$$$$|  $$$$$$$\n");
			    printf("|_______/  \\______/     |__/          |__/     |__/ \\______/  \\_______/ \\_______/\n\n");
			    printf("--------------------------------------------------------\n");
				printf("Not a valid command. Try again.");
				LCDprint("error going back", 2, 1);
				waitms(2000);
				goto buy_mode_start;
			}
			
			
			
			
			waitms(50);
			while(BUY_BUTTON == 1)
			{
			
			}
			waitms(50);
			while(BUY_BUTTON == 0){}
		}
		
		button_start:
		
		
		
		if(CHANGE_BUTTON == 0)
		{
			counter++;
			while(CHANGE_BUTTON == 0){
				if(BUY_BUTTON == 0)
				{
					while(BUY_BUTTON == 0){}
					while(CHANGE_BUTTON == 0){}
					
					counter = 0;
					
					
					printf("\x1b[2J\x1b[H"); // clears terminal

				    printf("                      ,,                                      ,,          \n");
				    printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
				    printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
				    printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
				    printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
				    printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
				    printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
				    printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");

					printf("--------------------------------------------------------\n\n");

					
					printf("Press button 1 to INC and button 2 to DEC.\n", C_times_100/100, C_times_100%100, C_unit);
					
					LCDprint("Calibrating:", 1, 1);
					
					while(1)
					{
						C=(K)/(5.1*3*F_prev) * 1000000000;
						C_times_100=(K*100)/(5.1*3*F_prev) * 1000000000;
						
						sprintf(temp, "C = %lu.%02lu pF", C_times_100/100, C_times_100%100);
						C_unit = 'p';
						LCDprint(temp, 2, 1);
						
						if(BUY_BUTTON == 0)
						{
							while(BUY_BUTTON == 0){}
							K += 0.01;
							printf("\x1b[2J\x1b[H"); // clears terminal
						    printf("                      ,,                                      ,,          \n");
						    printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
						    printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
						    printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
						    printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
						    printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
						    printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
						    printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");
		
							printf("--------------------------------------------------------\n\n");
							
							printf("Capacitance = %lu.%02lu %cF\n", C_times_100/100, C_times_100%100, C_unit);
						}
						if(CHANGE_BUTTON == 0)
						{
							while(CHANGE_BUTTON == 0)
							{
								if(BUY_BUTTON == 0)
								{
									goto done_editing;
								}
							}
							printf("\x1b[2J\x1b[H"); // clears terminal
						    printf("                      ,,                                      ,,          \n");
						    printf("  .g8\"\"\"bgd         `7MM      `7MMM.     ,MMF'              `7MM          \n");
						    printf(".dP'     `M           MM        MMMb    dPMM                  MM          \n");
						    printf("dM'       ` ,6\"Yb.    MM        M YM   ,M MM  ,pW\"Wq.    ,M\"\"bMM  .gP\"Ya  \n");
						    printf("MM         8)   MM    MM        M  Mb  M' MM 6W'   `Wb ,AP    MM ,M'   Yb \n");
						    printf("MM.         ,pm9MM    MM        M  YM.P'  MM 8M     M8 8MI    MM 8M\"\"\"\"\"\" \n");
						    printf("`Mb.     ,'8M   MM    MM        M  `YM'   MM YA.   ,A9 `Mb    MM YM.    , \n");
						    printf("  `\"bmmmd' `Moo9^Yo..JMML.    .JML. `'  .JMML.`Ybmd9'   `Wbmd\"MML.`Mbmmd' \n\n");
		
							printf("--------------------------------------------------------\n\n");
									
							printf("Capacitance = %lu.%02lu %cF\n", C_times_100/100, C_times_100%100, C_unit);
							K -= 0.01;
						}

					}		
				}
			}
		}
		
		
		goto done_editing_2;
		done_editing:
		while(BUY_BUTTON == 0){}
		while(CHANGE_BUTTON == 0){}
		
		done_editing_2:
		
		F_prev = F_prev*10/F;
		
		if(F_prev > 12 || F_prev < 8)
			LCDprint("Unstable check! ", 1, 1);
		else
			LCDprint("Capacitor Reader", 1, 1);
		
		if(counter == 2)
		{
			C_times_100=C_times_100/1000;
			sprintf(temp, "C = %lu.%02lu nF", C_times_100/100, C_times_100%100);
			C_unit = 'n';
		}
		if(counter == 3)
		{
			C_times_100=C_times_100/1000000;
			sprintf(temp, "C = %lu.%02lu uF", C_times_100/100, C_times_100%100);
			C_unit = 'u';
		}
		if(counter == 4)
		{
			C_times_100=C_times_100/1000000000;
			sprintf(temp, "C = %lu.%02lu mF", C_times_100/100, C_times_100%100);
			C_unit = 'm';
		}
		if(counter == 5)
			counter = 0;
			
		if(counter > 0)
			goto end;
		
		
		if(C >= 1000)
		{
			C_times_100=C_times_100/1000;
			C=C/1000;
			sprintf(temp, "C = %lu.%02lu nF", C_times_100/100, C_times_100%100);
			C_unit = 'n';
		}
		
		if(C >= 1000)
		{
			C_times_100=C_times_100/1000;
			C=C/1000;
			sprintf(temp, "C = %lu.%02lu uF", C_times_100/100, C_times_100%100);
			C_unit = 'u';
		}
		
		if(C >= 1000)
		{
			C_times_100=C_times_100/1000;
			C=C/1000;
			sprintf(temp, "C = %lu.%02lu mF", C_times_100/100, C_times_100%100);
			C_unit = 'm';
		}
		
		end:
		
		printf("\x1b[2J\x1b[H"); // clears terminal

		printf(" ____     ___   ____  ___        ___ ___   ___   ___      ___ \n");
		printf("|    \\   /  _] /    T|   \\      |   T   T /   \\ |   \\    /  _]\n");
		printf("|  D  ) /  [_ Y  o  ||    \\     | _   _ |Y     Y|    \\  /  [_ \n");
		printf("|    / Y    _]|     ||  D  Y    |  \\_/  ||  O  ||  D  YY    _]\n");
		printf("|    \\ |   [_ |  _  ||     |    |   |   ||     ||     ||   [_ \n");
		printf("|  .  Y|     T|  |  ||     |    |   |   |l     !|     ||     T\n");
		printf("l__j\\_jl_____jl__j__jl_____j    l___j___j \\___/ l_____jl_____j\n\n");


		printf("--------------------------------------------------------\n\n");
		
		if(capacitor == 100)
			printf("\rFrequency = %luHz \nCapacitance = %lu.%02lu %cF \nCapacitor: NULL\n", F, C_times_100/100, C_times_100%100, C_unit);
		else
			printf("\rFrequency = %luHz \nCapacitance = %lu.%02lu %cF \nCapacitor: %d\n", F, C_times_100/100, C_times_100%100, C_unit, capacitor);
			
		LCDprint(temp, 2, 1);
	
	}
	
}
