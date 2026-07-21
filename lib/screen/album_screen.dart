import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:modul_4_7_5_vazifa/config/images.dart';
import 'package:modul_4_7_5_vazifa/screen/components/header.dart';
import 'package:modul_4_7_5_vazifa/screen/components/search_field.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  final TextEditingController _controller=TextEditingController();
  @override
  void initState() {
    _controller.addListener((){});
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:  AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(padding: EdgeInsets.only(left: 30),icon:Icon(Icons.menu,size: 35,), onPressed: () { },),
        actions: [
          Container(
            padding: EdgeInsets.only(right: 30),
            height: 50,
            width: 80,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(50),),
              clipBehavior: Clip.antiAlias,
              child: Image.network(AppImages.rndmPerson,fit: BoxFit.cover,),
            ),
          )
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(),
          SearchField(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: SingleChildScrollView(
                child: StaggeredGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,

                  children: [
                    StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1.5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[0],fit: BoxFit.cover,)
                        )),StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[1],fit: BoxFit.cover,)
                        )),StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1.5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[2],fit: BoxFit.cover,)
                        )),StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[3],fit: BoxFit.cover,)
                        )),StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[4],fit: BoxFit.cover,)
                        )),StaggeredGridTile.count(
                        crossAxisCellCount: 1,
                        mainAxisCellCount: 1.5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(images[5],fit: BoxFit.cover,)
                        )),

                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
