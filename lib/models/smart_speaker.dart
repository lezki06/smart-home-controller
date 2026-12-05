import 'smart_device.dart';
import 'schedulable.dart';

class SmartSpeaker extends SmartDevice with Schedulable {
  bool isPlaying;
  int volume;
  String currentTrack;
  final List<String> trackList;
  int _currentTrackIndex;

  SmartSpeaker(
    super.name,
    super.location, {
    this.isPlaying = false,
    this.volume = 50,
    this.currentTrack = 'No track selected',
    List<String>? tracks,
  })  : trackList = tracks ??
            [
              'Lofi Hip Hop Radio',
              'Jazz Café Beats',
              'Ambient Chill Mix',
              'Deep Focus Piano',
            ],
        _currentTrackIndex = 0 {
    currentTrack = trackList[0];
  }

  SmartSpeaker.defaultSpeaker()
      : isPlaying = false,
        volume = 30,
        currentTrack = 'Chill Vibes Playlist',
        trackList = const [
          'Chill Vibes Playlist',
          'Morning Coffee Jazz',
          'Sunset Acoustic',
        ],
        _currentTrackIndex = 0,
        super.unnamed() {
    name = 'Default Speaker';
    location = 'Bedroom';
  }

  int get currentTrackIndex => _currentTrackIndex;

  void nextTrack() {
    _currentTrackIndex = (_currentTrackIndex + 1) % trackList.length;
    currentTrack = trackList[_currentTrackIndex];
  }

  void previousTrack() {
    _currentTrackIndex =
        (_currentTrackIndex - 1 + trackList.length) % trackList.length;
    currentTrack = trackList[_currentTrackIndex];
  }

  @override
  String getStatus() {
    if (isPlaying) {
      return 'Playing: $currentTrack';
    }
    return 'Paused';
  }

  @override
  void performAction() {
    isPlaying = !isPlaying;
  }
}
