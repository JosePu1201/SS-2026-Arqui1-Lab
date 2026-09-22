// --- EJEMPLO 3: LECTURA SERIAL UART (Sensor de Partículas PMS) ---
// Concepto: Recepción asíncrona mediante buffer de hardware o software.

#include <SoftwareSerial.h>

#define PMS_RX_PIN 12 // Conectar al TX del sensor
#define PMS_TX_PIN 13 // Conectar al RX del sensor (opcional si solo leemos)

// Creamos un puerto serial emulado por software
SoftwareSerial pmsSerial(PMS_RX_PIN, PMS_TX_PIN); 

void setup() {
  Serial.begin(9600);       // Puerto conectado a la PC
  pmsSerial.begin(9600);    // Puerto conectado al sensor (debe coincidir con su Baud Rate)
  Serial.println("Esperando bytes del PMS5003...");
}

void loop() {
  // available() revisa el buffer interno del Arduino. 
  // Retorna la cantidad de bytes que han llegado y están listos para ser leídos.
  if (pmsSerial.available() > 0) {
    
    // read() extrae y elimina el byte más antiguo del buffer (FIFO)
    byte incomingByte = pmsSerial.read();
    
    // El PMS5003 siempre inicia sus tramas con el byte 0x42 (Hexadecimal)
    if (incomingByte == 0x42) {
      Serial.println("¡Inicio de trama detectado (0x42)!");
      // Aquí iniciaría el código para leer los 31 bytes restantes de la trama...
    }
  }
}