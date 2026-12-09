import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/features/favorites/viewmodels/add_to_favorite_view_model.dart';

class AddToFavorite extends StatelessWidget {
  final bool isLoading;

  const AddToFavorite({
    super.key,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          )
        : const Icon(Icons.favorite_border);
  }
}