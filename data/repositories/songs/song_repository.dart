import '../../../model/songs/song.dart';

abstract class SongRepository {
  Future<List<Song>> getSongs();

  Future<Song?> fetchSongById(String id);
}
