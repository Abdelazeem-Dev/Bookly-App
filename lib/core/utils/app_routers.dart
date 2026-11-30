import 'package:bookly_app/featuer/home/data/presentation/view/book_details_view.dart';
import 'package:bookly_app/featuer/home/data/presentation/view/home_view.dart';
import 'package:bookly_app/featuer/splach/view_model/view/splash_view.dart';
import 'package:go_router/go_router.dart';

import '../../featuer/searh/data/presentation/view/search_view.dart';

abstract class AppRouter {
  static final kHomeView = '/HomeView';
  static final kBookDetailsView = '/BookDetailsView';
  static final kSearchView = '/SearchView';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: kHomeView, builder: (context, state) => HomeView()),
      GoRoute(path: kBookDetailsView, builder: (context, state) =>  BookDetailsView()),
      GoRoute(path: kSearchView, builder: (context, state) =>  SearchView()),

    ],
  );
}
