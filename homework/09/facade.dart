class TV {
  void turnOn() => print("TV is ON");
  void turnOff() => print("TV is OFF");
  void setChannel(int channel) => print("TV channel set to $channel");
  void setAudioInput() => print("TV audio input set");
}

class AudioSystem {
  void turnOn() => print("Audio system is ON");
  void turnOff() => print("Audio system is OFF");
  void setVolume(int level) => print("Audio volume set to $level");
}

class DVDPlayer {
  void play() => print("DVD is PLAYING");
  void pause() => print("DVD is PAUSED");
  void stop() => print("DVD is STOPPED");
}

class GameConsole {
  void turnOn() => print("Game console is ON");
  void startGame(String name) => print("Game '$name' started");
}

class HomeTheaterFacade {
  final TV tv;
  final AudioSystem audio;
  final DVDPlayer dvd;
  final GameConsole console;

  HomeTheaterFacade(this.tv, this.audio, this.dvd, this.console);

  void startMovie() {
    print("Preparing system for MOVIE...");
    tv.turnOn();
    tv.setChannel(1);
    audio.turnOn();
    audio.setVolume(7);
    dvd.play();
  }

  void stopMovie() {
    print("Stopping MOVIE...");
    dvd.stop();
    audio.turnOff();
    tv.turnOff();
  }

  void startGaming(String gameName) {
    print("Preparing for GAMING...");
    tv.turnOn();
    audio.turnOn();
    audio.setVolume(8);
    console.turnOn();
    console.startGame(gameName);
  }

  void listenMusic() {
    print("Preparing for MUSIC...");
    tv.turnOn();
    tv.setAudioInput();
    audio.turnOn();
    audio.setVolume(5);
  }

  void setVolume(int level) {
    print("Volume changed via Facade");
    audio.setVolume(level);
  }
}

void main() {
  var facade = HomeTheaterFacade(
    TV(),
    AudioSystem(),
    DVDPlayer(),
    GameConsole(),
  );

  facade.startMovie();
  print("");

  facade.setVolume(10);
  print("");

  facade.stopMovie();
  print("");

  facade.startGaming("Cyberpunk 2077");
  print("");

  facade.listenMusic();
}
