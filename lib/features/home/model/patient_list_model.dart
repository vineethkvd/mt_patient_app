class PatientListModel {
  bool status;
  String message;
  List<Patient> patient;

  PatientListModel({
    this.status = false,
    this.message = '',
    this.patient = const [],
  });

  factory PatientListModel.fromJson(Map<String, dynamic> json) {
    return PatientListModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      patient: (json['patient'] as List<dynamic>? ?? [])
          .map((e) => Patient.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'patient': patient.map((e) => e.toJson()).toList(),
  };
}

class Patient {
  int id;
  List<PatientdetailsSet> patientdetailsSet;
  Branch branch;
  String user;
  String payment;
  String name;
  String phone;
  String address;
  int price;
  int totalAmount;
  int discountAmount;
  int advanceAmount;
  int balanceAmount;
  String dateNdTime;
  bool isActive;
  String createdAt;
  String updatedAt;

  Patient({
    this.id = 0,
    this.patientdetailsSet = const [],
    Branch? branch,
    this.user = '',
    this.payment = '',
    this.name = '',
    this.phone = '',
    this.address = '',
    this.price = 0,
    this.totalAmount = 0,
    this.discountAmount = 0,
    this.advanceAmount = 0,
    this.balanceAmount = 0,
    this.dateNdTime = '',
    this.isActive = false,
    this.createdAt = '',
    this.updatedAt = '',
  }) : branch = branch ?? Branch();

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] ?? 0,
      patientdetailsSet: (json['patientdetails_set'] as List<dynamic>? ?? [])
          .map((e) => PatientdetailsSet.fromJson(e as Map<String, dynamic>))
          .toList(),
      branch: json['branch'] != null
          ? Branch.fromJson(json['branch'] as Map<String, dynamic>)
          : Branch(),
      user: json['user'] ?? '',
      payment: json['payment'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      price: json['price'] ?? 0,
      totalAmount: json['total_amount'] ?? 0,
      discountAmount: json['discount_amount'] ?? 0,
      advanceAmount: json['advance_amount'] ?? 0,
      balanceAmount: json['balance_amount'] ?? 0,
      dateNdTime: json['date_nd_time'] ?? '',
      isActive: json['is_active'] ?? false,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'patientdetails_set': patientdetailsSet.map((e) => e.toJson()).toList(),
    'branch': branch.toJson(),
    'user': user,
    'payment': payment,
    'name': name,
    'phone': phone,
    'address': address,
    'price': price,
    'total_amount': totalAmount,
    'discount_amount': discountAmount,
    'advance_amount': advanceAmount,
    'balance_amount': balanceAmount,
    'date_nd_time': dateNdTime,
    'is_active': isActive,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}

class PatientdetailsSet {
  int id;
  String male;
  String female;
  int patient;
  int treatment;
  String treatmentName;

  PatientdetailsSet({
    this.id = 0,
    this.male = '',
    this.female = '',
    this.patient = 0,
    this.treatment = 0,
    this.treatmentName = '',
  });

  factory PatientdetailsSet.fromJson(Map<String, dynamic> json) {
    return PatientdetailsSet(
      id: json['id'] ?? 0,
      male: json['male'] ?? '',
      female: json['female'] ?? '',
      patient: json['patient'] ?? 0,
      treatment: json['treatment'] ?? 0,
      treatmentName: json['treatment_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'male': male,
    'female': female,
    'patient': patient,
    'treatment': treatment,
    'treatment_name': treatmentName,
  };
}

class Branch {
  int id;
  String name;
  int patientsCount;
  String location;
  String phone;
  String mail;
  String address;
  String gst;
  bool isActive;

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

  Map<String, dynamic> toJson() => {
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