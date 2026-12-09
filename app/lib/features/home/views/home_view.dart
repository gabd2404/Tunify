import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/home/viewmodels/home_view_model.dart';
import 'package:tunify_app/features/home/views/components/top_album_widget.dart';
import 'package:tunify_app/features/home/views/components/top_artist_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final Helper helper = Helper();
  bool _errorShown = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().fetchSections();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: AppBarModel(title: 'Home', centerTitle: false),
      isVisibleMenu: true,
      myWidget: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    alignment: Alignment.topLeft,
                    margin: EdgeInsets.only(left: 15, right: 15),
                    child: Text(
                      'Good ${helper.getPartOfDay()}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.topRight,
                    margin: EdgeInsets.only(left: 20, right: 20),
                    child: GestureDetector(
                      onTap: () => context.push('/profile'),
                      child: Icon(Icons.person_2_rounded),
                    ),
                  ),
                ],
              ),

              Consumer<HomeViewModel>(
                builder: (context, vm, _) {
                  if (vm.loading) {
                    return CircularProgressIndicator(
                      color: progressCircularColor,
                    );
                  }

                  if (vm.error != null) {
                    if (!_errorShown) {
                      _errorShown = true;
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        ToastBarHelper().error(message: vm.error!.message);
                      });
                    }
                    return const SizedBox.shrink();
                  }

                  return Column(
                    children: [
                      SizedBox(height: 30),
                      TopArtistWidget(vm: vm),

                      SizedBox(height: 30),
                      TopAlbumWidget(vm: vm),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
