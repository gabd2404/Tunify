import 'package:flutter/material.dart';
import 'package:flutter_in_app_pip/flutter_in_app_pip.dart';

//Singleton instance of PictureInPicture
class PipService {
  PipService._();

  static final PipService instance = PipService._();

  bool get isActive => PictureInPicture.isActive;

  void start({
    required Widget child,
    VoidCallback? onClose,
  }) {
    PictureInPicture.startPiP(
      pipWidget: PiPWidget(
        child: child,
        onPiPClose: () {
          onClose?.call();
        },
      ),
    );
  }

  void stop() {
    PictureInPicture.stopPiP();
  }

  void update({
    double width = 256,
    double height = 144,
  }) {
    PictureInPicture.updatePiPParams(
      pipParams: PiPParams(
        pipWindowWidth: width,
        pipWindowHeight: height,
        movable: true,
        resizable: false,
        initialCorner: PIPViewCorner.bottomRight,
      ),
    );
  }
}