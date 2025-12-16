import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_instagram_clone/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:flutter_instagram_clone/features/home/presentation/components/My_drawer_tile.dart';
import 'package:flutter_instagram_clone/features/profile/presentation/pages/Profile_Page.dart';
import 'package:flutter_instagram_clone/features/search/presentation/pages/search_page.dart';
import 'package:flutter_instagram_clone/features/settings/pages/settings_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,

      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              // logo
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0),
                child: Icon(
                  Icons.person,

                  size: 80,

                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              Divider(color: Theme.of(context).colorScheme.secondary),
              // home tile
              MyDrawerTile(
                title: "HOME",
                icon: Icons.home,
                onTap: () => Navigator.of(context).pop(),
              ),

              // profile tile
              MyDrawerTile(
                title: "PROFILE",
                icon: Icons.person,
                onTap: () {
                  //pop menu
                  Navigator.of(context).pop();

                  // get current user id
                  final user = context.read<AuthCubit>().currentUser;
                  String? uid = user!.uid;

                  // to profile
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(uid: uid),
                    ), // MaterialPageRoute
                  );
                },
              ),

              // search tile
              MyDrawerTile(
                title: "SEARCH",
                icon: Icons.search,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchPage()),
                ),
              ),

              // settings tile
              MyDrawerTile(
                title: "SETTINGS",
                icon: Icons.settings,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                ),
              ),
              const Spacer(),
              // logout tile
              MyDrawerTile(
                title: "LOGOUT",
                icon: Icons.login,
                onTap: () => context.read<AuthCubit>().logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
