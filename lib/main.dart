import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'ui/screen/home_screen.dart';
import 'service/pet_service.dart';
import 'service/todo_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PetService()),
        ChangeNotifierProxyProvider<PetService, TodoService>(
          create: (context) => TodoService(context.read<PetService>()),
          update: (_, petService, todoService) =>
              todoService ?? TodoService(petService),
        ),
      ],
      child: ScreenUtilInit(
        minTextAdapt: true,
        ensureScreenSize: true,
        enableScaleText: () => true,
        fontSizeResolver: (fontSize, instance) =>
            FontSizeResolvers.radius(fontSize, instance),
        splitScreenMode: false,
        child: MaterialApp(
          title: 'Task Pet',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
