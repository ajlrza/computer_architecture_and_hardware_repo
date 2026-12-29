.MODEL SMALL ; This tells the assembler to dedicate a small model which is around 64kb
.STACK 100H ; Reserves 256 bytes for the stack segment in program which is 100h in memory
.CODE ; The entry point for instruction code which the assembler looks at
MOV AL, 5 ; Loads a raw value of int 5 to AL accumulator register
ADD AL, 3 ; Performs operand addition from src 3 to destination AL register
MOV AH, 4CH ; Loads a raw value of hexadec 4c to AH register which connects to 4ch func 
MOV AL, 00h ; Empties the AL accumulator register 
INT 21H ; Interrupts the assembly program using Microsoft DOS and the AH register value
