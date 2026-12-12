const int SW0_PIN = 2;  // スイッチ0（D2：押すと 0 を送信）
const int SW1_PIN = 3;  // スイッチ1（D3：押すと 1 を送信）
const int LED_PIN = 13; // Arduino Nano内蔵LED（基板の「L」ランプ）

int lastSw0State = HIGH;
int lastSw1State = HIGH;

void setup() {
  Serial.begin(9600);
  pinMode(SW0_PIN, INPUT_PULLUP);
  pinMode(SW1_PIN, INPUT_PULLUP);
  pinMode(LED_PIN, OUTPUT);
}

void loop() {
  int currentSw0State = digitalRead(SW0_PIN);
  int currentSw1State = digitalRead(SW1_PIN);

  // 1. シリアル送信処理（押した瞬間だけ 0 または 1 を1回送信）
  if (lastSw0State == HIGH && currentSw0State == LOW) {
    Serial.println(0);
    delay(10); // チャタリング防止
  }
  if (lastSw1State == HIGH && currentSw1State == LOW) {
    Serial.println(1);
    delay(10); // チャタリング防止
  }

  // 2. LED点灯処理（どちらか片方でも押されている間だけ点灯）
  if (currentSw0State == LOW || currentSw1State == LOW) {
    digitalWrite(LED_PIN, HIGH); // 押している間は点灯
  } else {
    digitalWrite(LED_PIN, LOW);  // 離すと消灯
  }

  lastSw0State = currentSw0State;
  lastSw1State = currentSw1State;
}
