import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/routes/pages.dart';
import 'package:intecworks/common/routes/bloc_observer.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/global.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Global.init();
  Bloc.observer = AppBlocObserver();
  runApp(const IntecWorksApp());
}

class IntecWorksApp extends StatelessWidget {
  const IntecWorksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppPages.globalBlocProviders(context),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'IntecWorks',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorSchemeSeed: AppColors.primary,
              useMaterial3: true,
              scaffoldBackgroundColor: AppColors.scaffoldBackground,
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 0,
              ),
            ),
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppPages.generateRoute,
            builder: EasyLoading.init(),
          );
        },
      ),
    );
  }
}
