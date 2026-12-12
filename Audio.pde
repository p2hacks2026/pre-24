SoundFile menuBgm;
SoundFile gameBgm;
SoundFile correctSound;
SoundFile incorrectSound;
SoundFile clickSound;
SoundFile gameClearSound;
SoundFile gameOverSound;
boolean menuBgmPlaying = false;
boolean gameBgmPlaying = false;
String lastResultSoundState = "";

void setupAudio() {
  menuBgm = new SoundFile(this, "BGM.mp3");
  gameBgm = new SoundFile(this, "game.mp3");
  correctSound = new SoundFile(this, "correct.mp3");
  incorrectSound = new SoundFile(this, "incorrect.mp3");
  clickSound = new SoundFile(this, "push.mp3");
  gameClearSound = new SoundFile(this, "GAMECLEAR.mp3");
  gameOverSound = new SoundFile(this, "GAMEOVER.mp3");

  menuBgm.amp(0.35);
  gameBgm.amp(0.35);
  correctSound.amp(0.8);
  incorrectSound.amp(0.8);
  clickSound.amp(0.8);
  gameClearSound.amp(0.9);
  gameOverSound.amp(0.9);
}

void updateAudioForState() {
  updateResultSound();

  boolean isMenu = gameState.equals("TITLE")
    || gameState.equals("SELECT")
    || gameState.equals("EXPLAIN")
    || gameState.equals("VERSUS");

  if (isMenu && !menuBgmPlaying) {
    menuBgm.loop();
    menuBgmPlaying = true;
  } else if (!isMenu && menuBgmPlaying) {
    menuBgm.stop();
    menuBgmPlaying = false;
  }

  boolean isGame = gameState.equals("GAME1")
    || gameState.equals("GAME2")
    || gameState.equals("GAME3");
  boolean isActiveGameplay = isGame && !game1Paused
    && !game1GameClear && !game1GameOver;
  if (isActiveGameplay && !gameBgmPlaying) {
    gameBgm.loop();
    gameBgmPlaying = true;
  } else if (!isActiveGameplay && gameBgmPlaying) {
    gameBgm.stop();
    gameBgmPlaying = false;
  }
}

void updateResultSound() {
  boolean isGame = gameState.equals("GAME1")
    || gameState.equals("GAME2")
    || gameState.equals("GAME3");

  if (!isGame || (!game1GameClear && !game1GameOver)) {
    lastResultSoundState = "";
    return;
  }

  String resultState = gameState + (game1GameClear ? "_CLEAR" : "_OVER");
  if (resultState.equals(lastResultSoundState)) return;

  lastResultSoundState = resultState;
  if (game1GameClear) {
    gameClearSound.stop();
    gameClearSound.play();
  } else {
    gameOverSound.stop();
    gameOverSound.play();
  }
}

void playClickSound() {
  clickSound.play();
}

void playCorrectSound() {
  correctSound.play();
}

void playIncorrectSound() {
  incorrectSound.play();
}
