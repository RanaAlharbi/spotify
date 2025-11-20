import 'package:clean_architecture_bloc_pattern/core/injection.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/presentation/pages/favorites_page.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/presentation/pages/songs.dart';
import 'package:clean_architecture_bloc_pattern/features/navigation_bar/presentation/widget/bottom_nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/bottom_nav_cubit.dart';

class HomePage extends StatelessWidget {
  final String userId;
  const HomePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final pages = [ SongsPage(userId: userId), FavoritesPage(userId: userId)];

    return BlocProvider(
      create: (_) => BottomNavCubit(),
      child: BlocBuilder<BottomNavCubit, int>(
        builder: (context, currentIndex) {
          return Scaffold(
            body: pages[currentIndex],
            bottomNavigationBar: BottomNavBar(),
          );
        },
      ),
    );
  }
}
