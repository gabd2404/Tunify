import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/components/custom_alert_dialog.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/profile/models/profile_model.dart';
import 'package:tunify_app/features/profile/viewmodels/profile_view_model.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key});

  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool _errorShown = false;
  Session _session = Session();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().fetchProfileInfo();
    });
  }

  Widget _buildProfileInfo(ProfileModel? profileInfo) {
    return Column(
      children: [
        SizedBox(height: 50),
        Center(
          child: Container(
            alignment: Alignment.center,
            width: 130,
            child: Image.asset('assets/img/user.png'),
          ),
        ),

        //NAME PART
        SizedBox(height: 20),
        Container(
          alignment: Alignment.topLeft,
          margin: EdgeInsets.only(left: 10, right: 10),
          child: Text(
            'Name:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),

        SizedBox(height: 5),
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(left: 10, right: 10),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: BoxBorder.all(color: Colors.blue),
          ),
          child: Text(profileInfo!.name),
        ),

        //EMAIL PART
        SizedBox(height: 20),
        Container(
          alignment: Alignment.topLeft,
          margin: EdgeInsets.only(left: 10, right: 10),
          child: Text(
            'Email:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),

        SizedBox(height: 5),
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(left: 10, right: 10),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: BoxBorder.all(color: Colors.blue),
          ),
          child: Text(profileInfo.name),
        ),

        SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(5),
          ),
          width: double.infinity,
          margin: EdgeInsets.only(left: 10, right: 10),
          padding: EdgeInsets.all(15),
          child: GestureDetector(
            onTap: () {
              _session.logout();
              context.go('/signin');
            },
            child: Text(
              'Esci',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: AppBarModel(title: 'Profilo', centerTitle: true, backBtn: true),
      isVisibleMenu: false,
      myWidget: SingleChildScrollView(
        child: SafeArea(
          child: Consumer<ProfileViewModel>(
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

              if (vm.result == null) {
                return SizedBox.shrink();
              }

              return Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(30),
                    margin: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: secondaryBackColor,
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 100,
                          child: Image.asset('assets/img/user.jpg'),
                        ),

                        SizedBox(height: 10),
                        Text(
                          vm.result!.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text('Vuoi Uscire?'),
                            content: const Text(
                              'Sei sicuro di voler uscire dall account',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  _session.logout();
                                  context.go('/signin');
                                },
                                child: Text('Si'),
                              ),
                              TextButton(
                                onPressed: () => context.pop(),
                                child: Text('No'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(20),
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: secondaryBackColor,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 8,
                        children: [
                          Text(
                            'Esci',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          Icon(Icons.exit_to_app),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
