import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/services/app_info_service.dart';
import 'package:tunify_app/core/ui/components/custom_alert_dialog.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/auth/viewmodels/auth_view_model.dart';
import 'package:tunify_app/features/auth/views/auth_view.dart';
import 'package:tunify_app/features/config/models/config_model_response.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/features/config/viewmodels/config_view_model.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tunify_app/features/home/views/home_view.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  AppInfoService appInfo = AppInfoService();
  bool _errorShown = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = context.read<ConfigViewModel>();
      await vm.fetchConfig();

      

      if(!context.mounted) return;
      
      final isAuth = context.read<AuthViewModel>().isAuthenticated;

      if(vm.config == null) return;

      final appVersion = vm.config?.appVersion as String;
      final appVersionToInt = appInfo.appVersionInt(appVersion);

      var localVersion = appInfo.packageInfo?.version as String;
      final localVersionInt = appInfo.appVersionInt(localVersion);

      if(appVersionToInt > localVersionInt) return;

      (isAuth) ? context.go('/home') : context.go('/signin');
      

    });
  }

  Future<PackageInfo> infoApp() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    return packageInfo;
  }

  Widget _checkUpdate(BuildContext context, ConfigModelResp? appData) {
    final appVersion = appData?.appVersion as String;

    final appVersionToInt = appInfo.appVersionInt(appVersion);
    List<Widget> myAction = [
      GestureDetector(
        onTap: () {
          final uri = Uri.parse(appData!.apkLink);
          launchUrl(uri);
        },
        child: Text('OK', style: TextStyle(color: Colors.white)),
      ),
    ];
    var localVersion = appInfo.packageInfo?.version as String;
    final localVersionInt = appInfo.appVersionInt(localVersion);
    if (appVersionToInt > localVersionInt) {
      return CustomAlertDialog(
        'Aggiornamento richiesto',
        'Per poter continuare a utilizzare l app devi aggiornarla',
        myAction,
      );
    }

    return SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: null,
      isVisibleMenu: false,
      myWidget: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  SizedBox(
                    width: 200,
                    child: Center(child: Image.asset('assets/img/logo.png', scale: 2)),
                  )
                ],
              ),
            ],
          ),

          Consumer<ConfigViewModel>(
            builder: (context, vm, _) {
              if (vm.loading) {
                return CircularProgressIndicator(color: progressCircularColor);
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

              if(vm.config == null) {
                return SizedBox.shrink();
              }

              return _checkUpdate(context, vm.config);
            },
          ),
        ],
      ),
    );
  }
}
