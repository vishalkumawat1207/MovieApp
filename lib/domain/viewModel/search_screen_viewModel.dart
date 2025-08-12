
import '../../core/utilities/imports.dart';

class SearchViewModel extends ChangeNotifier {
  factory SearchViewModel.instance() {
    return _internal;
  }

  SearchViewModel.internal();

  static final SearchViewModel _internal = SearchViewModel.internal();

  bool isLoading = false;
  List<Movie> searchResults = [];

  void setIsLoading(bool val) {
    isLoading = val;
    notifyListeners();
  }

  void setSearchResults(List<Movie> val) {
    searchResults = val;
    notifyListeners();
  }
}
