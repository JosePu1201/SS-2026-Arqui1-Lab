// --- EJEMPLO 2: LECTURA DIGITAL COMPLEJA (Sensor DHT) ---
// Concepto: Uso de pines digitales como I/O bidireccional y abstracción con librerías.

#include <DHTStable.h> // Importamos la librería que maneja los retardos en microsegundos

#define DHTPIN 4 // Pin digital D4

DHTStable dht; // Instanciamos el objeto

void setup() {
  Serial.begin(9600);
  // Internamente, la librería configurará pinMode(4, OUTPUT) para iniciar la petición
  // y luego pinMode(4, INPUT) para leer la respuesta del sensor.
}

void loop() {
  // read11() ejecuta el protocolo handshake con el sensor.
  // Retorna 0 (DHTLIB_OK) si la lectura del tren de bits y el Checksum fueron correctos.
  int status = dht.read11(DHTPIN);
  
  if (status == 0) { 
    Serial.print("Humedad: ");
    Serial.print(dht.getHumidity());
    Serial.print("% | Temp: ");
    Serial.print(dht.getTemperature());
    Serial.println("°C");
  } else {
    Serial.println("Error de protocolo o Checksum.");
  }
  
  delay(2000); // El DHT11 es lento, requiere al menos 2 segundos entre lecturas.
}