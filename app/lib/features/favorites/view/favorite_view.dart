import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/favorites/viewmodels/favorite_view_model.dart';

class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});

  @override
  State<FavoriteView> createState() => _FavoriteStateView();
}

class _FavoriteStateView extends State<FavoriteView> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<FavoriteViewModel>().fetchFavorites();
    });
  }
  @override
  Widget build(BuildContext context) {
    return MasterView(
      isVisibleMenu: true,
      appBar: AppBarModel(title: 'La tua libreria', centerTitle: false),
      myWidget: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
            

              SizedBox(height: 20),
              GestureDetector(
                onTap: () => context.push('/favoriteTracks'),
                child: Container(
                  decoration: BoxDecoration(
                    color: secondaryBackColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 50,
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(10),
                          child: Image.asset('assets/img/favorite_song.png'),
                        ),
                      ),

                      SizedBox(width: 10),
                      Text(
                        'Brani preferiti',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomRight,
                          child: Icon(Icons.arrow_forward_ios),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
