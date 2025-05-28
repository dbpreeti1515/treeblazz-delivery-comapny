class VehicleInfoModel {
  final String model;
  final String licensePlate;

  VehicleInfoModel({
    required this.model,
    required this.licensePlate,
  });

  factory VehicleInfoModel.fromJson(Map<String, dynamic> json) {
    return VehicleInfoModel(
      model: json['model'] as String,
      licensePlate: json['licensePlate'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'model': model,
      'licensePlate': licensePlate,
    };
  }
  static VehicleInfoModel empty() {
    return VehicleInfoModel(
      model: '',
      licensePlate: '',
    );
  }
}
