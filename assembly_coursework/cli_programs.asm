.MODEL SMALL
.STACK 100H
.DATA
MENU_MSG DB 10,13,'========================================'
DB 10,13,' 8086 MULTI-FUNCTION PROCESSOR '
DB 10,13,'========================================'
DB 10,13,'1. Palindrome Checker'
DB 10,13,'2. Bitwise Shift & Power of 2'
DB 10,13,'3. Array Sum and Average'
DB 10,13,'4. Exit'
DB 10,13,'Enter choice (1-4): $'
NEWLINE_MSG DB 10,13,'$'
INVALID_MSG DB 10,13,'Invalid choice. Try again.$'
EXIT_MSG DB 10,13,'Exiting program...$'
PROMPT_PAL DB 10,13,10,13,'Enter a string: $'
RES_PAL DB 10,13,'Result: PALINDROME$'
RES_NOTPAL DB 10,13,'Result: NOT A PALINDROME$'
STR_BUF DB 31 ; Max chars allowed (30 + Enter)
STR_LEN DB ? ; Actual chars read will go here
STR_DATA DB 31 DUP('$') ; The actual string data
COPY_BUF DB 31 DUP('$') ; Buffer to copy the original string
REV_BUF DB 31 DUP('$') ; Buffer to store reversed string
PROMPT_N DB 10,13,10,13,'Enter exponent N (0-7): $'
RES_POW DB 10,13,'2^N = $'
RES_BIN DB 10,13,'Binary Mask = $'
ARRAY DB 12, 25, 8, 30, 15 ; Predefined Array of 5 elements
MSG_SUM DB 10,13,10,13,'Array Sum: $'
MSG_AVG DB 10,13,'Array Average: $'
.CODE ; The entry point for instruction code which the assembler looks at
MAIN PROC
MOV AX, @DATA ; Loads the segment address of the data segment to AX accumulator register
MOV DS, AX ; Moves the segment address from src AX to destination DS data segment register
MOV ES, AX ; Moves the segment address from src AX to destination ES extra segment register
MENU:
LEA DX, MENU_MSG ; Loads the effective address of MENU_MSG string into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV AH, 01h ; Loads a raw value of hexadec 01 to AH register which connects to read char func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
CMP AL, '1' ; Compares the value in AL accumulator register against raw char value '1' setting flags
JE DO_PALINDROME ; Jumps to PALINDROME label if the previous comparison was equal (Zero Flag is set)
CMP AL, '2' ; Compares the value in AL accumulator register against raw char value '2' setting flags
JE DO_BITWISEPOWER ; Jumps to BITWISESHIFT label if the previous comparison was equal (Zero Flag is set)
CMP AL, '3' ; Compares the value in AL accumulator register against raw char value '3' setting flags
JE DO_ARRAYSUMAVG ; Jumps to ARRAYSUMAVG label if the previous comparison was equal (Zero Flag is set)
CMP AL, '4' ; Compares the value in AL accumulator register against raw char value '4' setting flags
JE DO_EXIT ; Jumps to DO_EXIT label if the previous comparison was equal (Zero Flag is set)
LEA DX, INVALID_MSG ; Loads the effective address of INVALID_MSG into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
JMP MENU ; Performs an unconditional jump to src MENU label
DO_PALINDROME:
CALL PALINDROME ; Calls the PALINDROME procedure pushing the return address to the stack
JMP MENU ; Performs an unconditional jump to src MENU label
DO_BITWISEPOWER:
CALL BITWISEPOWER ; Calls the BITWISEPOWER procedure pushing the return address to the stack
JMP MENU ; Performs an unconditional jump to src MENU label
DO_ARRAYSUMAVG:
CALL ARRAYSUMAVG ; Calls the ARRAYAVGSUM procedure pushing the return address to the stack
JMP MENU ; Performs an unconditional jump to src MENU label
DO_EXIT:
LEA DX, EXIT_MSG ; Loads the effective address of EXIT_MSG into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV AH, 4Ch ; Loads a raw value of hexadec 4c to AH register which connects to 4ch exit func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MAIN ENDP
PALINDROME PROC 

LEA DX, PROMPT_PAL ; Loads the effective address of PROMPT_PAL into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
LEA DX, STR_BUF ; Loads the effective address of STR_BUF into DX data register
MOV AH, 0Ah ; Loads a raw value of hexadec 0a to AH register which connects to buffered input func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV CH, 0 ; Loads a raw value of int 0 to CH count register to clear high byte
MOV CL, STR_LEN ; Moves the raw value from memory variable STR_LEN to CL count register
CMP CX, 0 ; Compares the value in CX count register against raw value 0 setting flags
JE END_PAL ; Jumps to END_PAL label if the previous comparison was equal (Zero Flag is set)
CLD ; Clears the direction flag to process strings in a forward auto-increment direction
LEA SI, STR_DATA ; Loads the effective address of STR_DATA into SI source index register
LEA DI, COPY_BUF ; Loads the effective address of COPY_BUF into DI destination index register
REP MOVSB ; Repeats moving string byte from src DS:SI to destination ES:DI based on CX count
MOV CL, STR_LEN ; Moves the raw value from memory variable STR_LEN to CL count register again
LEA SI, STR_DATA ; Loads the effective address of STR_DATA into SI source index register
ADD SI, CX ; Performs operand addition from src CX to destination SI register to reach string end
DEC SI ; Decrements the value in SI source index register by 1 to point to last valid char
LEA DI, REV_BUF ; Loads the effective address of REV_BUF into DI destination index register
REV_LOOP:
MOV AL, [SI] ; Loads the memory value at address in SI into AL accumulator register
MOV [DI], AL ; Moves the value from src AL register to memory address in DI destination index register
DEC SI ; Decrements the value in SI source index register by 1 to move backwards
INC DI ; Increments the value in DI destination index register by 1 to move forwards
LOOP REV_LOOP ; Decrements CX and performs jump to REV_LOOP label if CX is not zero
MOV CL, STR_LEN ; Moves the raw value from memory variable STR_LEN to CL count register
LEA SI, COPY_BUF ; Loads the effective address of COPY_BUF into SI source index register
LEA DI, REV_BUF ; Loads the effective address of REV_BUF into DI destination index register
REPE CMPSB ; Repeats comparing string bytes at DS:SI and ES:DI while equal, up to CX times
JNE NOT_PALINDROME ; Jumps to NOT_PALINDROME label if the previous string comparison was not equal
LEA DX, RES_PAL ; Loads the effective address of RES_PAL into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
JMP END_PAL ; Performs an unconditional jump to src END_PAL label
NOT_PALINDROME:
LEA DX, RES_NOTPAL ; Loads the effective address of RES_NOTPAL into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
END_PAL:
RET ; Returns control to the calling procedure by popping the return address from the stack
PALINDROME ENDP
BITWISEPOWER PROC
LEA DX, PROMPT_N ; Loads the effective address of PROMPT_N into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV AH, 01h ; Loads a raw value of hexadec 01 to AH register which connects to read char func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
SUB AL, '0' ; Performs operand subtraction from src char '0' to destination AL register to get raw int
MOV CL, AL ; Moves the value from src AL to destination CL count register for shift operation
MOV AL, 1 ; Loads a raw value of int 1 to AL accumulator register as base mathematical value
SHL AL, CL ; Shifts the bits in destination AL register left by the raw count value in CL register
MOV BL, AL ; Moves the result value from src AL to destination BL base register for safekeeping
LEA DX, RES_POW ; Loads the effective address of RES_POW into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV AL, BL ; Moves the saved result value from src BL back to destination AL accumulator register
MOV AH, 0 ; Loads a raw value of int 0 to AH register to clear the upper byte of AX register
CALL PRINT_NUM ; Calls the PRINT_NUM procedure pushing the return address to the stack
LEA DX, RES_BIN ; Loads the effective address of RES_BIN into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV CX, 8 ; Loads a raw value of int 8 to CX count register to setup 8-bit binary printing loop
MOV AL, BL ; Moves the saved result value from src BL back to destination AL accumulator register
PRINT_BIN_LOOP:
SHL AL, 1 ; Shifts the bits in destination AL register left by 1, pushing highest bit to Carry Flag
JC PRINT_ONE ; Jumps to PRINT_ONE label if the Carry Flag is set by the previous shift

MOV DL, '0' ; Loads a raw char value of '0' to DL data register for console printing
MOV AH, 02h ; Loads a raw value of hexadec 02 to AH register which connects to print char func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
JMP NEXT_BIT ; Performs an unconditional jump to src NEXT_BIT label skipping the one-print
PRINT_ONE:
MOV DL, '1' ; Loads a raw char value of '1' to DL data register for console printing
MOV AH, 02h ; Loads a raw value of hexadec 02 to AH register which connects to print char func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
NEXT_BIT:
LOOP PRINT_BIN_LOOP ; Decrements CX and performs jump to PRINT_BIN_LOOP label if CX is not zero
RET ; Returns control to the calling procedure by popping the return address from the stack
BITWISEPOWER ENDP
ARRAYSUMAVG PROC
LEA SI, ARRAY ; Loads the effective address of ARRAY into SI source index register
MOV CX, 5 ; Loads a raw value of int 5 to CX count register to setup array processing loop
MOV AX, 0 ; Loads a raw value of int 0 to AX accumulator register to initialize total sum
SUM_LOOP:
MOV DL, [SI] ; Loads the memory value at address in SI into DL data register
MOV DH, 0 ; Loads a raw value of int 0 to DH register to clear upper byte of DX register
ADD AX, DX ; Performs operand addition from src DX to destination AX accumulator register
INC SI ; Increments the value in SI source index register by 1 to point to next array element
LOOP SUM_LOOP ; Decrements CX and performs jump to SUM_LOOP label if CX is not zero
PUSH AX ; Pushes the accumulated sum value in AX register onto the top of the stack
LEA DX, MSG_SUM ; Loads the effective address of MSG_SUM into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
POP AX ; Pops the top value from the stack into destination AX accumulator register
PUSH AX ; Pushes the value in AX accumulator register back onto the top of the stack
CALL PRINT_NUM ; Calls the PRINT_NUM procedure pushing the return address to the stack
POP AX ; Pops the top sum value from the stack into destination AX accumulator register
MOV BL, 5 ; Loads a raw value of int 5 to BL base register to act as mathematical divisor
DIV BL ; Performs unsigned division of AX by src BL register, storing quotient in AL and remainder in AH
MOV BL, AL ; Moves the calculated quotient value from src AL to destination BL base register
LEA DX, MSG_AVG ; Loads the effective address of MSG_AVG into DX data register
MOV AH, 09h ; Loads a raw value of hexadec 09 to AH register which connects to print string func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
MOV AL, BL ; Moves the saved quotient value from src BL to destination AL accumulator register
MOV AH, 0 ; Loads a raw value of int 0 to AH register to clear the upper byte of AX register
CALL PRINT_NUM ; Calls the PRINT_NUM procedure pushing the return address to the stack
RET ; Returns control to the calling procedure by popping the return address from the stack
ARRAYSUMAVG ENDP
PRINT_NUM PROC
MOV CX, 0 ; Loads a raw value of int 0 to CX count register to initialize pushed digit counter
MOV BX, 10 ; Loads a raw value of int 10 to BX base register to act as base-10 divisor
DIVIDE_LOOP:
MOV DX, 0 ; Loads a raw value of int 0 to DX data register to clear upper word for division
DIV BX ; Performs unsigned division of DX:AX by src BX register, storing quotient in AX and remainder in DX
PUSH DX ; Pushes the remainder value in DX register onto the top of the stack
INC CX ; Increments the value in CX count register by 1 to track count of pushed digits
CMP AX, 0 ; Compares the quotient value in AX accumulator register against raw value 0
JNE DIVIDE_LOOP ; Jumps to DIVIDE_LOOP label if the previous comparison was not equal
PRINT_DIGITS:
POP DX ; Pops the top value from the stack into destination DX data register
ADD DL, '0' ; Performs operand addition from src '0' to destination DL register to convert int to ASCII
MOV AH, 02h ; Loads a raw value of hexadec 02 to AH register which connects to print char func
INT 21h ; Interrupts the assembly program using Microsoft DOS and the AH register value
LOOP PRINT_DIGITS ; Decrements CX and performs jump to PRINT_DIGITS label if CX is not zero
RET ; Returns control to the calling procedure by popping the return address from the stack
PRINT_NUM ENDP
END MAIN 
