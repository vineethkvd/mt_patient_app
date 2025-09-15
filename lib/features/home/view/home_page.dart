import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mt_patient_app/core/helpers/routes/app_route_name.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/utils/config/styles/colors.dart';
import '../../../core/utils/shared/component/widgets/calender_theme.dart';
import '../../../core/utils/shared/component/widgets/custom_text.dart';
import '../../../core/utils/shared/component/widgets/custom_textfield.dart';
import '../../../core/utils/shared/constant/assets_path.dart';
import '../controller/home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return Scaffold(
      backgroundColor: AppColor.appMainColor,
      body: SafeArea(

        child: ChangeNotifierProvider(
          create: (context) => HomeProvider()..fetchPatient(context: context),
          child: Consumer<HomeProvider>(
            builder: (context, provider, child) {
              final mediaQuery = MediaQuery.of(context);
              final width = mediaQuery.size.width;
              final height = mediaQuery.size.height;

              return SizedBox(
                height: height,
                width: width,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(
                        width: width,
                        child: Column(
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                    onTap: () {
                                      // Your onTap code
                                    },
                                    child: Icon(Icons.arrow_back)),
                                Icon(Icons.notifications)
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 45,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: CustomTextField(
                                      labelTxt: "Search treatments",
                                      hintTxt: "Search treatments",
                                      controller: provider.searchController,
                                      keyboardType: TextInputType
                                          .emailAddress, // Changed from number to email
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
                                      onChanged: (value) {
                                        provider.searchPatients(
                                            provider.searchController.text);
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Material(
                                    borderRadius: BorderRadius.circular(15.0),
                                    elevation: 5.0,
                                    child: InkWell(
                                      onTap: () {},
                                      child: Container(
                                        height: 50,
                                        width: 85,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AppColor.btnColor,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        child: const CustomText(
                                          text: 'Search',
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontFamily: "poppinsSemiBold",
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CustomText(
                                    text: "Sort by :",
                                    fontSize: 16,
                                    color: AppColor.txtColorMain,
                                    fontFamily: "poppinsSemiBold",
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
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

                                    if (pickedDate != null) {}
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xfff5f5f5),
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                          color: const Color(0xffd9d9d9)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        children: [
                                          CustomText(
                                            text: "Date",
                                            fontSize: 16,
                                            color: AppColor.txtColorMain,
                                            fontFamily: "poppinsSemiBold",
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Icon(
                                            Icons.arrow_drop_down,
                                            size: 16,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: provider.loading
                            ? Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: ListView.builder(
                                  itemCount: 6,
                                  itemBuilder: (context, index) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xffd9d9d9),
                                        borderRadius: BorderRadius.circular(10.0),
                                      ),
                                      height: 166,
                                      width: width,
                                    ),
                                  ),
                                ),
                              )
                            : provider.filteredPatients == null
                                ? Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : provider.filteredPatients!.isEmpty
                                    ? Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              provider.isSearching
                                                  ? Icons.search_off
                                                  : Icons.people_outline,
                                              size: 64,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 16),
                                            CustomText(
                                              text: provider.isSearching
                                                  ? 'No patients found for "${provider.searchController.text}"'
                                                  : 'No patients found',
                                              fontSize: 18,
                                              color: Colors.grey,
                                              fontFamily: "poppinsRegular",
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      )
                                    : ListView.builder(
                                        itemCount:
                                            provider.filteredPatients!.length,
                                        itemBuilder: (context, index) {
                                          final patient =
                                              provider.filteredPatients![index];
                                          final statusInfo =
                                              provider.getStatusInfo(patient);

                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: const Color(0xffd9d9d9),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.2),
                                                    blurRadius: 6,
                                                    offset: const Offset(0, 3),
                                                  ),
                                                ],
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(14.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text:
                                                          "${patient.id}. ${patient.name}",
                                                      fontSize: 16,
                                                      color: Colors.black,
                                                      fontFamily:
                                                          "poppinsSemiBold",
                                                    ),
                                                    const SizedBox(height: 4),
                                                    CustomText(
                                                      text: patient
                                                              .patientdetailsSet
                                                              .isNotEmpty
                                                          ? patient
                                                              .patientdetailsSet
                                                              .first
                                                              .treatmentName
                                                          : "No treatment",
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 2,
                                                      fontSize: 14,
                                                      color:
                                                          const Color(0xff006837),
                                                      fontFamily: "poppinsMedium",
                                                    ),
                                                    const SizedBox(height: 8),
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                            Icons
                                                                .calendar_month_rounded,
                                                            size: 16,
                                                            color:
                                                                Colors.redAccent),
                                                        const SizedBox(width: 6),
                                                        CustomText(
                                                          text: patient.dateNdTime
                                                                  .isNotEmpty
                                                              ? patient.dateNdTime
                                                                  .split('T')[0]
                                                              : 'No date',
                                                          fontSize: 13,
                                                          color: Colors.black54,
                                                          fontFamily:
                                                              "poppinsRegular",
                                                        ),
                                                        const SizedBox(width: 16),
                                                        const Icon(Icons.person,
                                                            size: 16,
                                                            color: Colors.orange),
                                                        const SizedBox(width: 6),
                                                        CustomText(
                                                          text: patient
                                                                  .user.isNotEmpty
                                                              ? patient.user
                                                              : 'No user',
                                                          fontSize: 13,
                                                          color: Colors.black54,
                                                          fontFamily:
                                                              "poppinsRegular",
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 12),
                                                    const Divider(
                                                        height: 1,
                                                        color: Color(0xffE0E0E0)),
                                                    InkWell(
                                                      onTap: () {},
                                                      child: Padding(
                                                        padding: const EdgeInsets
                                                            .symmetric(
                                                            vertical: 10.0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            CustomText(
                                                              text:
                                                                  "View Booking details",
                                                              fontSize: 14,
                                                              color: Colors.blue,
                                                              fontFamily:
                                                                  "poppinsMedium",
                                                            ),
                                                            const Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                size: 16,
                                                                color:
                                                                    Colors.blue),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ).animate().fadeIn(duration: 300.ms);
                                        },
                                      ),
                      ),
                      Material(
                        borderRadius: BorderRadius.circular(8),
                        elevation: 4,
                        child: InkWell(
                          onTap: () {
                            context.goNamed(RoutesName.register);
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Ink(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColor.btnColor,
                            ),
                            child: const CustomText(
                              text: 'Register Now',
                              textAlign: TextAlign.center,
                              fontFamily: "poppinsRegular",
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
