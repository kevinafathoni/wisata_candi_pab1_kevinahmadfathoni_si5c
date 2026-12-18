import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/profile_info_item.dart';
import 'sign_in_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Nama lengkap belum punya provider (nanti diisi dari data sign up)
  final String fullName = '';

  @override
  Widget build(BuildContext context) {
    // watch: tampilan ikut berubah saat provider memanggil notifyListeners()
    final auth = context.watch<AuthProvider>();
    final favoriteCount = context.watch<FavoriteProvider>().count;
    final isDark = context.watch<ThemeProvider>().isDark;

    return Scaffold(
      body: Stack(
        children: [
          // Latar ungu di belakang
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),
          // Isi layar di depan
          SingleChildScrollView(
            child: Column(
              children: [
                // ProfileHeader (foto profil)
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 200 - 50),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.deepPurple,
                              width: 2,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'lib/images/placeholder_image.png',
                            ),
                          ),
                        ),
                        if (auth.isSignedIn)
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.deepPurple[50],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      // ProfileInfo (info pengguna)
                      ProfileInfoItem(
                        icon: Icons.lock,
                        label: 'Pengguna',
                        value: auth.username,
                        iconColor: Colors.amber,
                      ),
                      const SizedBox(height: 4),
                      Divider(color: Colors.deepPurple[100]),
                      const SizedBox(height: 4),
                      ProfileInfoItem(
                        icon: Icons.person,
                        label: 'Nama',
                        value: fullName,
                        showEditIcon: auth.isSignedIn,
                        onEditPressed: () => debugPrint('Icon edit ditekan'),
                        iconColor: Colors.blue,
                      ),
                      const SizedBox(height: 4),
                      Divider(color: Colors.deepPurple[100]),
                      const SizedBox(height: 4),
                      ProfileInfoItem(
                        icon: Icons.favorite,
                        label: 'Favorit',
                        value: favoriteCount > 0 ? '$favoriteCount' : '',
                        iconColor: Colors.red,
                      ),

                      // ProfileActions (tombol sign in/out)
                      const SizedBox(height: 4),
                      Divider(color: Colors.deepPurple[100]),
                      const SizedBox(height: 20),
                      auth.isSignedIn
                          ? TextButton(
                              onPressed: () {
                                // read: aksi, bukan untuk menampilkan
                                context.read<AuthProvider>().signOut();
                                // Latihan mandiri 3: favorit ikut dikosongkan
                                context.read<FavoriteProvider>().clearAll();
                              },
                              child: const Text('Sign Out'),
                            )
                          : TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SignInScreen(),
                                  ),
                                );
                              },
                              child: const Text('Sign In'),
                            ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Tombol ganti tema gelap/terang (tantangan latihan mandiri)
          Positioned(
            top: 40,
            right: 8,
            child: IconButton(
              onPressed: () => context.read<ThemeProvider>().toggle(),
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
