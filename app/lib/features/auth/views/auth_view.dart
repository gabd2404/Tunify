import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/services/app_info_service.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/auth/viewmodels/auth_view_model.dart';
import 'package:tunify_app/features/home/views/home_view.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  bool _errorShown = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController pswController = TextEditingController();
  AuthViewModel authViewModel = AuthViewModel();
  AppInfoService appInfo = AppInfoService();

  Widget _emailInput(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsetsGeometry.all(10),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: BoxBorder.all(color: borderColor),
                ),
                child: TextFormField(
                  style: TextStyle(color: Colors.white),
                  controller: emailController,
                  decoration: InputDecoration.collapsed(
                    hintText: "Inserisci un email",
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pswInput(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsetsGeometry.all(10),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: BoxBorder.all(color: borderColor),
                ),
                child: TextFormField(
                  style: TextStyle(color: Colors.white),
                  controller: pswController,
                  decoration: InputDecoration.collapsed(
                    hintText: "Inserisci una password",
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _btnSubmit(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (_, vm, _) {
        if (vm.loading) {
          return CircularProgressIndicator(color: progressCircularColor);
        }

        if (vm.error != null) {
          ToastBarHelper().error(message: vm.error!.message);
          vm.error = null;
          //  return SizedBox.shrink();
        }

        if (vm.success) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              context.go('/home');
            }
          });
        }

        return Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (emailController.text == '' ||
                          pswController.text == '') {
                        ToastBarHelper().error(
                          message:
                              "Perfavore inserisci un username o una passowrd",
                        );
                        vm.error = null;
                        return;
                      }

                      vm.doSignin(
                        emailController.text,
                        pswController.text,
                        appInfo.androidInfo?.model,
                      );
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: btnColor
                      ),
                      child: Text(
                        'Accedi',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: btnTxtColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: null,
      isVisibleMenu: false,
      myWidget: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          SizedBox(
                            width: 200,
                            child: Center(
                              child: Image.asset(
                                'assets/img/logo.png',
                                scale: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  //INPUT GROUP
                  SizedBox(height: 50),
                  _emailInput(context),

                  _pswInput(context),

                  _btnSubmit(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
