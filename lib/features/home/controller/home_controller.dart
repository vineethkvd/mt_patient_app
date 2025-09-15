import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/utils/shared/component/widgets/custom_toast.dart';
import '../model/patient_list_model.dart';
import '../repository/home_repo.dart';

class HomeProvider extends ChangeNotifier {
  final TextEditingController searchController = TextEditingController();
  bool loading = false;
  bool isSearching = false;
  final _api = HomeRepository();

  PatientListModel? patientList;
  List<Patient>? filteredPatients;

  /// Api - get patients
  Future<void> fetchPatient({required BuildContext context}) async {
    try {
      loading = true;
      notifyListeners();
      final response = await _api.fetchPatient();
      if (response != null && response['status'] == 200) {
        patientList = PatientListModel.fromJson(response['data']);
        filteredPatients = patientList?.patient;
      } else {
        CustomToast.showCustomErrorToast(message: "Unexpected error occurred");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      CustomToast.showCustomErrorToast(message: "Failed to fetch patients");
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Search functionality
  void searchPatients(String query) {
    if (patientList == null || patientList!.patient == null) return;

    isSearching = query.isNotEmpty;

    if (query.isEmpty) {
      filteredPatients = patientList!.patient;
    } else {
      final searchQuery = query.toLowerCase();
      filteredPatients = patientList!.patient!.where((patient) {
        return _matchesSearch(patient, searchQuery);
      }).toList();
    }
    notifyListeners();
  }

  /// Clear search
  void clearSearch() {
    searchController.clear();
    isSearching = false;
    filteredPatients = patientList?.patient;
    notifyListeners();
  }

  /// Check if patient matches search query
  bool _matchesSearch(Patient patient, String query) {
    // Search in name
    if (patient.name?.toLowerCase().contains(query) == true) {
      return true;
    }

    // Search in ID
    if (patient.id?.toString().contains(query) == true) {
      return true;
    }

    // Search in treatment
    if (patient.patientdetailsSet != null &&
        patient.patientdetailsSet!.isNotEmpty) {
      final treatment = patient.patientdetailsSet!.first.treatment ?? '';
      if (treatment.toString().toLowerCase().contains(query)) {
        return true;
      }
    }

    // Search in date and time
    if (patient.dateNdTime?.toLowerCase().contains(query) == true) {
      return true;
    }

    // Search in user
    if (patient.user?.toLowerCase().contains(query) == true) {
      return true;
    }

    // Search in status
    final status = (patient.isActive ?? false) ? 'active' : 'inactive';
    if (status.contains(query)) {
      return true;
    }

    // Search in amount
    if (patient.totalAmount?.toString().contains(query) == true) {
      return true;
    }

    return false;
  }

  /// Get treatment text safely
  String getTreatmentText(Patient patient) {
    if (patient.patientdetailsSet == null ||
        patient.patientdetailsSet!.isEmpty) {
      return 'No treatment details';
    }
    return patient.patientdetailsSet!.first.treatment.toString() ?? 'No treatment specified';
  }

  /// Get status text and color
  Map<String, dynamic> getStatusInfo(Patient patient) {
    final isActive = patient.isActive ?? false;
    return {
      'text': isActive ? "Active" : "Inactive",
      'color': isActive ? Colors.green : Colors.grey,
      'bgColor': isActive ? Colors.green[100] : Colors.grey[300],
    };
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}