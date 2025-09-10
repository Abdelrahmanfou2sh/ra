class WaterState {
  final int waterIntake; // in milliliters
  final int goal; // in milliliters

  WaterState({required this.waterIntake, required this.goal});

  double get progress {
    return waterIntake / goal;
  }

  WaterState copyWith({int? waterIntake, int? goal}) {
    return WaterState(
      waterIntake: waterIntake ?? this.waterIntake,
      goal: goal ?? this.goal,
    );
  }
}
