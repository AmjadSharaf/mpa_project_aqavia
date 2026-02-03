import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/hive_flutter.dart';
import 'package:project/core/di/injection_container.dart' as di;
import 'package:project/features/user/Presentation/manager/user_cubit.dart';
import 'package:project/features/user/Presentation/view/user_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => di.sl<UserCubit>()..fetchUser(1),

        child: UserScreen(),
      ),
    );
  }
}
