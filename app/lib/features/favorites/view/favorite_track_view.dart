import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/favorites/viewmodels/favorite_view_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/view/components/track_card_widget.dart';

class FavoriteTrackView extends StatefulWidget {
  FavoriteTrackView({super.key});

  @override
  State<FavoriteTrackView> createState() => _FavoriteStateTrackView();
}

class _FavoriteStateTrackView extends State<FavoriteTrackView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<FavoriteViewModel>().fetchFavorites();
    });
  }
  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: AppBarModel(title: 'I tuoi brani', centerTitle: false, backBtn: true),
      isVisibleMenu: true,
      myWidget: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Consumer<FavoriteViewModel>(
                builder: (context, vm, child) {
                  if (vm.loading) {
                    return CircularProgressIndicator(
                      color: progressCircularColor,
                    );
                  }

                  if (vm.error != null) {
                    ToastBarHelper().error(message: vm.error!.message);
                    vm.error = null;
                    return SizedBox.shrink();
                  }

                  if(vm.result == null) {
                    return CircularProgressIndicator(
                      color: progressCircularColor,
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 0,
                      vertical: 5,
                    ),
                    shrinkWrap: true,
                    physics: ClampingScrollPhysics(),
                    itemCount: vm.result!.tracks.length,
                    itemBuilder: (context, index) {
                      return TrackCardWidget(track: vm.result!.tracks[index]);
                    },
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
