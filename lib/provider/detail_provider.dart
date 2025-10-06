import 'package:flutter/material.dart';
import 'package:online_image_classification/data/api/api_service.dart';
import 'package:online_image_classification/static/detail_result_state.dart';

class DetailProvider extends ChangeNotifier {
  final ApiService _service;

  DetailProvider(this._service);

  DetailResultState _resultState = DetailNoneResultState();

  DetailResultState get resultState => _resultState;

  Future<void> fetchDetailFood(String name) async {
    try {
      _emit(DetailLoadingResultState());

      final result = await _service.getFoodDetail(name);
      if (result.meals.isEmpty) {
        _emit(DetailErrorResultState("Data tidak ditemukan"));
      } else {
        _emit(DetailLoadedResultState(result.meals));
      }
    } catch (e) {
      _emit(DetailErrorResultState("Oops! Terjadi kesalahan."));
    }
  }

  void _emit(DetailResultState state) {
    _resultState = state;
    notifyListeners();
  }
}
