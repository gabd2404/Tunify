import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/search/models/search_model.dart';
import 'package:tunify_app/features/search/services/search_service.dart';

class SearchViewModel extends ChangeNotifier{
  final SearchService _searchService = SearchService();
  SearchModel? result;
  ErrorModel? error;
  bool _loading = false;
  bool get loading => _loading;

  Future<void> fetchSearchResult(String q) async{
    _loading = true;
    error = null;
    result = null;
    notifyListeners();

    try{
      result = await _searchService.search(q);
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }

    _loading = false;
    notifyListeners();
  }
}