class AudioSystem {
  void turnOn() => print("Audio system is turned on.");
  void setVolume(int level) => print("Audio volume is set to $level.");
  void turnOff() => print("Audio system is turned off.");
}

class VideoProjector {
  void turnOn() => print("Video projector is turned on.");
  void setResolution(String r) => print("Video resolution is set to $r.");
  void turnOff() => print("Video projector is turned off.");
}

class LightingSystem {
  void turnOn() => print("Lights are turned on.");
  void setBrightness(int level) => print("Lights brightness is set to $level.");
  void turnOff() => print("Lights are turned off.");
}

class HomeTheaterFacade {
  final AudioSystem audio;
  final VideoProjector video;
  final LightingSystem light;

  HomeTheaterFacade(this.audio, this.video, this.light);

  void startMovie() {
    print("Preparing to start the movie...");
    light.turnOn();
    light.setBrightness(5);
    audio.turnOn();
    audio.setVolume(8);
    video.turnOn();
    video.setResolution("HD");
    print("Movie started.");
  }

  void endMovie() {
    print("Shutting down movie...");
    video.turnOff();
    audio.turnOff();
    light.turnOff();
    print("Movie ended.");
  }
}

void main() {
  var audio = AudioSystem();
  var video = VideoProjector();
  var light = LightingSystem();
  var home = HomeTheaterFacade(audio, video, light);

  home.startMovie();
  print("");
  home.endMovie();
}
