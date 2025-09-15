class TreatmentListModel {
  bool status;
  String message;
  List<Treatment> treatments;

  TreatmentListModel({
    this.status = false,
    this.message = '',
    this.treatments = const [],
  });

  factory TreatmentListModel.fromJson(Map<String, dynamic> json) {
    return TreatmentListModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      treatments: (json['treatments'] as List<dynamic>?)
          ?.map((item) => Treatment.fromJson(item))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'treatments': treatments.map((t) => t.toJson()).toList(),
    };
  }
}

class Treatment {
  final int id;
  final List<Branch> branches;
  final String name;
  final String duration;
  final String price;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final int maleCount;
  final int femaleCount;

  Treatment({
    this.id = 0,
    this.branches = const [],
    this.name = '',
    this.duration = '',
    this.price = '',
    this.isActive = false,
    this.createdAt = '',
    this.updatedAt = '',
    this.maleCount = 0,
    this.femaleCount = 0,
  });

  factory Treatment.fromJson(Map<String, dynamic> json) {
    return Treatment(
      id: json['id'] ?? 0,
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => Branch.fromJson(e))
          .toList() ??
          [],
      name: json['name'] ?? '',
      duration: json['duration'] ?? '',
      price: json['price'] ?? '',
      isActive: json['is_active'] ?? false,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      maleCount: json['maleCount'] ?? 0,
      femaleCount: json['femaleCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'branches': branches.map((e) => e.toJson()).toList(),
      'name': name,
      'duration': duration,
      'price': price,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'maleCount': maleCount,
      'femaleCount': femaleCount,
    };
  }

  /// 👇 Manual copyWith method
  Treatment copyWith({
    int? id,
    List<Branch>? branches,
    String? name,
    String? duration,
    String? price,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
    int? maleCount,
    int? femaleCount,
  }) {
    return Treatment(
      id: id ?? this.id,
      branches: branches ?? this.branches,
      name: name ?? this.name,
      duration: duration ?? this.duration,
      price: price ?? this.price,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      maleCount: maleCount ?? this.maleCount,
      femaleCount: femaleCount ?? this.femaleCount,
    );
  }
}

class Branch {
  int id;
  String name;
  int? patientsCount;
  String location;
  String phone;
  String mail;
  String address;
  String gst;
  bool isActive;

  Branch({
    this.id = 0,
    this.name = '',
    this.patientsCount,
    this.location = '',
    this.phone = '',
    this.mail = '',
    this.address = '',
    this.gst = '',
    this.isActive = false,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      patientsCount: json['patients_count'],
      location: json['location'] ?? '',
      phone: json['phone'] ?? '',
      mail: json['mail'] ?? '',
      address: json['address'] ?? '',
      gst: json['gst'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'patients_count': patientsCount,
      'location': location,
      'phone': phone,
      'mail': mail,
      'address': address,
      'gst': gst,
      'is_active': isActive,
    };
  }
}