import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/utils/shared/component/widgets/custom_toast.dart';
import '../../../core/utils/shared/constant/assets_path.dart';
import '../model/branch_model.dart';
import '../model/treatment_model.dart';
import '../repository/register_repo.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class RegistrationProvider extends ChangeNotifier {
  bool loading = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController wtNumController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController totalAmtController = TextEditingController();
  final TextEditingController disAmtController = TextEditingController();
  final TextEditingController balanceAmtController = TextEditingController();
  final TextEditingController advanceAmtController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController treatDateController = TextEditingController();
  final _api = RegisterRepo();

  ///Radio
  String selectedPaymentOption = 'Cash';

  void updateSelectedPaymentOption(String value) {
    selectedPaymentOption = value;
    notifyListeners();
  }

  ///time
  final List<Map<String, String>> timeHrs = [
    {"Value": "01", "Text": "01"},
    {"Value": "02", "Text": "02"},
    {"Value": "03", "Text": "03"},
    {"Value": "04", "Text": "04"},
    {"Value": "05", "Text": "05"},
    {"Value": "06", "Text": "06"},
    {"Value": "07", "Text": "07"},
    {"Value": "08", "Text": "08"},
    {"Value": "09", "Text": "09"},
    {"Value": "10", "Text": "10"},
    {"Value": "11", "Text": "11"},
    {"Value": "12", "Text": "12"},
  ];
  final List<Map<String, String>> timeMinutes = List.generate(60, (index) {
    final minute = (index + 1).toString().padLeft(2, '0');
    return {
      "Value": minute,
      "Text": minute,
    };
  });
  String selectedHour = '';
  String selectedMinute = '';

  void setSelectedHour(String value) {
    selectedHour = value;
    notifyListeners();
  }

  void setSelectedMinute(String value) {
    selectedMinute = value;
    notifyListeners();
  }

  /// Api
  /// fetch treatment
  TreatmentListModel? treatmentList;
  Treatment? _selectedTreatment;
  String selectedTreatments = '';

  void setSelectedTreatment(Treatment treatment) {
    _selectedTreatment = treatment;
    selectedTreatments = "${treatment.id}";
    notifyListeners();
  }

  int maleCount = 0;
  int femaleCount = 0;

  void incrementMale() {
    maleCount++;
    notifyListeners();
  }

  void decrementMale() {
    if (maleCount > 0) {
      maleCount--;
      notifyListeners();
    }
  }

  void incrementFemale() {
    femaleCount++;
    notifyListeners();
  }

  void decrementFemale() {
    if (femaleCount > 0) {
      femaleCount--;
      notifyListeners();
    }
  }

  void saveSelectedTreatment() {
    if (_selectedTreatment == null) return;
    final updatedTreatment = _selectedTreatment!.copyWith(
      maleCount: maleCount,
      femaleCount: femaleCount,
    );

    final index = treatments.indexWhere(
      (t) => t.id == updatedTreatment.id,
    );

    if (index != -1) {
      treatments[index] = updatedTreatment;
    } else {
      treatments.add(updatedTreatment);
    }

    _selectedTreatment = null;
    selectedTreatments = '';
    maleCount = 0;
    femaleCount = 0;

    notifyListeners();
  }

  void removeTreatment(int index) {
    if (index < treatments.length) {
      treatments.removeAt(index);
      notifyListeners();
    }
  }

  Treatment? getSelectedTreatment() {
    if (treatmentList == null) return null;
    try {
      return treatmentList!.treatments
          .firstWhere((t) => t.id.toString() == selectedTreatments);
    } catch (_) {
      return null;
    }
  }

  List<Treatment> treatments = [];
  String get selectedTreatmentIds {
    if (treatments.isEmpty) return '';
    return treatments.map((t) => t.id.toString()).join(',');
  }

  Future<void> fetchTreatment({required BuildContext context}) async {
    try {
      loading = true;
      notifyListeners();

      final response = await _api.fetchTreatment();

      if (response != null && response['status'] == 200) {
        treatmentList = TreatmentListModel.fromJson(response['data']);
      } else {
        CustomToast.showCustomErrorToast(message: "Unexpected error occurred");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      CustomToast.showCustomErrorToast(message: "Failed to fetch treatments");
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  ///fetch branch
  String selectedBranch = '';
  final TextEditingController branchController = TextEditingController();
  void setSelectedBranch(String value) {
    selectedBranch = value;
    notifyListeners();
  }

  String selectedLocation = '';
  void setSelectedLocation(String value) {
    selectedLocation = value;
    notifyListeners();
  }

  BranchListModel? branchList;
  Future<void> fetchBranch({required BuildContext context}) async {
    try {
      loading = true;
      notifyListeners();
      final response = await _api.fetchBranch();
      if (response != null && response['status'] == 200) {
        branchList = BranchListModel.fromJson(response['data']);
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

  ///register
  Future<void> registerApi({
    required String female,
    required String male,
    required String treatment,
    required BuildContext context,
  }) async {
    try {
      loading = true;
      notifyListeners();
      String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
      Map<String, dynamic> data = {
        "name": nameController.text.trim(),
        "excecutive": nameController.text.trim(),
        "payment": selectedPaymentOption.trim(),
        "phone": wtNumController.text.trim(),
        "address": addressController.text.trim(),
        "total_amount": totalAmtController.text.trim(),
        "discount_amount": disAmtController.text.trim(),
        "advance_amount": advanceAmtController.text.trim(),
        "balance_amount": balanceAmtController.text.trim(),
        "date_nd_time": "$formattedDate-$selectedHour:$selectedMinute AM",
        "id": "",
        "male": male,
        "female": female,
        "branch": selectedBranch,
        "treatments": treatment,
      };
      final response = await _api.registerPatient(data: data);

      if (response != null && response['status'] == 200) {
        if (response['data']['status'] == true) {
          _showToast(
            response['data']["message"] ?? "Success",
          );
          generatePdf(
              name: nameController.text.trim(),
              address: addressController.text.trim(),
              whatsapp: wtNumController.text.trim(),
              bookedOn: "$formattedDate-$selectedHour:$selectedMinute AM",
              treatmentDate: treatDateController.text,
              treatmentTime: "10:00 AM",
              treatments: treatments,
              totalAmount: totalAmtController.text.trim(),
              discountAmount: disAmtController.text.trim(),
              advanceAmount: advanceAmtController.text.trim(),
              balanceAmount: balanceAmtController.text.trim());
        } else {
          _showToast(
            response['data']["message"] ?? "Fails",
          );

        }
      } else {
        Fluttertoast.showToast(
          msg: "Unexpected error occurred",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    wtNumController.dispose();
    addressController.dispose();
    totalAmtController.dispose();
    disAmtController.dispose();
    balanceAmtController.dispose();
    advanceAmtController.dispose();
    branchController.dispose();
    super.dispose();
  }

  //generate pdf
  Future<void> generatePdf({
    required String name,
    required String address,
    required String whatsapp,
    required String bookedOn,
    required String treatmentDate,
    required String treatmentTime,
    required List<Treatment> treatments,
    required String totalAmount,
    required String discountAmount,
    required String advanceAmount,
    required String balanceAmount,
  }) async {
    final pdf = pw.Document();
    final ByteData imageData = await rootBundle.load(
      AssetsPath.appLogo,
    );
    final Uint8List imageBytes = imageData.buffer.asUint8List();
    final image = pw.MemoryImage(imageBytes);
    final fontDataBold = await rootBundle.load("assets/fonts/Poppins-Bold.ttf");
    final poppinsBold = pw.Font.ttf(fontDataBold);
    final fontDataSemiBold =
        await rootBundle.load("assets/fonts/Poppins-SemiBold.ttf");
    final poppinSemiBold = pw.Font.ttf(fontDataSemiBold);
    final fontDataRegular =
        await rootBundle.load("assets/fonts/Poppins-Regular.ttf");
    final poppinsRegular = pw.Font.ttf(fontDataRegular);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // ---------------- Header ----------------
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(width: 70, height: 70, child: pw.Image(image)),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(address,
                            style: pw.TextStyle(font: poppinsBold, fontSize: 14)),
                        pw.Text(
                            address,
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 10)),
                        pw.Text("e-mail: test@gmail.com",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 10)),
                        pw.Text("Mob: $whatsapp",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 10)),
                        pw.Text("GST No: 32AABCU9603R1ZW",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 10)),
                      ],
                    )
                  ],
                ),

                pw.SizedBox(height: 20),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text("Patient Details",
                            style: pw.TextStyle(
                                font: poppinsBold,
                                fontSize: 14,
                                color: PdfColors.green)),
                        pw.SizedBox(height: 10),
                        pw.Text("Name: $name",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                        pw.Text("Address: $address",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                        pw.Text("WhatsApp Number: $whatsapp",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text("Booked On: $bookedOn",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                        pw.Text("Treatment Date: $treatmentDate",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                        pw.Text("Treatment Time: $treatmentTime",
                            style:
                            pw.TextStyle(font: poppinsRegular, fontSize: 11)),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 20),

                pw.Table(
                  border: pw.TableBorder.symmetric(
                    inside: pw.BorderSide(width: 0.3),
                  ),
                  children: [
                    // Table Header
                    pw.TableRow(
                      decoration:
                          const pw.BoxDecoration(color: PdfColors.grey300),
                      children: [
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("Treatment",
                                style: pw.TextStyle(
                                    font: poppinsBold, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("Price",
                                style: pw.TextStyle(
                                    font: poppinsBold, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("Male",
                                style: pw.TextStyle(
                                    font: poppinsBold, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("Female",
                                style: pw.TextStyle(
                                    font: poppinsBold, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("Total",
                                style: pw.TextStyle(
                                    font: poppinsBold, fontSize: 11))),
                      ],
                    ),
                    // Table Data Rows
                    ...treatments.map((t) {
                      final total = (int.tryParse(t.price) ?? 0) *
                          (t.maleCount + t.femaleCount);
                      return pw.TableRow(children: [
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text(t.name,
                                style: pw.TextStyle(
                                    font: poppinsRegular, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("₹${t.price}",
                                style: pw.TextStyle(
                                    font: poppinsRegular, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("${t.maleCount}",
                                style: pw.TextStyle(
                                    font: poppinsRegular, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("${t.femaleCount}",
                                style: pw.TextStyle(
                                    font: poppinsRegular, fontSize: 11))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(5),
                            child: pw.Text("₹$total",
                                style: pw.TextStyle(
                                    font: poppinsRegular, fontSize: 11))),
                      ]);
                    }).toList(),
                  ],
                ),

                pw.SizedBox(height: 20),

                // ---------------- Summary ----------------
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Container(
                      width: 200,
                      child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            _summaryRow(
                                "Total Amount", "₹$totalAmount", poppinsBold,
                                isBold: true),
                            _summaryRow(
                                "Discount", "₹$discountAmount", poppinsRegular),
                            _summaryRow(
                                "Advance", "₹$advanceAmount", poppinsRegular),
                            pw.Divider(),
                            _summaryRow("Balance", "₹$balanceAmount", poppinsBold,
                                isBold: true),
                          ]),
                    )
                  ],
                ),

                pw.SizedBox(height: 30),

                pw.Row(
                  mainAxisSize: pw.MainAxisSize.max,
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          "Thank you for choosing us",
                          style: pw.TextStyle(
                            font: poppinsBold,
                            fontSize: 13,
                            color: PdfColors.green,
                          ),
                        ),
                        pw.Text(
                          "Your well-being is our commitment, and we're honored \nyou've entrusted us with your health journey",
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            font: poppinsRegular,
                            fontSize: 9,
                            color: PdfColors.grey600,
                          ),
                        ),
                        pw.SizedBox(height: 20),
                      ],
                    ),
                  ],
                )
              ]);
        },
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File('${output.path}/patient_registration.pdf');
    await file.writeAsBytes(await pdf.save());

    await OpenFile.open(file.path);
  }
  pw.Widget _summaryRow(String label, String value, pw.Font font,
      {bool isBold = false}) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label,
            style: pw.TextStyle(
                font: font,
                fontSize: 11,
                fontWeight: isBold ? pw.FontWeight.bold : null)),
        pw.Text(value,
            style: pw.TextStyle(
                font: font,
                fontSize: 11,
                fontWeight: isBold ? pw.FontWeight.bold : null)),
      ],
    );
  }

}
