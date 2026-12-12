// Arduino のシリアル入力設定
String SERIAL_PORT_NAME = ""; // 空ならポート一覧の先頭を使う。必要なら "COM3" などを指定
int SERIAL_BAUD_RATE = 9600;   // Arduino 側の Serial.begin() と合わせる
int SERIAL_CLICK_DEBOUNCE_MS = 180;

Serial arduinoSerial;
boolean serialClickQueued = false;
boolean hardwareClickPending = false;
boolean hasReceivedSerialClick = false;
int serialLastClickAt = 0;
final Object serialClickLock = new Object();

void setupSerialInput() {
  String[] ports = Serial.list();
  println("利用可能なシリアルポート:");
  printArray(ports);

  if (ports.length == 0) {
    println("Arduino が見つかりません。接続後にスケッチを再起動してください。");
    return;
  }

  String portName = SERIAL_PORT_NAME;
  if (portName.length() == 0) {
    portName = ports[0];
  }

  try {
    arduinoSerial = new Serial(this, portName, SERIAL_BAUD_RATE);
    arduinoSerial.clear();
    println("Arduino 接続: " + portName + " / " + SERIAL_BAUD_RATE + " baud");
  } catch (RuntimeException error) {
    println("シリアル接続に失敗しました: " + portName);
    println(error.getMessage());
  }
}

boolean isArduinoConnected() {
  return arduinoSerial != null;
}

// Arduino 側から Serial.println(1) または Serial.write(1) を受信する
void serialEvent(Serial source) {
  while (source.available() > 0) {
    int received = source.read();
    if (received == '1' || received == 1) {
      int now = millis();
      if (!hasReceivedSerialClick
          || now - serialLastClickAt >= SERIAL_CLICK_DEBOUNCE_MS) {
        synchronized (serialClickLock) {
          serialClickQueued = true;
        }
        serialLastClickAt = now;
        hasReceivedSerialClick = true;
      }
    }
  }
}

// シリアルイベントからのクリック処理は描画スレッドで行う
void beginSerialInputFrame() {
  synchronized (serialClickLock) {
    hardwareClickPending = serialClickQueued;
    serialClickQueued = false;
  }

  if (hardwareClickPending) {
    handlePointerClick();
  }
}
