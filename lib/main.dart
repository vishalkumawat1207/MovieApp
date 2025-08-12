
import '../../core/utilities/imports.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeViewModel.instance()),
        ChangeNotifierProvider(create: (context) => MovieDetailsViewModel.instance()),
        ChangeNotifierProvider(create: (context) => ThemeProvider.instance()),
        ChangeNotifierProvider(create: (context) => DownloadViewModel.instance()),
        ChangeNotifierProvider(create: (context) => ProfileViewModel.instance()),
        ChangeNotifierProvider(create: (context) => SearchViewModel.instance()),
        ChangeNotifierProvider(create: (context) => BookmarksViewModel.instance()),
      ],
      child: const MovieDatabaseApplication(),
    ),
  );
}

class MovieDatabaseApplication extends StatelessWidget {
  const MovieDatabaseApplication({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/home': (_) => const HomeScreen(),
        '/search': (_) => const SearchScreen(),
        '/downloads': (_) => const DownloadsScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/bookmarks': (_) => const BookmarksPage(),
      },
    );
  }
}
