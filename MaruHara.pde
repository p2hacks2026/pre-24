import processing.sound.*;
import processing.serial.*;

final String[] DIFFICULTY_START_LIVES = {"!!"};
final String[] DIFFICULTY_DURATION_MS = {"!!!¡!¡!¡¡!!¡¡¡¡¡"};
final String[] DIFFICULTY_SPAWN_GAP = {"!¡!!¡!¡¡"};
final String[] DIFFICULTY_INITIAL_SPEED = {"!¡.¡¡!!¡¡!!¡¡!!¡¡!!", "!¡.¡¡!!¡¡!!¡¡!!¡¡!!", "!¡.¡¡!!¡¡!!¡¡!!¡¡!!"};
final String[] DIFFICULTY_MAX_SPEED = {"!¡!", "!¡!", "!¡!"};
final String[] DIFFICULTY_SPEED_RAMP = {"¡.!¡¡!!¡¡!!¡¡!!¡!¡", "¡.!¡¡!!¡¡!!¡¡!!¡!¡", "¡.!¡¡!!¡¡!!¡¡!!¡!¡"};
final String[] DIFFICULTY_SPEED_RAMP_FRAMES = {"!!!¡¡¡¡!¡¡"};
final String[] DIFFICULTY_FEVER_COMBO = {"!¡¡¡"};
final String[] DIFFICULTY_STAMP_HOLD_FRAMES = {"!¡!!¡"};
final String[] DIFFICULTY_MESSAGE_TYPE_MS = {"!¡¡!¡!!¡¡¡¡"};
final String[] DIFFICULTY_STAMP_HIT_RADIUS = {"!¡¡¡!!¡"};
final String[] DIFFICULTY_START_WAIT_MS = {"!¡¡!¡!!¡¡¡"};
final String[] DIFFICULTY_END_WAIT_MS = {"!!¡¡!¡¡¡"};

//難易度調整はまさかの！進数ですよ～～～

PFont delaFont;
PGraphics bgGrad;

// ==========================================
// ▼ 調整用パラメーター
// ==========================================
int BG_TOP_COLOR = color(255, 240, 245);
int BG_BOTTOM_COLOR = color(230, 245, 255);

float LOGO_X = 750;
float LOGO_Y = 500;
float LOGO_W = 1500;
float LOGO_H = 1000;

float TITLE_BUTTON_X = 780;
float TITLE_BUTTON_Y = 650;
String TITLE_BUTTON_LABEL = "はじめる";
float TITLE_BUTTON_LABEL_OFFSET_X = 0;
float TITLE_BUTTON_LABEL_OFFSET_Y = 0;
float TITLE_BUTTON_LABEL_SIZE = 32;
int TITLE_BUTTON_LABEL_COLOR = color(0);
float STAMP_D = 240;
int   STAMP_DASH_COUNT = 24;
float STAMP_DASH_RATIO = 0.5;
float STAMP_WEIGHT = 3.0;
int   STAMP_COLOR = color(255, 0, 0);
int   STAMP_HOVER_COLOR = color(255, 50, 0);

float HIT_RADIUS = 70;
int   WAIT_TIME_MS = 2000; // スタンプ押下からロード画面へ行くまでの時間
int   LOAD_TIME_MS = 1000; // ロード画面を表示する時間

float SPINNER_X = 1420;
float SPINNER_Y = 920;
float SPINNER_R = 30;
float currentD = STAMP_D;
float TITLE_STAMP_D = 76;
float titleStampD = TITLE_STAMP_D;
boolean titleImageGood = false;
// ==========================================

// ▼ 画面状態管理（"TITLE", "LOAD", "SELECT","EXPLAIN"）
String gameState = "TITLE";

boolean stampSuccess = false;
int stateTimer = 0;
final int TITLE_START_WAIT_MS = 1000;

void setup() {
  pixelDensity(1);
  smooth(2);
  frameRate(60);
  size(1500, 1000);
  delaFont = createFont("DelaGothicOne-Regular.ttf", 64);
  textFont(delaFont);

  loadAllImages();
  setupAudio();
  setupSerialInput();
  createGradientBg(BG_TOP_COLOR, BG_BOTTOM_COLOR);
}

void draw() {
  beginSerialInputFrame();
  switch (gameState) {
  case "TITLE":
    TITLE();
    break;
  case "SELECT":
    SELECT();
    break;
  case "EXPLAIN":
    EXPLAIN();
    break;
  case "VERSUS":
    VERSUS();
    break;
  case "GAME1":
    GAME1();
    break;
  case "GAME2":
    GAME2();
    break;
  case "GAME3":
    GAME3();
    break;
  default:
    // どのケースにも当てはまらない場合の処理（必要であれば記述）
    break;
  }
  drawClickEffects();
  updateAudioForState();
  hardwareClickPending = false;
}

// デバッグ用ショートカット：F1 TITLE / F2 SELECT / F3 EXPLAIN / F4 VERSUS
// F5-F7 GAME1-GAME3 / A-S-D 各ステージCLEAR / Z-X-C 各ステージGAME OVER
// F8/F9は現在のゲームのCLEAR/GAME OVER
void keyPressed() {
  if (key == CODED) {
    if (keyCode == java.awt.event.KeyEvent.VK_F1) {
      goToDebugScreen("TITLE");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F2) {
      goToDebugScreen("SELECT");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F3) {
      goToDebugScreen("EXPLAIN");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F4) {
      goToDebugScreen("VERSUS");
      startVersus(millis());
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F5) {
      goToDebugScreen("GAME1");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F6) {
      goToDebugScreen("GAME2");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F7) {
      goToDebugScreen("GAME3");
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F8) {
      showDebugGameResult(true);
      return;
    } else if (keyCode == java.awt.event.KeyEvent.VK_F9) {
      showDebugGameResult(false);
      return;
    }
  }

  if (key == 'a' || key == 'A') {
    showDebugGameResultForMode(0, true);
    return;
  } else if (key == 's' || key == 'S') {
    showDebugGameResultForMode(1, true);
    return;
  } else if (key == 'd' || key == 'D') {
    showDebugGameResultForMode(2, true);
    return;
  } else if (key == 'z' || key == 'Z') {
    showDebugGameResultForMode(0, false);
    return;
  } else if (key == 'x' || key == 'X') {
    showDebugGameResultForMode(1, false);
    return;
  } else if (key == 'c' || key == 'C') {
    showDebugGameResultForMode(2, false);
    return;
  }

  if (isDebugGameState()) {
    if (key == 'p' || key == 'P') {
      game1Paused = !game1Paused;
    } else if (key == 'r' || key == 'R') {
      game1Started = false;
      startGame1();
    } else if (key == ' ') {
      game1StampAt(mouseX, mouseY);
    }
  }
}

void goToDebugScreen(String targetState) {
  gameState = targetState;
  stampSuccess = false;
  stateTimer = millis();
  autoButtons.clear();
  wasMousePressed = false;
  rings.clear();
  sparks.clear();

  if (isDebugGameState()) {
    game1Started = false;
    game1Paused = false;
  }
}

void showDebugGameResult(boolean cleared) {
  int modeIndex = isDebugGameState() ? getGame1ModeIndex() : 0;
  showDebugGameResultForMode(modeIndex, cleared);
}

void showDebugGameResultForMode(int modeIndex, boolean cleared) {
  String[] gameStates = {"GAME1", "GAME2", "GAME3"};
  goToDebugScreen(gameStates[modeIndex]);
  startGame1();

  game1Starting = false;
  game1EndedAt = millis();
  game1Paused = false;
  game1GameClear = cleared;
  game1GameOver = !cleared;
  game1Lives = cleared ? 1 : 0;
}

boolean isDebugGameState() {
  return gameState.equals("GAME1")
    || gameState.equals("GAME2")
    || gameState.equals("GAME3");
}
void TITLE() {
  drawTitleBackground();
  drawTitleLogo();
  drawTitlePrompt();
  drawTitleCharacter(titleImageGood ? IMG_TITLE_GOOD : IMG_TITLE_ANGRY,
    1280, 690, 500);

  if (stampSuccess) {
    drawTitleStamp(TITLE_BUTTON_X, TITLE_BUTTON_Y, true);
    drawLoadingSpinner(SPINNER_X, SPINNER_Y);

    if (millis() - stateTimer >= TITLE_START_WAIT_MS) {
      gameState = "SELECT";
      stampSuccess = false;
      titleImageGood = false;
      stateTimer = millis();
      sparks.clear();
      rings.clear();
    }
  } else {
    drawTitleStamp(TITLE_BUTTON_X, TITLE_BUTTON_Y, false);
  }
}

void drawTitleBackground() {
  background(255);
  pushStyle();
  noStroke();
  fill(244, 235, 220);
  int spacing = 72;
  for (int row = 0, y = 34; y < height; row++, y += spacing) {
    int offset = (row % 2) * (spacing / 2);
    for (int x = 34 + offset; x < width; x += spacing) {
      ellipse(x, y, 8, 8);
    }
  }
  popStyle();
}
void drawTitleLogo() {
  PImage titleLogo = images[IMG_TITLE_LOGO];
  if (titleLogo == null) return;
  float maxWidth = 920;
  float maxHeight = 300;
  float fit = min(maxWidth / titleLogo.width, maxHeight / titleLogo.height);
  pushStyle();
  imageMode(CENTER);
  image(titleLogo, 820, 265,
    titleLogo.width * fit, titleLogo.height * fit);
  popStyle();
}

void drawTitlePrompt() {
  String prompt = "ここをタップしてスタート";
  float bubbleX = 170;
  float bubbleY = 470;
  float bubbleW = 900;
  float bubbleH = 190;
  float promptX = bubbleX + 48;
  float promptY = bubbleY + bubbleH * 0.51;

  pushStyle();
  noStroke();
  fill(224, 224, 224);
  rect(bubbleX, bubbleY, bubbleW, bubbleH, 34);
  float tailBaseY = bubbleY + bubbleH - 2;
  float tailLeftX = bubbleX + bubbleW - 180;
  float tailRightX = bubbleX + bubbleW - 100;
  float tailTipX = bubbleX + bubbleW - 118;
  beginShape();
  vertex(tailLeftX, tailBaseY);
  bezierVertex(tailLeftX + 18, tailBaseY + 8,
    tailTipX - 8, tailBaseY + 38,
    tailTipX, tailBaseY + 48);
  bezierVertex(tailTipX + 10, tailBaseY + 28,
    tailRightX - 8, tailBaseY + 10,
    tailRightX, tailBaseY);
  endShape(CLOSE);

  fill(20);
  textAlign(LEFT, CENTER);
  textSize(60);
  text(prompt, promptX, promptY);
  float periodX = promptX + textWidth(prompt);
  text("。", periodX, promptY);
  TITLE_BUTTON_X = periodX + textWidth("。") * 0.5;
  TITLE_BUTTON_Y = promptY;
  popStyle();
}

void drawTitleStamp(float x, float y, boolean pressed) {
  boolean hover = dist(mouseX, mouseY, x, y) <= TITLE_STAMP_D * 0.65;
  float targetD = hover || pressed ? TITLE_STAMP_D * 1.15 : TITLE_STAMP_D;
  titleStampD = lerp(titleStampD, targetD, 0.2);

  pushStyle();
  noFill();
  stroke(pressed ? color(220, 25, 10) : (hover ? STAMP_HOVER_COLOR : color(230, 70, 50)));
  strokeWeight(2.5);
  strokeCap(SQUARE);
  float step = TWO_PI / STAMP_DASH_COUNT;
  for (int i = 0; i < STAMP_DASH_COUNT; i++) {
    arc(x, y, titleStampD, titleStampD,
      step * i, step * (i + STAMP_DASH_RATIO));
  }
  if (pressed) {
    noStroke();
    fill(220, 25, 10);
    textAlign(CENTER, CENTER);
    textSize(48);
    text("！", x, y - 2);
  }
  popStyle();
}
void drawTitleCharacter(int imageIndex, float x, float y, float targetHeight) {
  if (imageIndex < 0 || imageIndex >= images.length
    || images[imageIndex] == null || images[imageIndex].height <= 0) return;

  PImage character = images[imageIndex];
  float targetWidth = character.width * targetHeight / character.height;
  pushStyle();
  imageMode(CENTER);
  image(character, x, y, targetWidth, targetHeight);
  popStyle();
}

void createGradientBg(int c1, int c2) {
  bgGrad = createGraphics(width, height);
  bgGrad.beginDraw();
  bgGrad.strokeWeight(1);
  for (int y = 0; y < height; y++) {
    float inter = map(y, 0, height, 0, 1);
    int c = lerpColor(c1, c2, inter);
    bgGrad.stroke(c);
    bgGrad.line(0, y, width, y);
  }
  bgGrad.endDraw();
}

void drawLogo() {
  PImage logoImg = images[IMG_LOGO];
  if (logoImg == null) return;
  pushStyle();
  imageMode(CENTER);
  if (LOGO_W <= 0 && LOGO_H <= 0) {
    image(logoImg, LOGO_X, LOGO_Y);
  } else if (LOGO_H <= 0) {
    float autoH = logoImg.height * (LOGO_W / logoImg.width);
    image(logoImg, LOGO_X, LOGO_Y, LOGO_W, autoH);
  } else {
    image(logoImg, LOGO_X, LOGO_Y, LOGO_W, LOGO_H);
  }
  popStyle();
}

void drawLoadingSpinner(float x, float y) {
  pushStyle();
  pushMatrix();
  translate(x, y);
  rotate(frameCount * 0.12);

  int dotCount = 12;
  noStroke();
  for (int i = 0; i < dotCount; i++) {
    float angle = TWO_PI / dotCount * i;
    float dx = cos(angle) * SPINNER_R;
    float dy = sin(angle) * SPINNER_R;
    float alpha = map(i, 0, dotCount - 1, 40, 255);
    float dotSize = map(i, 0, dotCount - 1, 4, 9);
    fill(100, alpha);
    ellipse(dx, dy, dotSize, dotSize);
  }
  popMatrix();
  popStyle();
}

void stampBase(float cx, float cy) {
  // 1. 当たり判定（元のサイズ STAMP_D を基準に判定すると境界でチラつきません）
  boolean isHover = dist(mouseX, mouseY, cx, cy) <= STAMP_D / 2.0;

  // 2. 目標サイズの決定と、lerp() によるなめらかな補間
  float targetD = isHover ? STAMP_D * 1.15 : STAMP_D;
  currentD = lerp(currentD, targetD, 0.15); // 0.15が変化のスピード（0.05〜0.3くらいで調整可）

  // 3. 色の設定
  stroke(isHover ? STAMP_HOVER_COLOR : STAMP_COLOR);

  noFill();
  strokeWeight(STAMP_WEIGHT);
  strokeCap(SQUARE);

  float step = TWO_PI / STAMP_DASH_COUNT;
  for (int i = 0; i < STAMP_DASH_COUNT; i++) {
    float startAngle = step * i;
    float endAngle = startAngle + step * STAMP_DASH_RATIO;
    // なめらかに変化している currentD を使って描画
    arc(cx, cy, currentD, currentD, startAngle, endAngle);
  }
}
