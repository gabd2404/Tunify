import 'package:flutter/foundation.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/favorites/services/favorite_service.dart';

class AddToFavoriteViewModel extends ChangeNotifier {
  FavoriteService _favoriteService = FavoriteService();
  int? result;
  bool _loading = false;

  ErrorModel? error;

  bool get loading => _loading;

  final Map<int, ValueNotifier<bool>> _loadingItems = {};
  final List<int> addedItems = [];

  Map<int, ValueNotifier<bool>> get loadingItems => _loadingItems;

  ValueNotifier<bool> loadingFor(int itemId) {
    return _loadingItems.putIfAbsent(
      itemId,
      () => ValueNotifier<bool>(false),
    );
  }

  Future<void> favoriteAdd(int itemId, String itemType) async {
    final loading = loadingFor(itemId);

    if (loading.value) return;

    loading.value = true;
    error = null;
    result = null;

    try {
      result = await _favoriteService.addToFavorite(
        itemId,
        itemType,
      );
      addedItems.add(itemId);
    } catch (e) {
      error = ErrorModel(500, e.toString());
    } finally {
      loading.value = false;
    }
  }

  Future<void> favoriteRemove(int itemId, String itemType) async {
    final loading = loadingFor(itemId);

    if (loading.value) return;

    loading.value = true;
    error = null;
    result = null;

    try {
      result = await _favoriteService.delFromFavorite(
        itemId,
        itemType,
      );
    } catch (e) {
      error = ErrorModel(500, e.toString());
    } finally {
      loading.value = false;
    }
  }
}