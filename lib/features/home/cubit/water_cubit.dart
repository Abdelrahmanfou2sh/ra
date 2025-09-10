import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:s/features/home/cubit/water_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WaterCubit extends Cubit<WaterState> {
  WaterCubit() : super(WaterState(waterIntake: 0, goal: 2000)) {
    _loadInitialData();
  }
  Future<void> _loadInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    final waterIntake = prefs.getInt('waterIntake') ?? 0;
    emit(state.copyWith(waterIntake: waterIntake));
  }

  Future<void> _saveData(int currentWaterIntake) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('waterIntake', currentWaterIntake);
  }

  void addWater(int amount) async {
    final newIntake = min(state.waterIntake + amount, state.goal);
    emit(state.copyWith(waterIntake: newIntake));
    await _saveData(newIntake);
  }

  void resetWater() async {
    emit(state.copyWith(waterIntake: 0));
    await _saveData(0);
  }
}
