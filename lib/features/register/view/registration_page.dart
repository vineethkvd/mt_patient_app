import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/config/styles/colors.dart';
import '../../../core/utils/shared/component/widgets/calender_theme.dart';
import '../../../core/utils/shared/component/widgets/custom_text.dart';
import '../../../core/utils/shared/component/widgets/custom_textfield.dart';
import '../controller/registration_controller.dart';
import '../model/treatment_model.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

    return Scaffold(
      backgroundColor: AppColor.appMainColor,
      body: SafeArea(
        child: ChangeNotifierProvider(
          create: (context) => RegistrationProvider()
            ..fetchBranch(context: context)
            ..fetchTreatment(context: context),
          child: Consumer<RegistrationProvider>(
            builder: (context, provider, child) {
              final width = MediaQuery.of(context).size.width;
              final height = MediaQuery.of(context).size.height;

              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () => context.pop(),
                          child: const Icon(Icons.arrow_back),
                        ),
                        const Icon(Icons.notifications),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: CustomText(
                          text: "Register",
                          textAlign: TextAlign.center,
                          fontFamily: "poppinsSemiBold",
                          color: AppColor.txtColorMain,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: [
                        const SizedBox(height: 6),
                        const Divider(color: AppColor.dividerColor),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Name",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter name",
                            hintTxt: "Enter name",
                            controller: provider.nameController,
                            keyboardType: TextInputType.text,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Whatsapp Number",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter your Whatsapp Number",
                            hintTxt: "Enter your Whatsapp Number",
                            controller: provider.wtNumController,
                            keyboardType: TextInputType.phone,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Address",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter your full address",
                            hintTxt: "Enter your full address",
                            controller: provider.addressController,
                            keyboardType: TextInputType.text,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Location",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        _buildDropdownLocation(width, provider),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Branch",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        _buildDropdownBranch(width, provider),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Treatments",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          decoration: _dropdownDecoration(),
                          height: 200,
                          child: Column(
                            children: [
                              Expanded(
                                child: provider.treatments.isNotEmpty
                                    ? ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const AlwaysScrollableScrollPhysics(),
                                        itemCount: provider.treatments.length,
                                        itemBuilder: (context, index) {
                                          final item =
                                              provider.treatments[index];

                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 15, vertical: 8),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Container(
                                                color: const Color(0xfff0f0f0),
                                                padding:
                                                    const EdgeInsets.all(12),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Top row: index + name + delete
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Text(
                                                            "${index + 1}. ${item.name}",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 16,
                                                              color: AppColor
                                                                  .txtColorMain,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontFamily:
                                                                  "poppinsRegular",
                                                            ),
                                                          ),
                                                        ),
                                                        GestureDetector(
                                                          onTap: () {
                                                            provider
                                                                .removeTreatment(
                                                                    index);
                                                          },
                                                          child:
                                                              SvgPicture.asset(
                                                            "assets/images/delete.svg",
                                                            height: 22,
                                                            width: 22,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 10),

                                                    // Male & Female counters (inline look like your screenshot)
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        // Male count
                                                        Row(
                                                          children: [
                                                            const Text(
                                                              "Male ",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    "poppinsRegular",
                                                                color: Colors
                                                                    .green,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            Text(
                                                              item.maleCount
                                                                  .toString(),
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    "poppinsRegular",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
                                                        ),

                                                        // Female count
                                                        Row(
                                                          children: [
                                                            const Text(
                                                              "Female ",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    "poppinsRegular",
                                                                color: Colors
                                                                    .green,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            Text(
                                                              item.femaleCount
                                                                  .toString(),
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    "poppinsRegular",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
                                                        ),

                                                        // Edit icon
                                                        GestureDetector(
                                                          onTap: () {},
                                                          child: Icon(
                                                            Icons.edit,
                                                            size: 20,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      )
                                    : const Center(
                                        child: Padding(
                                          padding: EdgeInsets.all(20),
                                          child: Text(
                                            "No treatments found",
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey,
                                              fontFamily: "poppinsRegular",
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Material(
                          borderRadius: BorderRadius.circular(15.0),
                          elevation: 5.0,
                          child: InkWell(
                            onTap: () {
                              _showTreatmentSelectionDialog(
                                  context, provider, width);
                            },
                            child: Container(
                              height: 45,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColor.btnColor,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: const Text(
                                '+ Add Treatments',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontFamily: "poppinsSemiBold",
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          height: 6,
                        ),
                        const CustomText(
                          text: "Total amount",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter total amount",
                            hintTxt: "Enter total amount",
                            controller: provider.totalAmtController,
                            keyboardType: TextInputType.number,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Discount amount",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter discount amount",
                            hintTxt: "Enter discount amount",
                            controller: provider.disAmtController,
                            keyboardType: TextInputType.number,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Payment option",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        _buildRadioButtonGroup(
                          options: [
                            {'title': 'Cash', 'value': 'Cash'},
                            {'title': 'Card', 'value': 'Card'},
                            {'title': 'UPI', 'value': 'UPI'},
                          ],
                          groupValue: provider.selectedPaymentOption,
                          onChanged: (value) {
                            provider.updateSelectedPaymentOption(value);
                          },
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Advance amount",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter advance amount",
                            hintTxt: "Enter advance amount",
                            controller: provider.advanceAmtController,
                            keyboardType: TextInputType.number,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Balance amount",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "Enter balance amount",
                            hintTxt: "Enter balance amount",
                            controller: provider.balanceAmtController,
                            keyboardType: TextInputType.number,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Treatment date",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 50,
                          decoration: _dropdownDecoration(),
                          child: CustomTextField(
                            labelTxt: "",
                            hintTxt: "",
                            controller: provider.treatDateController,
                            keyboardType: TextInputType.number,
                            labelTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            suffixIcon: IconButton(
                                onPressed: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime.now(),
                                    builder:
                                        (BuildContext context, Widget? child) {
                                      return CustomCalendarTheme
                                          .customCalendarTheme(
                                              context, child ?? Container());
                                    },
                                  );

                                  if (pickedDate != null) {
                                    String formattedDate =
                                        DateFormat('dd-MMM-yyyy')
                                            .format(pickedDate)
                                            .toUpperCase();
                                    provider.treatDateController.text =
                                        formattedDate;
                                  }
                                },
                                icon: Icon(Icons.calendar_month)),
                            hintTxtStyle: const TextStyle(
                              fontSize: 12,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "poppinsRegular",
                            ),
                            readOnly: true,
                            onChanged: (value) {},
                          ),
                        ),
                        const SizedBox(height: 6),
                        const CustomText(
                          text: "Treatment time",
                          fontFamily: "poppinsRegular",
                          color: AppColor.txtColorMain,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 6),
                        _buildDropdownTime(provider),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Material(
                      borderRadius: BorderRadius.circular(8),
                      elevation: 4,
                      child: InkWell(
                        onTap: () {
                          if (provider.nameController.text.trim().isEmpty) {
                            _showToast('Name is required');
                          } else if (provider.wtNumController.text
                              .trim()
                              .isEmpty) {
                            _showToast('WhatsApp number is required');
                          } else if (provider.selectedLocation.isEmpty) {
                            _showToast('Please select a location');
                          } else if (provider.selectedBranch.isEmpty) {
                            _showToast('Please select a branch');
                          } else if (provider.treatments.isEmpty) {
                            _showToast('Please select at least one treatment');
                          } else if (provider.totalAmtController.text
                              .trim()
                              .isEmpty) {
                            _showToast('Total amount is required');
                          } else if (provider.disAmtController.text
                              .trim()
                              .isEmpty) {
                            _showToast('Discount amount is required');
                          } else if (provider.balanceAmtController.text
                              .trim()
                              .isEmpty) {
                            _showToast('Balance amount is required');
                          } else if (provider.advanceAmtController.text
                              .trim()
                              .isEmpty) {
                            _showToast('Advance amount is required');
                          } else if (provider.treatments.isEmpty) {
                            _showToast('Select treatment');
                          } else {
                            String res = provider.selectedTreatmentIds;
                            provider.registerApi(
                                female: res,
                                male: res,
                                treatment: res,
                                context: context);
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Ink(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColor.btnColor,
                          ),
                          child: provider.loading
                              ? const Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : const CustomText(
                                  text: 'Register',
                                  textAlign: TextAlign.center,
                                  fontFamily: "poppinsRegular",
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                ),
                        ),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownTreatment(
      double width, RegistrationProvider provider, StateSetter setState) {
    return Container(
      decoration: _dropdownDecoration(),
      height: 50,
      width: width * 0.50,
      child: (provider.treatmentList != null &&
              provider.treatmentList!.treatments.isNotEmpty)
          ? DropdownButtonHideUnderline(
              child: DropdownButton2(
                isExpanded: true,
                value: provider.getSelectedTreatment(),
                hint: const CustomText(
                  text: "--- Select treatments ---",
                  fontSize: 10,
                  fontFamily: 'poppinsRegular',
                  color: Colors.black,
                ),
                items: provider.treatmentList!.treatments.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: CustomText(
                      text: item.name ?? '',
                      fontSize: 10,
                      fontFamily: 'poppinsRegular',
                      color: Colors.black,
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    provider.setSelectedTreatment(value!);
                  });
                },
              ),
            )
          : const Center(
              child: CustomText(
                text: "--- SELECT TREATMENT ---",
                fontSize: 10,
                fontFamily: 'poppinsRegular',
                color: Colors.black,
              ),
            ),
    );
  }

  Widget _buildDropdownBranch(double width, RegistrationProvider provider) {
    return Container(
      decoration: _dropdownDecoration(),
      height: 50,
      width: width,
      child: (provider.branchList != null &&
              provider.branchList!.branches.isNotEmpty)
          ? DropdownButtonHideUnderline(
              child: DropdownButton2(
                isExpanded: true,
                // Set value to currently selected branch object
                value: provider.selectedBranch.isEmpty
                    ? null
                    : provider.branchList!.branches.firstWhere(
                        (branch) =>
                            branch.id.toString() == provider.selectedBranch,
                      ),
                hint: const CustomText(
                  text: "--- Select Branch ---",
                  fontSize: 10,
                  fontFamily: 'poppinsRegular',
                  color: Colors.black,
                ),
                items: provider.branchList!.branches.map((branch) {
                  return DropdownMenuItem(
                    value: branch,
                    child: CustomText(
                      text: branch.name ?? '',
                      fontSize: 10,
                      fontFamily: 'poppinsRegular',
                      color: Colors.black,
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    provider.setSelectedBranch(value.id.toString());
                  }
                },
                dropdownStyleData: const DropdownStyleData(
                  maxHeight: 300, // Optional: control dropdown height
                ),
              ),
            )
          : const Center(
              child: CustomText(
                text: "--- SELECT BRANCH ---",
                fontSize: 10,
                fontFamily: 'poppinsRegular',
                color: Colors.black,
              ),
            ),
    );
  }

  Widget _buildDropdownLocation(double width, RegistrationProvider provider) {
    return Container(
      decoration: _dropdownDecoration(),
      height: 50,
      width: width,
      child: (provider.branchList != null &&
              provider.branchList!.branches.isNotEmpty)
          ? DropdownButtonHideUnderline(
              child: DropdownButton2(
                isExpanded: true,
                value: provider.selectedLocation.isEmpty
                    ? null
                    : provider.branchList!.branches.firstWhere(
                        (item) =>
                            item.id.toString() == provider.selectedLocation,
                      ),
                hint: const CustomText(
                  text: "--- Select Location ---",
                  fontSize: 10,
                  fontFamily: 'poppinsRegular',
                  color: Colors.black,
                ),
                items: provider.branchList!.branches.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: CustomText(
                      text: item.location ?? '',
                      fontSize: 10,
                      fontFamily: 'poppinsRegular',
                      color: Colors.black,
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    provider.setSelectedLocation(value.id.toString());
                  }
                },
                dropdownStyleData: const DropdownStyleData(
                  maxHeight: 300,
                ),
              ),
            )
          : const Center(
              child: CustomText(
                text: "--- SELECT LOCATION ---",
                fontSize: 10,
                fontFamily: 'poppinsRegular',
                color: Colors.black,
              ),
            ),
    );
  }

  Widget _buildDropdownTime(RegistrationProvider provider) {
    return SizedBox(
      height: 45,
      child: Row(
        children: [
          // Hour Dropdown
          Expanded(
            child: Container(
              decoration: _dropdownDecoration(),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: DropdownButtonHideUnderline(
                child: DropdownButton2(
                  isExpanded: true,
                  value: provider.selectedHour.isEmpty
                      ? null
                      : provider.selectedHour,
                  hint: const Text(
                    "Hour",
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'poppinsRegular',
                      color: Colors.black,
                    ),
                  ),
                  items: provider.timeHrs.map((option) {
                    return DropdownMenuItem<String>(
                      value: option['Value'],
                      child: Text(
                        option['Text'] ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'poppinsRegular',
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) provider.setSelectedHour(value);
                  },
                  dropdownStyleData: const DropdownStyleData(
                    maxHeight: 300,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Container(
              decoration: _dropdownDecoration(),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: DropdownButtonHideUnderline(
                child: DropdownButton2(
                  isExpanded: true,
                  value: provider.selectedMinute.isEmpty
                      ? null
                      : provider.selectedMinute,
                  hint: const Text(
                    "Minutes",
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'poppinsRegular',
                      color: Colors.black,
                    ),
                  ),
                  items: provider.timeMinutes.map((option) {
                    return DropdownMenuItem<String>(
                      value: option['Value'],
                      child: Text(
                        option['Text'] ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'poppinsRegular',
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) provider.setSelectedMinute(value);
                  },
                  dropdownStyleData: const DropdownStyleData(
                    maxHeight: 300,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _dropdownDecoration() {
    return BoxDecoration(
      color: const Color(0xfff5f5f5),
      borderRadius: BorderRadius.circular(10.0),
      border: Border.all(color: const Color(0xffd9d9d9)),
    );
  }

  void _showTreatmentSelectionDialog(
      BuildContext context, RegistrationProvider provider, double width) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Choose Treatment",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: "poppinsRegular",
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDropdownTreatment(width, provider, setState),

                    const SizedBox(height: 20),

                    // ---- Add Patients ----
                    const Text(
                      "Add Patients",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: "poppinsRegular",
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Male row
                    _buildCounterRow(
                      label: "Male",
                      count: provider.maleCount,
                      onIncrement: () {
                        setState(() => provider.incrementMale());
                      },
                      onDecrement: () {
                        setState(() => provider.decrementMale());
                      },
                    ),
                    const SizedBox(height: 12),

                    _buildCounterRow(
                      label: "Female",
                      count: provider.femaleCount,
                      onIncrement: () {
                        setState(() => provider.incrementFemale());
                      },
                      onDecrement: () {
                        setState(() => provider.decrementFemale());
                      },
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      height: 45,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.btnColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          setState(() {
                            provider.saveSelectedTreatment();
                          });
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Save",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "poppinsSemiBold",
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildCounterRow({
    required String label,
    required int count,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Row(
      children: [
        // Label box
        Expanded(
          child: Container(
            height: 45,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: "poppinsRegular",
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        _circleButton("-", onDecrement),

        const SizedBox(width: 12),
        Container(
          width: 45,
          height: 45,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Text(
            "$count",
            style: const TextStyle(
              fontSize: 14,
              fontFamily: "poppinsSemiBold",
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Increment button
        _circleButton("+", onIncrement),
      ],
    );
  }

  Widget _circleButton(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColor.btnColor,
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontFamily: "poppinsSemiBold",
          ),
        ),
      ),
    );
  }

  Widget _buildRadioButtonGroup({
    required List<Map<String, String>> options,
    required String groupValue,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 24.0,
          runSpacing: 8.0,
          children: options.map((option) {
            return _customRadioTile(
              title: option['title']!,
              value: option['value']!,
              groupValue: groupValue,
              onChanged: (value) => onChanged(value!),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _customRadioTile({
    required String title,
    required String value,
    required String groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          fillColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.selected)) {
                return AppColor.hdTxtColor;
              }
              return AppColor.cardTitleSubColor;
            },
          ),
          activeColor: AppColor.hdTxtColor,
        ),
        const SizedBox(width: 6),
        CustomText(
          text: title,
          fontSize: 13,
          fontFamily: 'poppinsRegular',
          color: AppColor.black,
        ),
      ],
    );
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
}
