import 'package:flutter/material.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';

class AsyncValue<T> {
  final T? data;
  final Object? error;
  final bool isLoading;

  const AsyncValue.loading() : data = null, error = null, isLoading = true;

  const AsyncValue.data(this.data) : error = null, isLoading = false;

  const AsyncValue.error(this.error) : data = null, isLoading = false;
}

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  AsyncValue<List<Song>> _songs = const AsyncValue.loading();

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    playerState.addListener(notifyListeners);

    // init
    _init();
  }

  AsyncValue<List<Song>> get songs => _songs;

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  Future<void> _init() async {
    _songs = const AsyncValue.loading();
    notifyListeners();

    try {
      _songs = AsyncValue.data(await songRepository.getSongs());
    } catch (error) {
      _songs = AsyncValue.error(error);
    }

    notifyListeners();
  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  void start(Song song) => playerState.start(song);
  void stop(Song song) => playerState.stop();

  Future<void> reload() => _init();
}
