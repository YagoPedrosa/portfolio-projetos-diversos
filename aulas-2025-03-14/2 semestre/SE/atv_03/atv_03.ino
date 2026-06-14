const int LED_pin = 13;

void setup() {
  pinMode(LED_pin, OUTPUT); // definindo o pino 13 como uma saída
  // put your setup code here, to run once:

}

void loop() {
  digitalWrite(LED_pin, 1); // Acende o LED
  delay(2000); //
  digitalWrite(LED_pin, 0);
  delay(2000); //
  // put your main code here, to run repeatedly:
}
