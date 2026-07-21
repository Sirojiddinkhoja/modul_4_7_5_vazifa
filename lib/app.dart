import 'package:flutter/material.dart';

import 'screen/album_screen.dart';

class UnsplashApp extends StatelessWidget {
  const UnsplashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AlbumScreen(),
    );
  }
}
