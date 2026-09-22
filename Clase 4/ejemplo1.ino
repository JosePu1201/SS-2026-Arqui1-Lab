// --- EJEMPLO 1: LECTURA ANALÓGICA (Sensores MQ) ---
// Concepto: El pin A5 está preconfigurado como entrada analógica. No requiere pinMode().

#define MQ136_PIN A5 // Pin analógico 5

void setup() {
  // Inicializamos la comunicación serial a 9600 baudios para ver los datos en la PC
  Serial.begin(9600);
  Serial.println("Iniciando lectura de ADC para MQ136...");
}

void loop() {
  // analogRead hace el muestreo y retención (Sample and Hold) y la conversión.
  // Toma ~100 microsegundos por lectura.
  int adc_value = analogRead(MQ136_PIN); 
  
  // Mapeo matemático básico: (Valor_ADC * Voltaje_Ref) / Resolucion_ADC
  float voltaje = adc_value * (5.0 / 1023.0);
  
  Serial.print("Valor crudo ADC: ");
  Serial.print(adc_value);
  Serial.print(" | Voltaje: ");
  Serial.println(voltaje, 2); // Imprime con 2 decimales
  
  delay(1000); // Retardo por polling (bloqueante)
}