import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class Helper {

  getPartOfDay() {
    TimeOfDay now = TimeOfDay.now();
    switch(now.hour) {
      case >= 6 && <= 11:
       return "Morning";
      
      case >= 12 && <= 17:
       return "Afternoon";
      
      case >= 18 && <= 22:
       return "Evening";

      case >= 23 || >= 00:
        return "Night";
    }
  }

  loadImage(double width, String imageUrl) {
    return CachedNetworkImage(
      width: width,
      imageUrl: imageUrl,
      errorWidget: (context, url, error) => Image.asset('assets/img/default.jpg'),
    );
  }
}