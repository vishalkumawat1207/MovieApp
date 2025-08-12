

import '../../core/utilities/imports.dart';
import '../../data/models/movie_detail.dart';

class MovieDetailsViewModel extends ChangeNotifier {
  factory MovieDetailsViewModel.instance() {
    return _internal;
  }

  MovieDetailsViewModel.internal();

  static final MovieDetailsViewModel _internal = MovieDetailsViewModel.internal();

  List<MovieDetail> bookmarks = [];

  void bookMarkMovie(MovieDetail movie) {
    bookmarks.add(movie);
    notifyListeners();
  }
}
