class BranchListModel {
  final bool status;
  final String message;
  final List<Branch> branches;

  BranchListModel({
    this.status = false,
    this.message = '',
    this.branches = const [],
  });

  factory BranchListModel.fromJson(Map<String, dynamic> json) {
    return BranchListModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      branches: (json['branches'] as List<dynamic>?)
          ?.map((item) => Branch.fromJson(item as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'branches': branches.map((branch) => branch.toJson()).toList(),
    };
  }
}

class Branch {
  final int id;
  final String name;
  final int patientsCount;
  final String location;
  final String phone;
  final String mail;
  final String address;
  final String gst;
  final bool isActive;

  Branch({
    this.id = 0,
    this.name = '',
    this.patientsCount = 0,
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
      patientsCount: json['patients_count'] ?? 0,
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