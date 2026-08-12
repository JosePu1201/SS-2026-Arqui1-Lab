;==============================================================================
; PRACTICA: ENTRADA Y SALIDA DIGITAL CON PIC16F628A
;
; MICROCONTROLADOR : PIC16F628A
; ENSAMBLADOR      : MPASM
; IDE              : MPLAB X IDE 5.35
;
;------------------------------------------------------------------------------
; FUNCION DEL PROGRAMA
;------------------------------------------------------------------------------
;
; RB0 -> SALIDA -> LED
; RB1 -> ENTRADA -> PULSO POSITIVO
;
; Cada vez que RB1 recibe un pulso positivo:
;
;       Si el LED esta apagado -> se enciende
;       Si el LED esta encendido -> se apaga
;
; Ejemplo:
;
;       Pulso 1 -> LED ON
;       Pulso 2 -> LED OFF
;       Pulso 3 -> LED ON
;       Pulso 4 -> LED OFF
;
;==============================================================================


;==============================================================================
; 1. SELECCION DEL MICROCONTROLADOR
;==============================================================================

        LIST    P=16F628A


;==============================================================================
; 2. DEFINICION MANUAL DE REGISTROS
;==============================================================================
;
; Normalmente estas definiciones vienen del archivo:
;
;       P16F628A.INC
;
; Sin embargo, en nuestra instalacion MPASM no encuentra ese archivo.
;
; Por eso declaramos manualmente las direcciones que necesitamos.
;
;==============================================================================


;------------------------------------------------------------------------------
; BANCO 0
;------------------------------------------------------------------------------

PORTB       EQU     0x06

STATUS      EQU     0x03


;------------------------------------------------------------------------------
; BANCO 1
;------------------------------------------------------------------------------

TRISB       EQU     0x86


;==============================================================================
; 3. DEFINICION DE BITS
;==============================================================================

;------------------------------------------------------------------------------
; Registro STATUS
;
; RP0 es el bit 5.
;
; RP0 = 0 -> Banco 0
; RP0 = 1 -> Banco 1
;------------------------------------------------------------------------------

RP0         EQU     5


;==============================================================================
; 4. CONFIGURATION BITS
;==============================================================================
;
; Como tampoco utilizaremos P16F628A.INC, definimos manualmente los valores
; necesarios para la palabra de configuracion.
;
; Para simplificar esta practica utilizaremos:
;
;       Oscilador interno
;       Watchdog OFF
;       Power-up Timer ON
;       MCLR OFF
;       Brown-out OFF
;       Low Voltage Programming OFF
;       Code Protection OFF
;
;==============================================================================

        __CONFIG    0x3F18


;==============================================================================
; 5. VECTOR DE RESET
;==============================================================================

        ORG     0x0000


;------------------------------------------------------------------------------
; ORG
;
; ORG significa ORIGIN.
;
; Indica la direccion de memoria donde comenzara el programa.
;
; 0x0000 es el vector de reset del PIC16F628A.
;
; Cuando el PIC se enciende o se reinicia, comienza desde esta direccion.
;------------------------------------------------------------------------------

        GOTO    INICIO


;------------------------------------------------------------------------------
; GOTO
;
; Significa GO TO.
;
; Le indica al PIC que debe continuar la ejecucion en una etiqueta determinada.
;
; En este caso:
;
;       GOTO INICIO
;
; significa:
;
;       "Ve a la etiqueta INICIO".
;------------------------------------------------------------------------------


;==============================================================================
; 6. INICIO DEL PROGRAMA
;==============================================================================

INICIO:


;==============================================================================
; 7. SELECCIONAR BANCO 1
;==============================================================================

        BSF     STATUS, RP0


;------------------------------------------------------------------------------
; BSF
;
; Significa:
;
;       Bit Set File
;
; Coloca un bit determinado en 1.
;
; En este caso:
;
;       BSF STATUS, RP0
;
; significa:
;
;       STATUS.RP0 = 1
;
; Esto selecciona el BANCO 1.
;
; Necesitamos el Banco 1 porque TRISB se encuentra alli.
;------------------------------------------------------------------------------


;==============================================================================
; 8. CONFIGURAR LOS PINES DE PORTB
;==============================================================================

        MOVLW   b'00000010'


;------------------------------------------------------------------------------
; MOVLW
;
; Significa:
;
;       Move Literal to W
;
; Es decir:
;
;       "Mover un valor literal al registro W".
;
; W es el registro de trabajo del PIC.
;
; Aqui cargamos:
;
;       W = 00000010
;
;
; TRISB funciona de la siguiente manera:
;
;       0 = SALIDA
;       1 = ENTRADA
;
;
; Tenemos:
;
;       RB7 RB6 RB5 RB4 RB3 RB2 RB1 RB0
;        0   0   0   0   0   0   1   0
;
;
; Por lo tanto:
;
;       RB0 = 0 -> SALIDA
;       RB1 = 1 -> ENTRADA
;
;------------------------------------------------------------------------------


        MOVWF   TRISB


;------------------------------------------------------------------------------
; MOVWF
;
; Significa:
;
;       Move W to File
;
; Copia el contenido del registro W hacia otro registro.
;
; En este caso:
;
;       W = 00000010
;
; entonces:
;
;       TRISB = 00000010
;
; Resultado:
;
;       RB0 -> SALIDA
;       RB1 -> ENTRADA
;------------------------------------------------------------------------------


;==============================================================================
; 9. REGRESAR AL BANCO 0
;==============================================================================

        BCF     STATUS, RP0


;------------------------------------------------------------------------------
; BCF
;
; Significa:
;
;       Bit Clear File
;
; Coloca un bit determinado en 0.
;
; Aqui:
;
;       BCF STATUS, RP0
;
; significa:
;
;       STATUS.RP0 = 0
;
; Esto regresa al BANCO 0.
;
; PORTB se encuentra en el Banco 0.
;------------------------------------------------------------------------------


;==============================================================================
; 10. INICIALIZAR PORTB
;==============================================================================

        CLRF    PORTB


;------------------------------------------------------------------------------
; CLRF
;
; Significa:
;
;       Clear File
;
; Limpia completamente el registro indicado.
;
; Por lo tanto:
;
;       PORTB = 00000000
;
; Esto significa:
;
;       RB0 = 0
;
; Como RB0 controla el LED:
;
;       LED = APAGADO
;
;------------------------------------------------------------------------------


;==============================================================================
; 11. ESPERAR EL PULSO
;==============================================================================

ESPERAR_PULSO:


        BTFSS   PORTB, 1


;------------------------------------------------------------------------------
; BTFSS
;
; Significa:
;
;       Bit Test File, Skip if Set
;
; Traduccion:
;
;       "Prueba un bit y salta la siguiente instruccion si esta en 1".
;
; Estamos comprobando:
;
;       PORTB,1
;
; es decir:
;
;       RB1
;
;
; Si:
;
;       RB1 = 0
;
; no se salta la siguiente instruccion.
;
; Por lo tanto se ejecuta:
;
;       GOTO ESPERAR_PULSO
;
; y seguimos esperando.
;
;
; Si:
;
;       RB1 = 1
;
; se salta el GOTO.
;
; El programa continua con la siguiente instruccion.
;------------------------------------------------------------------------------


        GOTO    ESPERAR_PULSO


;==============================================================================
; 12. SE DETECTO EL PULSO
;==============================================================================

CAMBIAR_LED:


;------------------------------------------------------------------------------
; En este punto sabemos que:
;
;       RB1 = 1
;
; Por lo tanto se detecto un pulso positivo.
;
; Ahora debemos cambiar el estado del LED.
;------------------------------------------------------------------------------


        BTFSC   PORTB, 0


;------------------------------------------------------------------------------
; BTFSC
;
; Significa:
;
;       Bit Test File, Skip if Clear
;
; Traduccion:
;
;       "Prueba un bit y salta la siguiente instruccion si esta en 0".
;
; Estamos comprobando:
;
;       RB0
;
;
; Si RB0 = 0:
;
;       el LED esta apagado.
;
; BTFSC salta el siguiente GOTO.
;
; Entonces continuamos hacia ENCENDER_LED.
;
;
; Si RB0 = 1:
;
;       el LED esta encendido.
;
; BTFSC NO salta.
;
; Entonces se ejecuta:
;
;       GOTO APAGAR_LED
;------------------------------------------------------------------------------


        GOTO    APAGAR_LED


;==============================================================================
; 13. ENCENDER LED
;==============================================================================

ENCENDER_LED:


        BSF     PORTB, 0


;------------------------------------------------------------------------------
; BSF = Bit Set File
;
; Coloca el bit indicado en 1.
;
; Aqui:
;
;       RB0 = 1
;
; Por lo tanto:
;
;       LED = ENCENDIDO
;------------------------------------------------------------------------------


        GOTO    ESPERAR_FIN_PULSO


;==============================================================================
; 14. APAGAR LED
;==============================================================================

APAGAR_LED:


        BCF     PORTB, 0


;------------------------------------------------------------------------------
; BCF = Bit Clear File
;
; Coloca el bit indicado en 0.
;
; Aqui:
;
;       RB0 = 0
;
; Por lo tanto:
;
;       LED = APAGADO
;------------------------------------------------------------------------------


;==============================================================================
; 15. ESPERAR A QUE TERMINE EL PULSO
;==============================================================================

ESPERAR_FIN_PULSO:


        BTFSC   PORTB, 1


;------------------------------------------------------------------------------
; Aqui comprobamos nuevamente RB1.
;
; Queremos esperar hasta que el usuario deje de enviar el pulso.
;
;
; Si:
;
;       RB1 = 1
;
; significa que el pulso continua.
;
; BTFSC NO salta.
;
; Se ejecuta:
;
;       GOTO ESPERAR_FIN_PULSO
;
;
; Si:
;
;       RB1 = 0
;
; significa que el pulso termino.
;
; BTFSC salta el GOTO.
;
; El programa continua hacia ESPERAR_PULSO.
;------------------------------------------------------------------------------


        GOTO    ESPERAR_FIN_PULSO


;------------------------------------------------------------------------------
; El pulso termino.
;
; Ahora estamos preparados para detectar un nuevo pulso.
;------------------------------------------------------------------------------

        GOTO    ESPERAR_PULSO


;==============================================================================
; FIN DEL PROGRAMA
;==============================================================================

        END