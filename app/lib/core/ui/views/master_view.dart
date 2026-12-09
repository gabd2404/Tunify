import 'package:flutter/material.dart';
import 'package:flutter_in_app_pip/picture_in_picture.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/components/menu_widget.dart';
import 'package:tunify_app/features/auth/viewmodels/auth_view_model.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/features/player/services/player_service.dart';
import 'package:tunify_app/features/player/views/components/controls_bar_widget.dart';
import 'package:tunify_app/features/player/views/player_view.dart';

class MasterView extends StatefulWidget {
  final Widget myWidget;
  final AppBarModel? appBar;
  final bool isVisibleMenu;
  MasterView({
    required this.myWidget,
    required this.isVisibleMenu,
    required this.appBar,
  });

  @override
  State<MasterView> createState() => _MasterViewState();
}

class _MasterViewState extends State<MasterView> {
  final List pathExcluded = ['/player'];
  @override
  Widget build(BuildContext context) {
    final vm = context.read<AuthViewModel>();

    return Scaffold(
      appBar: (widget.appBar == null)
          ? null
          : PreferredSize(
              preferredSize: Size.fromHeight(100),
              child: SafeArea(
                child: Container(
                  margin: (widget.appBar!.backBtn)
                      ? EdgeInsetsGeometry.only(
                          left: 15,
                          right: 15,
                          top: 20,
                          bottom: 10,
                        )
                      : EdgeInsetsGeometry.only(
                          left: 5,
                          right: 5,
                          top: 20,
                          bottom: 10,
                        ),
                  child: Row(
                    children: [
                      if (widget.appBar!.backBtn)
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Icon(Icons.arrow_back_ios, size: 22),
                        ),
                      SizedBox(width: 10),
                      Text(
                        widget.appBar!.title,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 23,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      backgroundColor: backgroudColor,
      body: widget.myWidget,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListenableBuilder(
            listenable: PlayerService.instance,
            builder: (context, child) {
              final service = PlayerService.instance;

              if (service.controller == null) {
                return const SizedBox.shrink();
              }

              return ControlsBarWidget(controller: service.controller!);
            },
          ),
          if(widget.isVisibleMenu) MenuWidget(),
          
        ],
      )
    );
  }
}
