import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/screens/WebViewScreen.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:news_app/demo/demo_news_repository.dart';
import 'package:news_app/Repostiry/Local/Home_Local_Repo.dart';
import 'package:news_app/Repostiry/Remot/Home_Remot_Repo.dart';
import 'package:news_app/bloc/cubit.dart';
import 'package:news_app/theming/Dark.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:news_app/theming/bloc/cubit.dart';
import 'package:news_app/theming/bloc/states.dart';

import 'bloc/Observer.dart';
import 'core/internet_checker.dart';
import 'di.dart';
import 'model/News_adpater.dart';
import 'model/sourse_adpater.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (isDemoMode) {
    final demoRepo = DemoNewsRepository();
    getIt.registerSingleton<HomeRemoteRepo>(demoRepo);
    getIt.registerSingleton<HomeLocalRepo>(demoRepo);
    getIt.registerFactory<HomeCubit>(() => HomeCubit(demoRepo, demoRepo));
  } else {
    InternetConnectivity().initialize();
    configureDependencies();
  }
  Bloc.observer = MyBlocObserver();
  if (!isDemoMode) {
    await Hive.initFlutter();
    Hive.registerAdapter(SourseResponseAdapter());
    Hive.registerAdapter(SourcesAdapter());
    Hive.registerAdapter(NewsDataResponseAdapter());
    Hive.registerAdapter(ArticlesAdapter());
    Hive.registerAdapter(SourceAdapter());
  }

  runApp(
    BlocProvider(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeStates>(
        builder: (context, state) {
          return MyApp();
        },
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News – Demo',
      theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
      themeMode: context.watch<ThemeCubit>().baseColor is DarkMode
          ? ThemeMode.dark : ThemeMode.light,
      builder: (context, child) {
        if (!kIsWeb) return child!;
        return LayoutBuilder(builder: (context, constraints) {
          final width = constraints.maxWidth > 460 ? 460.0 : constraints.maxWidth;
          return ColoredBox(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Center(child: SizedBox(
              width: width,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(size: Size(width, constraints.maxHeight)),
                child: child!,
              ),
            )),
          );
        });
      },
      routes: {
        home_screen.routeNamed: (context) => home_screen(),
        WebViewScreen.routeName: (context) => WebViewScreen(),
      },
    );
  }
}
