; Automatic solar window: 8086 + 8255 + L293D + DC motor
; PA0 = light sensor (1 = sunlight)   PA1 = fully-open limit (1 = pressed)
; PA2 = fully-closed limit (1 = pressed)
; PB0 = L293D IN1                     PB1 = L293D IN2

PORTA   EQU 00H          ; change addresses to match your kit
PORTB   EQU 02H
CTRL    EQU 06H

STOP    EQU 00H
OPENW   EQU 01H          ; motor forward
CLOSEW  EQU 02H          ; motor reverse

CODE SEGMENT
    ASSUME CS:CODE

START:
    MOV AL, 90H          ; 8255 mode 0: PA input, PB and PC output
    OUT CTRL, AL
    MOV AL, STOP
    OUT PORTB, AL

MAIN:
    IN  AL, PORTA
    TEST AL, 01H
    JZ  DARK

BRIGHT:                  ; open the window
    TEST AL, 02H
    JNZ HALT_MOTOR       ; already fully open
    MOV AL, OPENW
    OUT PORTB, AL
    JMP WAIT_NEXT

DARK:                    ; close the window
    TEST AL, 04H
    JNZ HALT_MOTOR       ; already fully closed
    MOV AL, CLOSEW
    OUT PORTB, AL
    JMP WAIT_NEXT

HALT_MOTOR:
    MOV AL, STOP
    OUT PORTB, AL

WAIT_NEXT:
    CALL DELAY
    JMP MAIN

DELAY PROC NEAR
    MOV CX, 2000H        ; short delay between readings
D1: LOOP D1
    RET
DELAY ENDP

CODE ENDS
END START
