/// Menu category used by the Bayesian Network risk model.
///
/// Per proposal, egg-based or coconut-milk dishes carry high spoilage risk.
enum MenuType {
  normal,
  eggOrCoconutMilk,
}

/// Holding temperature category used by the Bayesian Network risk model.
enum TemperatureLevel {
  hot,
  warm,
  ambient,
}

/// Input parameters for a single optimization / evaluation scenario.
class ScenarioConfig {
  const ScenarioConfig({
    required this.vehicleCount,
    required this.vehicleCapacity,
    required this.isTrafficJam,
    required this.menuType,
    required this.temperatureLevel,
  });

  final int vehicleCount;
  final int vehicleCapacity;
  final bool isTrafficJam;
  final MenuType menuType;
  final TemperatureLevel temperatureLevel;
}
