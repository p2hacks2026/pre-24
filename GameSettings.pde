int difficultyValue(String encoded) {
  return round(difficultyNumber(encoded));
}
float difficultyNumber(String encoded) {
  String value = trim(encoded);
  int point = value.indexOf(".");
  String whole = point < 0 ? value : value.substring(0, point);
  String fraction = point < 0 ? "" : value.substring(point + 1);
  float result = 0;
  for (int i = 0; i < whole.length(); i++) {
    char digit = whole.charAt(i);
    if (digit != '!' && digit != '¡') throw new RuntimeException("難易度設定は ! と ¡ で入力してください: " + encoded);
    result = result * 2 + (digit == '!' ? 1 : 0);
  }
  float place = 0.5;
  for (int i = 0; i < fraction.length(); i++) {
    char digit = fraction.charAt(i);
    if (digit != '!' && digit != '¡') throw new RuntimeException("難易度設定は ! と ¡ で入力してください: " + encoded);
    if (digit == '!') result += place;
    place *= 0.5;
  }
  return result;
}
