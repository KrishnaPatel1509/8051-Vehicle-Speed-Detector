; Transcribed from project report, pages 10-11.
; Original report code; not independently assembled or tested.
SENSOR_A EQU P3.2
SENSOR_B EQU P3.3
BUZZER   EQU P1.2
LED      EQU P1.0
FLAG     EQU 20H.0
OVFCOUNT EQU 41H

; Threshold for ~0.3 m/s across 16cm (easy to trigger by hand for testing)
; Recompute for your real speed limit using the formula in comments below.
THRESHOLD_O EQU 07H
THRESHOLD_H EQU 80H
THRESHOLD_L EQU 02H

ORG 0000H
LJMP MAIN

ORG 0003H
LJMP ISR_INT0

ORG 000BH
LJMP ISR_TIMER0

ORG 0013H
LJMP ISR_INT1

ORG 0030H
MAIN:
    CLR BUZZER
    CLR LED
    CLR FLAG
    MOV OVFCOUNT,#00H
    MOV TMOD,#21H
    MOV TH1,#0FDH
    MOV TL1,#0FDH
    MOV SCON,#50H
    SETB TR1
    SETB IT0
    SETB IT1
    SETB EX0
    SETB EX1
    SETB ET0
    SETB EA

HERE: SJMP HERE

ISR_INT0:
    JB FLAG,ISR_INT0_END
    MOV TH0,#00H
    MOV TL0,#00H
    MOV OVFCOUNT,#00H
    SETB TR0
    SETB FLAG
ISR_INT0_END:
    RETI

ISR_TIMER0:
    INC OVFCOUNT
    RETI

ISR_INT1:
    JNB FLAG,ISR_INT1_END
    CLR TR0
    CLR FLAG

CHECK_TIME:
    MOV A,TL0
    CLR C
    SUBB A,#THRESHOLD_L
    MOV A,TH0
    SUBB A,#THRESHOLD_H
    MOV A,OVFCOUNT
    SUBB A,#THRESHOLD_O
    JC OVERSPEED

NORMAL_PATH:
    CLR BUZZER
    CLR LED
    MOV A,#'N'
    SJMP SEND

OVERSPEED:
    SETB BUZZER
    SETB LED
    MOV A,#'O'

SEND:
    MOV SBUF,A

WAIT_TX:
    JNB TI,WAIT_TX
    CLR TI

    MOV SBUF,A

WAIT_TX2:
    JNB TI,WAIT_TX2
    CLR TI

ISR_INT1_END:
    RETI

; ------------------------------------------------------------------
; THRESHOLD FORMULA (11.0592MHz -> 1 tick = 1.0851 microseconds)
;   time_for_16cm (s) = 0.16 / speed_limit_m_per_s
;   ticks = time_for_16cm_seconds / 0.0000010851
;   THRESHOLD_O = ticks DIV 65536
;   remainder    = ticks MOD 65536
;   THRESHOLD_H = high byte of remainder, THRESHOLD_L = low byte
;
; Current setting (0.3 m/s) is easy to trigger by hand for testing.
; Once hardware/LED is confirmed working, recompute for your real
; target speed limit (e.g. for a vehicle, in km/h -> convert to m/s).
; ------------------------------------------------------------------
END
