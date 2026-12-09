import 'package:flutter/material.dart';
import 'package:flutter_in_app_pip/flutter_in_app_pip.dart';
import 'package:flutter_in_app_pip/pip_material_app.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/services/app_info_service.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/features/albums/viewmodels/album_view_model.dart';
import 'package:tunify_app/features/albums/views/album_detail_view.dart';
import 'package:tunify_app/features/artists/viewmodels/artist_view_model.dart';
import 'package:tunify_app/features/artists/views/artist_detail_view.dart';
import 'package:tunify_app/features/auth/viewmodels/auth_view_model.dart';
import 'package:tunify_app/features/auth/views/auth_view.dart';
import 'package:tunify_app/features/config/viewmodels/config_view_model.dart';
import 'package:tunify_app/features/config/views/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tunify_app/features/favorites/view/favorite_track_view.dart';
import 'package:tunify_app/features/favorites/view/favorite_view.dart';
import 'package:tunify_app/features/favorites/viewmodels/add_to_favorite_view_model.dart';
import 'package:tunify_app/features/favorites/viewmodels/favorite_view_model.dart';
import 'package:tunify_app/features/home/viewmodels/home_view_model.dart';
import 'package:tunify_app/features/home/views/home_view.dart';
import 'package:tunify_app/features/player/services/pip_service.dart';
import 'package:tunify_app/features/player/services/player_service.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/profile/services/profile_service.dart';
import 'package:tunify_app/features/profile/viewmodels/profile_view_model.dart';
import 'package:tunify_app/features/profile/views/profile_view.dart';
import 'package:tunify_app/features/search/viewmodels/search_view_model.dart';
import 'package:tunify_app/features/search/views/search_view.dart';
import 'package:tunify_app/features/tracks/viewmodels/track_view_model.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInfoService().init();
  await AuthViewModel().init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConfigViewModel()),
        ChangeNotifierProvider(create: (_) {
          AuthViewModel auth = AuthViewModel();
          auth.init();
          return auth;

        }),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => SearchViewModel()),
        ChangeNotifierProvider(create: (_) => AlbumViewModel()),
        ChangeNotifierProvider(create: (_) => ArtistViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
        ChangeNotifierProvider(create: (_) => TrackViewModel()),
        ChangeNotifierProvider(create: (_) => AddToFavoriteViewModel()),
        ChangeNotifierProvider(create: (_) => FavoriteViewModel()),
        ChangeNotifierProvider(create: (_) => PlayerService.instance),


      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  GoRouter? _router;
  GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

    final vm = context.read<AuthViewModel>();
    _router = GoRouter(
      initialLocation: '/',
      refreshListenable: vm,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => SplashView(),
        ),

        GoRoute(
          path: '/signin',
          builder: (context, state) => AuthView(),
        ),
  
        GoRoute(
          path: '/home',
          builder: (context, state)  => HomeView(),
        ),

        GoRoute(
          path: '/profile',
          builder: (context, state)  => ProfileView(),
        ),

        GoRoute(
          path: '/search',
          builder: (context, state)  => SearchView(),
        ),

        GoRoute(
          path: '/favorites',
          builder: (context, state)  => FavoriteView(),
        ),

        GoRoute(
          name: 'favoriteTracks',
          path: '/favoriteTracks',
          builder: (context, state)  => FavoriteTrackView(),
        ),



        GoRoute(
          name: 'album',
          path: '/album/:albumId',
          builder: (BuildContext context, GoRouterState state) {
            final albumID = state.pathParameters['albumId'];
            return AlbumDetailView(
              albumId: int.parse(albumID!),
            );
          },
        ),

        GoRoute(
          name: 'artist',
          path: '/artist/:artistId',
          builder: (BuildContext context, GoRouterState state) {
            final artistID = state.pathParameters['artistId'];
            return ArtistDetailView(
              artistId: int.parse(artistID!),
            );
          },
        ),

        // GoRoute(
        //   name: 'player',
        //   path: '/player',
        //   builder: (BuildContext context, GoRouterState state) {
        //     final trackName = state.uri.queryParameters['track_name'];
        //     final trackYoutubeId = state.uri.queryParameters['track_youtube_id'];
        //     return PlayerView(
        //       trackName: trackName,
        //       trackYoutubeId: trackYoutubeId,
        //     );
        //   },
        // ),
      ]
    );
  }
  
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return PiPMaterialApp.router(
      routerConfig: _router,
      scaffoldMessengerKey: ToastBarHelper.scaffoldMessengerKey,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        brightness: Brightness.dark,
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      pipParams: PiPParams(
        initialCorner: PIPViewCorner.topRight
      ),
    );
  }
}