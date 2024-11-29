import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Meetings/Meetings%20Page.dart';
import 'package:wedding_planner/Modal/AddtofavouriteModal.dart';
import 'package:wedding_planner/Modal/ApprovedSuppliersModal.dart';
import 'package:wedding_planner/Modal/HomeModal.dart';
import 'package:wedding_planner/Modal/NotificationModal.dart';
import 'package:wedding_planner/Modal/SuppliersearchModal.dart';
import 'package:wedding_planner/Modal/UnreadnotiModal.dart';
import 'package:wedding_planner/Modal/removetodoModal.dart';
import 'package:wedding_planner/Provider/taskprovider.dart';
import 'package:wedding_planner/widgets/bottamnav.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/load.dart';

import '../Modal/CheckListModal.dart';
import '../Modal/MeetingModal.dart';
import '../Modal/ViewMeetinModal.dart';
import '../Modal/markcompletedmodal.dart';
import '../Others/Check List.dart';

class YellowHomeScreen extends StatefulWidget {
  int? sele;

  YellowHomeScreen({super.key, required this.sele});

  @override
  State<YellowHomeScreen> createState() => _YellowHomeScreenState();
}

class _YellowHomeScreenState extends State<YellowHomeScreen> {
  TextEditingController _search = TextEditingController();
  int sel = 1;
  int sel1 = 0;
  int? fav;
  int? var1;
  int? val;
  List<String> date1 = [];
  int days = 0;
  int hours = 0;
  int minutes = 0;
  int seconds = 0;
  Timer? countdownTimer;

  String getCurrentDate() {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  String? currentDate;

  void currentdate() {
    currentDate = getCurrentDate();
    print("maka naka ${currentDate}"); // Output: 2024-11-28 (for example)
  }

  void startCountdown() {
    countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      final remainingTime = calculateTime();

      if (remainingTime.isNegative) {
        // Stop the timer when the event date has passed
        timer.cancel();
      } else {
        // Update the countdown values
        setState(() {
          days = remainingTime.inDays;
          hours = remainingTime.inHours % 24;
          minutes = remainingTime.inMinutes % 60;
          seconds = remainingTime.inSeconds % 60;
        });
      }
    });
  }

  final GlobalKey<ScaffoldState> scaffoldKey10 = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startCountdown();
    print("loginid${userData?.user?.id ?? ""}");
    currentdate();
    setState(() {
      sel = 1;
    });
    homeap();
    notificationap();
    unreadnotiap();
    approvedsuppliers();
    checklistap();
    meetingap();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  bool istap = false;
  int? mydata;
  bool isLoading = true;
  List<String> type = ["My Suppliers", "To Do", "Meeting"];

  @override
  Widget build(BuildContext context) {
    bool isPhone = MediaQuery.of(context).size.shortestSide < 600;
    return commanScreen(
      isLoading: isLoading,
      scaffold: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: bgcolor,
        key: scaffoldKey10,
        extendBody: true,
        drawer: drawer1(),
        body: isLoading
            ? Container()
            : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Platform.isIOS
                          ? SizedBox(
                              height: 6.5.h,
                            )
                          : SizedBox(
                              height: 4.5.h,
                            ),
                      Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 92.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 70.w,
                                          child: Text(
                                            "Hi, " +
                                                (homemodal?.events?.groomName ==
                                                            "" ||
                                                        homemodal?.events
                                                                ?.groomName ==
                                                            null
                                                    ? homemodal
                                                                ?.events
                                                                ?.companyNames
                                                                ?.length ==
                                                            0
                                                        ? "N/A"
                                                        : (homemodal?.events
                                                                    ?.companyNames?[
                                                                0])
                                                            .toString()
                                                    : (homemodal
                                                            ?.events?.groomName)
                                                        .toString()) +
                                                "  " +
                                                (homemodal?.events?.brideName ==
                                                            "" ||
                                                        homemodal?.events
                                                                ?.brideName ==
                                                            null
                                                    ? ""
                                                    : (homemodal
                                                            ?.events?.brideName)
                                                        .toString()),
                                            style: TextStyle(
                                                fontSize: 23.sp,
                                                fontFamily: 'sofi',
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1,
                                                color: buttoncolor),
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            scaffoldKey10.currentState
                                                ?.openDrawer();
                                          },
                                          icon: Icon(
                                            Icons.menu_rounded,
                                            color: buttoncolor,
                                            size: 23.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: .50.h),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.date_range_outlined,
                                            size: 15.sp, color: Colors.black),
                                        SizedBox(width: 2.w),
                                        Padding(
                                          padding: EdgeInsets.only(top: 0.4.h),
                                          child: Text(
                                            homemodal?.events?.eventDate == null
                                                ? "N/A"
                                                : (homemodal?.events?.eventDate)
                                                    .toString(),
                                            style: TextStyle(
                                                fontSize: 13.sp,
                                                fontFamily: 'sofi',
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1,
                                                color: Colors.black
                                                    .withOpacity(0.75)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          searchBox(),
                        ],
                      ),

                      // _search.text != ''
                      //     ? suppliersearchmodal?.suppliers?.length == 0
                      //         ? Container(
                      //             height: 55.h,
                      //             alignment: Alignment.center,
                      //             child: Text(
                      //               "No Suppliers Available",
                      //               style: TextStyle(
                      //                   fontSize: 17.sp,
                      //                   fontWeight: FontWeight.bold,
                      //                   letterSpacing: 1,
                      //                   fontFamily: 'sofi',
                      //                   color: Colors.black),
                      //             ),
                      //           )
                      //         : Container(
                      //             width: MediaQuery.of(context).size.width,
                      //             height: isPhone ? 47.h : 49.5.h,
                      //             child: ListView.builder(
                      //                 padding: EdgeInsets.zero,
                      //                 scrollDirection: Axis.horizontal,
                      //                 itemCount: suppliersearchmodal
                      //                     ?.suppliers?.length,
                      //                 itemBuilder: (context, index) {
                      //                   return Container(
                      //                     width: 80.w,
                      //                     margin: EdgeInsets.symmetric(
                      //                         horizontal: 2.w, vertical: 1.h),
                      //                     padding: EdgeInsets.all(1.w),
                      //                     decoration: BoxDecoration(
                      //                         borderRadius:
                      //                             BorderRadius.circular(25),
                      //                         color: Colors.white),
                      //                     child: Stack(
                      //                       children: [
                      //                         Column(
                      //                           crossAxisAlignment:
                      //                               CrossAxisAlignment.start,
                      //                           children: [
                      //                             SizedBox(
                      //                               height: 0.20.h,
                      //                             ),
                      //                             Container(
                      //                               padding:
                      //                                   EdgeInsets.all(2.w),
                      //                               width: 85.w,
                      //                               margin:
                      //                                   EdgeInsets.symmetric(
                      //                                       horizontal: 1.0),
                      //                               child: ClipRRect(
                      //                                 borderRadius:
                      //                                     BorderRadius.circular(
                      //                                         15),
                      //                                 child: ClipRRect(
                      //                                   borderRadius:
                      //                                       BorderRadius
                      //                                           .circular(15),
                      //                                   child:
                      //                                       CachedNetworkImage(
                      //                                     width: 80.w,
                      //                                     height: 20.h,
                      //                                     fit: BoxFit.cover,
                      //                                     imageUrl: suppliersearchmodal
                      //                                             ?.suppliers?[
                      //                                                 index]
                      //                                             .images?[0] ??
                      //                                         '',
                      //                                     progressIndicatorBuilder:
                      //                                         (context, url,
                      //                                                 progress) =>
                      //                                             Center(
                      //                                                 child:
                      //                                                     CircularProgressIndicator()),
                      //                                     errorWidget: (context,
                      //                                             url, error) =>
                      //                                         Image.asset(
                      //                                       'assets/defimg.jpg',
                      //                                       height: 20.h,
                      //                                       fit: BoxFit.cover,
                      //                                     ),
                      //                                   ),
                      //                                 ),
                      //                               ),
                      //                             ),
                      //                             SizedBox(
                      //                               height: 1.5.h,
                      //                             ),
                      //                             Padding(
                      //                               padding: EdgeInsets.only(
                      //                                   left: 3.w),
                      //                               child: Text(
                      //                                   suppliersearchmodal
                      //                                                   ?.suppliers?[
                      //                                                       index]
                      //                                                   .name ==
                      //                                               '' ||
                      //                                           suppliersearchmodal
                      //                                                   ?.suppliers?[
                      //                                                       index]
                      //                                                   .name ==
                      //                                               null
                      //                                       ? 'N/A'
                      //                                       : suppliersearchmodal
                      //                                               ?.suppliers?[
                      //                                                   index]
                      //                                               .name ??
                      //                                           "",
                      //                                   style: TextStyle(
                      //                                       fontSize: 14.5.sp,
                      //                                       fontFamily: 'sofi',
                      //                                       fontWeight:
                      //                                           FontWeight.bold,
                      //                                       color: Colors.black,
                      //                                       letterSpacing: 1)),
                      //                             ),
                      //                             SizedBox(
                      //                               height: 1.5.h,
                      //                             ),
                      //                             Padding(
                      //                               padding: EdgeInsets.only(
                      //                                   left: 3.w),
                      //                               child: Text(
                      //                                 suppliersearchmodal
                      //                                         ?.suppliers?[
                      //                                             index]
                      //                                         .service ??
                      //                                     "",
                      //                                 maxLines: 2,
                      //                                 overflow:
                      //                                     TextOverflow.ellipsis,
                      //                                 style: TextStyle(
                      //                                     fontSize: 14.5.sp,
                      //                                     fontFamily: 'sofi',
                      //                                     color: Colors.black54,
                      //                                     letterSpacing: 1),
                      //                               ),
                      //                             ),
                      //                             SizedBox(
                      //                               height: 4.h,
                      //                             ),
                      //                             Row(
                      //                               mainAxisAlignment:
                      //                                   MainAxisAlignment
                      //                                       .center,
                      //                               children: [
                      //                                 GestureDetector(
                      //                                   onTap: () {
                      //                                     Get.to(
                      //                                         SupplierfourScreen(
                      //                                       suppid:
                      //                                           suppliersearchmodal
                      //                                               ?.suppliers?[
                      //                                                   index]
                      //                                               .id,
                      //                                       catid:
                      //                                           suppliersearchmodal
                      //                                               ?.suppliers?[
                      //                                                   index]
                      //                                               .categoryId,
                      //                                       service:
                      //                                           suppliersearchmodal
                      //                                               ?.suppliers?[
                      //                                                   index]
                      //                                               .service,
                      //                                     ));
                      //                                   },
                      //                                   child: Container(
                      //                                     width: 50.w,
                      //                                     padding: EdgeInsets
                      //                                         .symmetric(
                      //                                             vertical: 1.h,
                      //                                             horizontal:
                      //                                                 5.w),
                      //                                     alignment:
                      //                                         Alignment.center,
                      //                                     decoration: BoxDecoration(
                      //                                         color:
                      //                                             Colors.blue,
                      //                                         borderRadius:
                      //                                             BorderRadius
                      //                                                 .circular(
                      //                                                     25)),
                      //                                     child: Center(
                      //                                       child: Text(
                      //                                           "View Detail",
                      //                                           style: TextStyle(
                      //                                               fontSize:
                      //                                                   17.sp,
                      //                                               fontFamily:
                      //                                                   'sofi',
                      //                                               color: Colors
                      //                                                   .white,
                      //                                               letterSpacing:
                      //                                                   1)),
                      //                                     ),
                      //                                   ),
                      //                                 ),
                      //                               ],
                      //                             ),
                      //                             SizedBox(
                      //                               height: 1.5.h,
                      //                             ),
                      //                           ],
                      //                         ),
                      //                         Positioned(
                      //                             left: 65.w,
                      //                             top: 1.5.h,
                      //                             child: Container(
                      //                               height: 10.w,
                      //                               width: 10.w,
                      //                               alignment: Alignment.center,
                      //                               decoration: BoxDecoration(
                      //                                   color: Colors.blue,
                      //                                   borderRadius:
                      //                                       BorderRadius
                      //                                           .circular(10)),
                      //                               child: Center(
                      //                                 child: InkWell(
                      //                                     onTap: () {
                      //                                       setState(() {
                      //                                         mydata = index;
                      //                                         fav = suppliersearchmodal
                      //                                                     ?.suppliers?[
                      //                                                         index]
                      //                                                     .fav ==
                      //                                                 "1"
                      //                                             ? 0
                      //                                             : 1;
                      //                                       });
                      //
                      //                                       favourite();
                      //                                     },
                      //                                     child: suppliersearchmodal
                      //                                                 ?.suppliers?[
                      //                                                     index]
                      //                                                 .fav ==
                      //                                             "1"
                      //                                         ? Icon(
                      //                                             Icons
                      //                                                 .favorite,
                      //                                             color: Colors
                      //                                                 .white,
                      //                                             size: 20.sp,
                      //                                           )
                      //                                         : Icon(
                      //                                             Icons
                      //                                                 .favorite_border,
                      //                                             color: Colors
                      //                                                 .white,
                      //                                             size: 20.sp,
                      //                                           )),
                      //                               ),
                      //                             ))
                      //                       ],
                      //                     ),
                      //                   );
                      //                 }))
                      //     : Column(
                      //         children: [
                      //           SizedBox(
                      //             height: 3.h,
                      //           ),
                      //           Container(
                      //             height: isPhone ? 4.5.h : 6.h,
                      //             width: MediaQuery.of(context).size.width,
                      //             child: ListView.builder(
                      //                 scrollDirection: Axis.horizontal,
                      //                 physics: NeverScrollableScrollPhysics(),
                      //                 itemCount: 3,
                      //                 itemBuilder: (context, index) {
                      //                   return InkWell(
                      //                     onTap: () {
                      //                       setState(() {
                      //                         sel1 = index;
                      //                       });
                      //                       sel1 == 1
                      //                           ? Get.to(Check_list())
                      //                           : sel1 == 2
                      //                               ? Get.to(MeetingsPage())
                      //                               : Container();
                      //                     },
                      //                     child: Container(
                      //                       padding: EdgeInsets.symmetric(
                      //                           vertical: 1.h, horizontal: 3.w),
                      //                       alignment: Alignment.center,
                      //                       decoration: BoxDecoration(
                      //                           color: sel1 == index
                      //                               ? Colors.blue
                      //                               : Colors.white,
                      //                           borderRadius:
                      //                               BorderRadius.circular(25)),
                      //                       margin: EdgeInsets.symmetric(
                      //                           horizontal: 2.w),
                      //                       child: Text(type[index],
                      //                           style: TextStyle(
                      //                               fontSize: 14.sp,
                      //                               fontFamily: 'sofi',
                      //                               color: sel1 == index
                      //                                   ? Colors.white
                      //                                   : Colors.blue,
                      //                               fontWeight: FontWeight.bold,
                      //                               letterSpacing: 1)),
                      //                     ),
                      //                   );
                      //                 }),
                      //           ),
                      //           SizedBox(
                      //             height: 3.h,
                      //           ),
                      //         ],
                      //       ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Event Countdown",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontFamily: 'sofi',
                                color: buttoncolor),
                          ),
                          // Text(
                          //   "View All",
                          //   style: TextStyle(
                          //       fontSize: 12.sp,
                          //       fontWeight: FontWeight.bold,
                          //       letterSpacing: 1,
                          //       fontFamily: 'sofi',
                          //       color: buttoncolor),
                          // ),
                        ],
                      ),

                      SizedBox(
                        height: 2.h,
                      ),
                      if (calculateTime()
                          .isNegative) // Event has already passed
                        Center(
                          child: Text(
                            "The event has already passed!",
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontFamily: "sofi",
                            ),
                          ),
                        )
                      else if (calculateTime().inDays == 0 &&
                          calculateTime().inHours == 0 &&
                          calculateTime().inMinutes == 0 &&
                          calculateTime().inSeconds ==
                              0) // Event is happening now
                        Center(
                          child: Text(
                            "Event is happening now!",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                              fontFamily: "sofi",
                            ),
                          ),
                        )
                      else
                        Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 2.h),
                            decoration: BoxDecoration(
                                color: textfieldcolor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                buildCountdownBox(
                                  "Days",
                                  calculateTime().inDays,
                                  progress: calculateTime().inDays /
                                      10, // Assume total is 10 days
                                ),
                                buildCountdownBox(
                                  "Hours",
                                  calculateTime().inHours % 24,
                                  progress: (calculateTime().inHours % 24) /
                                      24, // Total hours in a day
                                ),
                                buildCountdownBox(
                                  "Minutes",
                                  calculateTime().inMinutes % 60,
                                  progress: (calculateTime().inMinutes % 60) /
                                      60, // Total minutes in an hour
                                ),
                                buildCountdownBox(
                                  "Seconds",
                                  calculateTime().inSeconds % 60,
                                  progress: (calculateTime().inSeconds % 60) /
                                      60, // Total seconds in a minute
                                ),
                              ],
                            )),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Task Checklist",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontFamily: 'sofi',
                                color: buttoncolor),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(Check_list());
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                  fontFamily: 'sofi',
                                  color: buttoncolor),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      checklistmodal?.todayAlerts?.length == 0 ||
                              checklistmodal?.todayAlerts?.length == null
                          ? Container(
                              alignment: Alignment.center,
                              height: 20.h,
                              child: Text(
                                "No Checklist Added",
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontFamily: 'sofi',
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : Container(
                              child: Column(
                                children: [
                                  for (var i = 0;
                                      i <
                                              (checklistmodal
                                                      ?.todayAlerts?.length ??
                                                  0) &&
                                          i < 4;
                                      // Show only up to 4 items
                                      i++)
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          var1 = i;
                                        });
                                        showdetail();
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 1.h, horizontal: 2.w),
                                        alignment: Alignment.center,
                                        margin: EdgeInsets.symmetric(
                                            vertical: 0.5.h),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: textfieldcolor,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  val = checklistmodal
                                                              ?.todayAlerts?[i]
                                                              .isCompleted ==
                                                          "1"
                                                      ? 0
                                                      : 1;
                                                });
                                                markreadap(
                                                  val,
                                                  checklistmodal
                                                      ?.todayAlerts?[i].id,
                                                );
                                              },
                                              child: (checklistmodal
                                                          ?.todayAlerts?[i]
                                                          .isCompleted ==
                                                      "1")
                                                  ? Icon(
                                                      Icons.check_box_rounded,
                                                      color: Colors.blue,
                                                      size: 22.sp,
                                                    )
                                                  : Icon(
                                                      Icons
                                                          .check_box_outline_blank_rounded,
                                                      color: Colors.black54,
                                                      size: 22.sp,
                                                    ),
                                            ),
                                            SizedBox(width: 3.w),
                                            Container(
                                              width: 65.w,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    (checklistmodal
                                                                ?.todayAlerts?[
                                                                    i]
                                                                .taskTitle
                                                                ?.isEmpty ??
                                                            true)
                                                        ? "N/A"
                                                        : checklistmodal
                                                                ?.todayAlerts?[
                                                                    i]
                                                                .taskTitle ??
                                                            "N/A",
                                                    style: TextStyle(
                                                      color: (checklistmodal
                                                                  ?.todayAlerts?[
                                                                      i]
                                                                  .isCompleted ==
                                                              "1"
                                                          ? Colors.blue
                                                          : Colors.black87),
                                                      decoration: (checklistmodal
                                                                  ?.todayAlerts?[
                                                                      i]
                                                                  .isCompleted ==
                                                              "1"
                                                          ? TextDecoration
                                                              .lineThrough
                                                          : TextDecoration
                                                              .none),
                                                      decorationColor:
                                                          Colors.blue,
                                                      decorationThickness: 2,
                                                      fontSize: 13.sp,
                                                      fontFamily: 'sofi',
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    (checklistmodal
                                                                ?.todayAlerts?[
                                                                    i]
                                                                .taskTitle
                                                                ?.isEmpty ??
                                                            true)
                                                        ? "N/A"
                                                        : checklistmodal
                                                                ?.todayAlerts?[
                                                                    i]
                                                                .taskDesc ??
                                                            "N/A",
                                                    style: TextStyle(
                                                        color: (checklistmodal
                                                                    ?.todayAlerts?[
                                                                        i]
                                                                    .isCompleted ==
                                                                "1"
                                                            ? Colors.blue
                                                            : Colors.grey),
                                                        decoration: (checklistmodal
                                                                    ?.todayAlerts?[
                                                                        i]
                                                                    .isCompleted ==
                                                                "1"
                                                            ? TextDecoration
                                                                .lineThrough
                                                            : TextDecoration
                                                                .none),
                                                        decorationColor:
                                                            Colors.blue,
                                                        decorationThickness: 2,
                                                        fontSize: 13.sp,
                                                        fontFamily: 'sofi',
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                delet(checklistmodal
                                                    ?.todayAlerts?[i].id);
                                              },
                                              icon: Icon(
                                                Icons.delete_forever,
                                                color: Colors.red,
                                                size: 13.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Upcoming Meetings",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontFamily: 'sofi',
                                color: buttoncolor),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(MeetingsPage());
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                  fontFamily: 'sofi',
                                  color: buttoncolor),
                            ),
                          ),
                        ],
                      ),
                      meetingmodal?.meetingsByDate?.length == null ||
                              meetingmodal?.meetingsByDate?.length == 0
                          ? Container(
                              alignment: Alignment.center,
                              height: 20.h,
                              child: Text(
                                "No Meetings available",
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontFamily: 'sofi',
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : Container(
                              child: Column(
                                children: [
                                  for (var i = 0;
                                      i <
                                              (meetingmodal?.meetingsByDate
                                                      ?.length ??
                                                  0) &&
                                          i < 4; // Show only up to 4 items
                                      i++)
                                    InkWell(
                                      onTap: () {
                                        viewmeetingapi(meetingmodal
                                                ?.meetingsByDate?[i].id ??
                                            "");
                                        addmeetttttingdialog();
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w, vertical: 1.h),
                                        margin: EdgeInsets.symmetric(
                                            vertical: 0.5.h),
                                        decoration: BoxDecoration(
                                          color: textfieldcolor,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: 10.h,
                                              child: Column(
                                                children: [
                                                  Container(
                                                    height: 2.5.h,
                                                    width: 5.w,
                                                    decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          begin: Alignment
                                                              .topCenter,
                                                          end: Alignment
                                                              .bottomCenter,
                                                          colors: [
                                                            buttoncolor,
                                                            buttoncolor,
                                                            buttoncolor,
                                                            buttoncolor,
                                                            buttoncolor
                                                          ],
                                                        ),
                                                        shape: BoxShape.circle),
                                                  ),
                                                  Container(
                                                    height: 7.h,
                                                    width: 1.w,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(10),
                                                        topRight:
                                                            Radius.circular(10),
                                                      ),
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topCenter,
                                                        end: Alignment
                                                            .bottomCenter,
                                                        colors: [
                                                          buttoncolor,
                                                          Colors.white,
                                                          Colors.white12
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              height: 10.h,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      Icon(
                                                        Icons.alarm,
                                                        size: 18.sp,
                                                        color: buttoncolor,
                                                      ),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      Text(
                                                        meetingmodal
                                                                        ?.meetingsByDate?[
                                                                            i]
                                                                        .endTime ==
                                                                    '' ||
                                                                meetingmodal
                                                                        ?.meetingsByDate?[
                                                                            i]
                                                                        .endTime ==
                                                                    null
                                                            ? 'N/A'
                                                            : meetingmodal
                                                                    ?.meetingsByDate?[
                                                                        i]
                                                                    .endTime ??
                                                                "",
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          fontFamily: 'sofi',
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          letterSpacing: 1,
                                                          color: Colors.black
                                                              .withOpacity(
                                                                  0.75),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  Container(
                                                    width: 81.w,
                                                    child: Text(
                                                      meetingmodal
                                                                      ?.meetingsByDate?[
                                                                          i]
                                                                      .taskDesc ==
                                                                  '' ||
                                                              meetingmodal
                                                                      ?.meetingsByDate?[
                                                                          i]
                                                                      .taskDesc ==
                                                                  null
                                                          ? 'N/A'
                                                          : meetingmodal
                                                                  ?.meetingsByDate?[
                                                                      i]
                                                                  .taskDesc ??
                                                              "",
                                                      style: TextStyle(
                                                        fontSize: 12.sp,
                                                        fontFamily: 'sofi',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        letterSpacing: 1,
                                                        color: Colors.black
                                                            .withOpacity(0.75),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 0.5.h,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                ],
                              ),
                            ),
                      SizedBox(
                        height: 8.h,
                      ),
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: bottomnavbar(selit: widget.sele),
      ),
    );
  }

  Widget searchBox() {
    bool isPhone = MediaQuery.of(context).size.shortestSide < 600;
    return Container(
      alignment: Alignment.center,
      width: 94.w,
      height: 6.5.h,
      padding: EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: textfieldcolor,
        border: Border.all(color: textfieldcolor),
        borderRadius: BorderRadius.circular(65),
      ),
      child: TextField(
        controller: _search,
        onChanged: (value) {
          if (value.isNotEmpty) {
            print(value);
            searchap();
          } else {
            homeap();
          }
        },
        style: TextStyle(
            color: Colors.black,
            fontSize: isPhone ? 10.sp : 15.sp,
            fontFamily: 'sofi'),
        decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.search,
            color: Colors.black.withOpacity(0.65),
            size: 15.sp,
          ),
          prefixIconConstraints: BoxConstraints(
            maxHeight: 35,
            minWidth: 40,
          ),
          border: InputBorder.none,
          hintText: 'Search',
          hintStyle: TextStyle(
              color: Colors.black.withOpacity(0.65), fontFamily: 'get'),
        ),
      ),
    );
  }

  homeap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().homeapi().then((response) async {
          homemodal = HomeModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && homemodal?.status == "1") {
            notificationap();
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  favourite() {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      context: context,
      builder: (context) {
        return Stack(
          children: [
            Container(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 3.h),
                    Text(
                      homemodal?.suppliers?[mydata!].fav == "0"
                          ? 'Are You Sure You Want to add to favourite?'
                          : 'Are You Sure You Want to remove to favourite?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'sofi',
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          height: 0.17.h,
                          letterSpacing: 1),
                    ),
                    SizedBox(height: 3.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.5.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  addtofavouriteap(
                                      homemodal?.suppliers?[mydata!].id,
                                      homemodal?.suppliers?[mydata!].serviceId);
                                },
                                child: Container(
                                  width: 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(2.5.w),
                                  decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(98)),
                                  child: Text(
                                    'Yes',
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Get.back();
                                },
                                child: Container(
                                  width: 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(2.5.w),
                                  decoration: BoxDecoration(
                                      color: Color(0xffffffff),
                                      borderRadius: BorderRadius.circular(98)),
                                  child: Text(
                                    'No',
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
                right: 0,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(
                      CupertinoIcons.clear_circled_solid,
                      size: 15.sp,
                    )))
          ],
        );
      },
    );
  }

  addtofavouriteap(String? supplierid, String? catid) {
    final Map<String, String> data = {};
    data['userID'] = (userData?.user?.id).toString();
    data['supplierID'] = supplierid.toString();
    data['categoryID'] = catid.toString();
    data['isFav'] = fav.toString();
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().addtofavouriteapi(data).then((response) async {
          addtofavouritemodal =
              AddtofavouriteModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              addtofavouritemodal?.status == "1") {
            homeap();
            searchap();
            Get.back();
          } else {
            buildErrorDialog(
                context, "Login Error", (userData?.message).toString());
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  searchap() {
    final Map<String, String> data = {};
    data['search'] = _search.text.toString();
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().suppliersearchapi(data).then((response) async {
          suppliersearchmodal =
              SuppliersearchModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              suppliersearchmodal?.status == "1") {
            setState(() {
              suppliersearchmodal;
            });
            print(suppliersearchmodal?.suppliers?.length);
            print("ghdfdsh");
          } else {}
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  notificationap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().notificationapi().then((response) async {
          notificationmodal =
              NotificationModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && notificationmodal?.status == "1") {
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  unreadnotiap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().unreadnotiapi().then((response) async {
          unreadnotimodal =
              UnreadnotiModal.fromJson(json.decode(response.body));
          print(response.body);
          if (response.statusCode == 200 && unreadnotimodal?.status == "1") {
            print(unreadnotimodal?.unreadNoti);
          } else {}
        });
      } else {}
    });
  }

  approvedsuppliers() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().approvedsuppliersapi().then((response) async {
          approvedsuppliersmodal =
              ApprovedSuppliersModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              approvedsuppliersmodal?.status == "1") {
            print("approved suppliers");
            print("done");
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  checklistap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().checklistapi().then((response) async {
          checklistmodal = CheckListModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && checklistmodal?.status == "1") {
            print(checklistmodal?.todayAlerts?[0].taskTitle);
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  showdetail() {
    showModalBottomSheet(
      backgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      context: context,
      builder: (context) {
        return Stack(
          children: [
            Container(
                // width: 80.w,
                // height: 70.h,
                child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
                    child: SingleChildScrollView(
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                "Checklist Detail",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    fontFamily: 'sofi',
                                    color: buttoncolor,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.edit,
                                  color: buttoncolor,
                                  size: 15.sp,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  "Title : ",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  (checklistmodal
                                          ?.todayAlerts?[var1!].taskTitle)
                                      .toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black.withOpacity(0.7),
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.description,
                                      color: buttoncolor,
                                      size: 15.sp,
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      "Description : ",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 16.sp,
                                          fontFamily: 'sofi',
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          height: 0.17.h,
                                          letterSpacing: 1),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 1.h),
                                Text(
                                  (checklistmodal?.todayAlerts?[var1!].taskDesc)
                                      .toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black.withOpacity(0.7),
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_month,
                                  color: buttoncolor,
                                  size: 15.sp,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  "Start date : ",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  (checklistmodal
                                          ?.todayAlerts?[var1!].startTime)
                                      .toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black.withOpacity(0.7),
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.info,
                                  color: buttoncolor,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  "Status : ",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  (checklistmodal?.todayAlerts?[var1!]
                                              .isCompleted) ==
                                          '0'
                                      ? 'Pending'
                                      : 'Completed',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontFamily: 'sofi',
                                      color: Colors.black.withOpacity(0.7),
                                      fontWeight: FontWeight.bold,
                                      height: 0.17.h,
                                      letterSpacing: 1),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.5.h),
                          ],
                        ),
                      ),
                    ))),
            Positioned(
                top: 1.1.h,
                right: 0,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(
                      CupertinoIcons.clear_circled_solid,
                      size: 15.sp,
                    )))
          ],
        );
      },
    );
  }

  markreadap(value, id) {
    final Map<String, String> data = {};
    data['isCompleted'] = value.toString();

    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().markcompletedapi(data, id).then((response) async {
          markcompletemodal =
              MarkcompletedModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && markcompletemodal?.status == "1") {
            checklistap();
          } else {
            buildErrorDialog(
                context, "Login Error", (userData?.message).toString());
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  delet(id) {
    showModalBottomSheet(
      backgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      context: context,
      builder: (context) {
        return Stack(
          children: [
            Container(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 3.h),
                    Text(
                      'Are You Sure You Want to Delete This Task ?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'sofi',
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          height: 0.17.h,
                          letterSpacing: 1),
                    ),
                    SizedBox(height: 3.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.5.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.back();
                                  deleteap(id);
                                },
                                child: Container(
                                  width: 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(2.5.w),
                                  decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(25)),
                                  child: Text(
                                    'Yes',
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Get.back();
                                },
                                child: Container(
                                  width: 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(2.5.w),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.white,
                                      ),
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(25)),
                                  child: Text(
                                    'No',
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
                right: 0,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(CupertinoIcons.clear_circled_solid)))
          ],
        );
      },
    );
  }

  deleteap(id) {
    print("api");
    print(id);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().removetodoapi(id).then((response) async {
          removetodo = removeTodoModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && removetodo?.status == "1") {
            checklistap();
          } else {
            buildErrorDialog(
                context, "Login Error", (userData?.message).toString());
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  Duration calculateTime() {
    try {
      final eventDate = DateTime.parse(homemodal?.events?.eventDate ?? "");
      return eventDate.difference(DateTime.now());
    } catch (e) {
      return Duration.zero; // Return 0 duration if eventDate is invalid
    }
  }

  Widget buildCountdownBox(String label, int value,{required double progress}) { return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Circular progress indicator
            SizedBox(
              width: 18.w,
              height: 18.w,
              child: CircularProgressIndicator(
                value: progress, // Progress value (0.0 to 1.0)
                strokeWidth: 8.0,
                valueColor: AlwaysStoppedAnimation<Color>(bgcolor),
                backgroundColor: buttoncolor, // Background of the circle
              ),
            ),
            // Number in the center
            Text(
              value.toString().padLeft(2, '0'),
              // Display value with leading zeros
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: buttoncolor,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h), // Space between circle and label
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontFamily: "sofi",
          ),
        ),
      ],
    ); }

  viewmeetingapi(String value) {
    final Map<String, String> data = {};
    data['meeting_id'] = value.toString();
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().viewmeetingapi(data).then((response) async {
          viewmeetinmodal =
              ViewMeetinModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && viewmeetinmodal?.status == 1) {
            print("done api");
            setState(() {});
          } else {
            buildErrorDialog(
                context, " Error", (viewmeetinmodal?.message ?? "").toString());
            setState(() {});
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  meetingap() {
    checkInternet().then((internet) async {
      if (internet) {
        print("4444444");
        taskprovider()
            .meetingapi(currentDate.toString())
            .then((response) async {
          meetingmodal = MeetingModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && viewpostmodal?.status == "1") {
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  addmeetttttingdialog() {
    showModalBottomSheet(
      backgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      context: context,
      builder: (context) {
        return Stack(
          children: [
            Container(
                // width: 80.w,
                // height: 70.h,
                child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
                    child: SingleChildScrollView(
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisSize: MainAxisSize.min,
                        children: [
                          Center(
                            child: Text(
                              "Meeting Detail",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  fontFamily: 'sofi',
                                  color: buttoncolor,
                                  fontWeight: FontWeight.bold,
                                  height: 0.17.h,
                                  letterSpacing: 1),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Icon(
                                Icons.edit,
                                color: buttoncolor,
                                size: 15.sp,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                "State Date : ",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                viewmeetinmodal?.data?.startTime == "" ||
                                        viewmeetinmodal?.data?.startTime == null
                                    ? "N/A"
                                    : viewmeetinmodal?.data?.startTime ?? "",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.description,
                                    color: buttoncolor,
                                    size: 15.sp,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    "Description : ",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        height: 0.17.h,
                                        letterSpacing: 1),
                                  ),
                                ],
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                viewmeetinmodal?.data?.taskDesc == "" ||
                                        viewmeetinmodal?.data?.taskDesc == null
                                    ? "N/A"
                                    : viewmeetinmodal?.data?.taskDesc ?? "",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_month,
                                color: buttoncolor,
                                size: 15.sp,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                "Start Time : ",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                viewmeetinmodal?.data?.endTime == "" ||
                                        viewmeetinmodal?.data?.endTime == null
                                    ? "N/A"
                                    : viewmeetinmodal?.data?.endTime ?? "",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          Row(
                            children: [
                              Icon(
                                Icons.info,
                                color: buttoncolor,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                "Status : ",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                viewmeetinmodal?.data?.isCompleted == "0"
                                    ? "Pending"
                                    : "Completed",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontFamily: 'sofi',
                                    color: Colors.black.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.5.h),
                        ],
                      ),
                    ))),
            Positioned(
                top: 1.1.h,
                right: 0,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(CupertinoIcons.clear_circled_solid)))
          ],
        );
      },
    );
  }
}
