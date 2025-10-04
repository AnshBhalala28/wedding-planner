import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Accommodation_New.dart';
import 'package:wedding_planner/Modal/ViewAccommodationModel.dart';
import 'package:wedding_planner/Others/NotificationScreen.dart';
import 'package:wedding_planner/Provider/taskprovider.dart';
import 'package:wedding_planner/chnages/yellowHomePage.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';

import 'Modal/DeleateGuestsModel.dart';

class Accommodation_View extends StatefulWidget {
  const Accommodation_View({super.key});

  @override
  State<Accommodation_View> createState() => _Accommodation_ViewState();
}

bool isLoading = true;
bool _isExpanded = false;

final GlobalKey<ScaffoldState> scaffoldKeyviewacc = GlobalKey<ScaffoldState>();

class _Accommodation_ViewState extends State<Accommodation_View> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    log("isLoading${isLoading}");
    setState(() {
      isLoading = true;
    });
    viewguestsap();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      key: scaffoldKeyviewacc,
      drawer: drawer1(),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: buttoncolor,
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: Center(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 6.h,
                          ),
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  IconButton(
                                      onPressed: () {
                                        Get.to(YellowHomeScreen(
                                          sele: 1,
                                        ));
                                      },
                                      icon: Icon(
                                        Icons.arrow_back_ios_new_rounded,
                                        color: buttoncolor,
                                        size: 18.sp,
                                      )),
                                  Text(
                                    "Accommodation",
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontFamily: 'sofi',
                                      letterSpacing: 1,
                                      color: buttoncolor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          PopupMenuButton<String>(
                                            splashRadius: 20.0,
                                            color: textfieldcolor,
                                            icon: Icon(
                                              Icons.notifications_none_rounded,
                                              color: buttoncolor,
                                              size: 18.sp,
                                            ),
                                            onOpened: () {},
                                            // onSelected: (value) {
                                            //   // Handle the selected menu item
                                            //   if (value == 'Option 1') {
                                            //     // Perform action for Option 1
                                            //   } else if (value == 'Option 2') {
                                            //     // Perform action for Option 2
                                            //   }
                                            // },

                                            itemBuilder:
                                                (BuildContext context) {
                                              return <PopupMenuEntry<String>>[
                                                ...(notificationmodal
                                                            ?.notiDetails ??
                                                        [])
                                                    .take(4)
                                                    .map((item) {
                                                  return PopupMenuItem<String>(
                                                    value: item.id,
                                                    child: Column(
                                                      children: [
                                                        Container(
                                                          alignment:
                                                              Alignment.center,
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      1.w,
                                                                  vertical:
                                                                      1.h),
                                                          margin:
                                                              EdgeInsets.only(
                                                                  left: 1.w,
                                                                  right: 3.w,
                                                                  top: 1.h),
                                                          decoration: BoxDecoration(
                                                              color:
                                                                  textfieldcolor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20)),
                                                          child: Column(
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Container(
                                                                    padding: EdgeInsets
                                                                        .all(1
                                                                            .w),
                                                                    decoration: BoxDecoration(
                                                                        color:
                                                                            textfieldcolor,
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                90),
                                                                        border: Border.all(
                                                                            color:
                                                                                buttoncolor,
                                                                            width:
                                                                                1)),
                                                                    child: Icon(
                                                                      item.notiType ==
                                                                              'chat'
                                                                          ? Icons
                                                                              .chat_outlined
                                                                          : item.notiType == 'booking'
                                                                              ? Icons.bookmark_outline_rounded
                                                                              : item.notiType == 'invoice'
                                                                                  ? Icons.attach_money_rounded
                                                                                  : Icons.quora,
                                                                      color:
                                                                          buttoncolor,
                                                                      size:
                                                                          15.sp,
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      width:
                                                                          3.w),
                                                                  Expanded(
                                                                    // width: 50.w,
                                                                    child: Text(
                                                                      item.notiTitle ??
                                                                          "",
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontFamily:
                                                                            'sofi',
                                                                        color: Colors
                                                                            .black,
                                                                        letterSpacing:
                                                                            1,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Divider(
                                                          color: buttoncolor,
                                                        )
                                                      ],
                                                    ),
                                                  );
                                                }).toList(),
                                                notificationmodal?.notiDetails
                                                                ?.length ==
                                                            0 ||
                                                        notificationmodal
                                                                ?.notiDetails
                                                                ?.length ==
                                                            null
                                                    ? PopupMenuItem(
                                                        child: Center(
                                                        child: Text(
                                                          'No Recent Notifications',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontFamily:
                                                                  'sofi',
                                                              fontSize: 13.sp,
                                                              letterSpacing: 1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                        ),
                                                      ))
                                                    : PopupMenuItem<String>(
                                                        onTap: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                          Get.to(
                                                              NotificationScreen(
                                                            sele: 0,
                                                          ));
                                                        },
                                                        value: 'Option 1',
                                                        child: InkWell(
                                                          onTap: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            Get.to(
                                                                NotificationScreen(
                                                              sele: 0,
                                                            ));
                                                          },
                                                          child: Row(
                                                            children: [
                                                              Center(
                                                                  child: Text(
                                                                "View All",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        15.sp,
                                                                    color:
                                                                        buttoncolor,
                                                                    fontFamily:
                                                                        'get'),
                                                              )),
                                                              Icon(
                                                                Icons
                                                                    .arrow_forward,
                                                                color:
                                                                    buttoncolor,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    20.w),
                                                      ),
                                              ];
                                            },
                                          ),
                                          unreadnotimodal?.status == "1"
                                              ? Positioned(
                                                  top: 1.3.w,
                                                  left: 7.w,
                                                  child: Container(
                                                    width: 4.w,
                                                    height: 4.w,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                        color: Colors.red,
                                                        shape: BoxShape.circle),
                                                    child: Text(
                                                        (unreadnotimodal
                                                                ?.unreadNoti)
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize: 10.sp,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily: 'sofi',
                                                          color: textfieldcolor,
                                                        )),
                                                  ))
                                              : Container()
                                        ],
                                      ),
                                      IconButton(
                                          onPressed: () {
                                            scaffoldKeyviewacc.currentState
                                                ?.openDrawer();
                                          },
                                          icon: Icon(
                                            Icons.menu_rounded,
                                            color: buttoncolor,
                                            size: 18.sp,
                                          )),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 3.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.to(Accommodation1(
                                    isEdit: false,
                                    Acid: "0",
                                  ));
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 5.h,
                                  width: 70.w,
                                  decoration: BoxDecoration(
                                      color: buttoncolor,
                                      borderRadius: BorderRadius.circular(90)),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(
                                        Icons.add,
                                        color: textfieldcolor,
                                        size: 20.sp,
                                      ),
                                      Text(
                                        'Add Accommodation',
                                        style: TextStyle(
                                          color: textfieldcolor,
                                          fontSize: 13.sp,
                                          fontFamily: 'sofi',
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          ViewAccommodationdata?.accommodation?.length ==
                                      null ||
                                  ViewAccommodationdata
                                          ?.accommodation?.length ==
                                      0
                              ? Container(
                                  height: 70.h,
                                  child: Center(
                                      child: Text(
                                    "No Data Available",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13.sp,
                                      fontFamily: 'sofi',
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 2,
                                    ),
                                  )),
                                )
                              : Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 1.w, vertical: 0.5.h),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      for (int i = 0;
                                          i <
                                              (ViewAccommodationdata
                                                      ?.accommodation?.length ??
                                                  0);
                                          i++) ...[
                                        Card(
                                          color: Colors.white60,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          elevation: 0,
                                          margin: EdgeInsets.symmetric(
                                              vertical: 1.h),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 2.w,
                                                vertical: 0.5.h),
                                            child: Column(
                                              children: [
                                                SizedBox(height: 1.5.h),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.person,
                                                      color: buttoncolor,
                                                      size: 18.sp,
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Guests:',
                                                          style: TextStyle(
                                                            fontSize: 15.sp,
                                                            color: buttoncolor,
                                                            fontFamily: 'sofi',
                                                            letterSpacing: 1,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        // Iterating over the list of guests
                                                        ...ViewAccommodationdata
                                                                ?.accommodation?[
                                                                    i]
                                                                .guest!
                                                                .asMap()
                                                                .entries
                                                                .map((entry) {
                                                              final int index =
                                                                  entry.key + 1;
                                                              final guest =
                                                                  entry.value;
                                                              return Text(
                                                                '$index. ${guest.name}',
                                                                style:
                                                                    TextStyle(
                                                                  fontSize:
                                                                      13.sp,
                                                                  color: Colors
                                                                      .black
                                                                      .withOpacity(
                                                                          0.8),
                                                                  fontFamily:
                                                                      'sofi',
                                                                  letterSpacing:
                                                                      1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              );
                                                            }).toList() ??
                                                            [],
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Divider(),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.hotel,
                                                      color: buttoncolor,
                                                      size: 18.sp,
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Number of Rooms:',
                                                          style: TextStyle(
                                                            fontSize: 15.sp,
                                                            color: buttoncolor,
                                                            fontFamily: 'sofi',
                                                            letterSpacing: 1,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        SizedBox(height: 0.5.h),
                                                        SizedBox(
                                                          width: 52.w,
                                                          child: Text(
                                                            ViewAccommodationdata
                                                                    ?.accommodation?[
                                                                        i]
                                                                    .numberOfRooms ??
                                                                "N/A",
                                                            style: TextStyle(
                                                              fontSize: 13.sp,
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.8),
                                                              fontFamily:
                                                                  'sofi',
                                                              letterSpacing: 1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Divider(),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.note_alt,
                                                      color: buttoncolor,
                                                      size: 18.sp,
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Note:',
                                                          style: TextStyle(
                                                            fontSize: 15.sp,
                                                            color: buttoncolor,
                                                            fontFamily: 'sofi',
                                                            letterSpacing: 1,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        SizedBox(height: 0.5.h),
                                                        SizedBox(
                                                          width: 52.w,
                                                          child: Text(
                                                            ViewAccommodationdata
                                                                    ?.accommodation?[
                                                                        i]
                                                                    .note ??
                                                                "N/A",
                                                            style: TextStyle(
                                                              fontSize: 13.sp,
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.8),
                                                              fontFamily:
                                                                  'sofi',
                                                              letterSpacing: 1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Divider(),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.link,
                                                      color: buttoncolor,
                                                      size: 18.sp,
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Link:',
                                                          style: TextStyle(
                                                            fontSize: 15.sp,
                                                            color: buttoncolor,
                                                            fontFamily: 'sofi',
                                                            letterSpacing: 1,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        SizedBox(height: 0.5.h),
                                                        SizedBox(
                                                          width: 52.w,
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              // Copy the link to the clipboard
                                                              Clipboard.setData(
                                                                  ClipboardData(
                                                                text: ViewAccommodationdata
                                                                        ?.accommodation?[
                                                                            i]
                                                                        .link ??
                                                                    "N/A",
                                                              ));
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                  backgroundColor:
                                                                      buttoncolor,
                                                                  content: Text(
                                                                    "Link copied to clipboard!",
                                                                    style:
                                                                        TextStyle(
                                                                      fontFamily:
                                                                          "sofi",
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          15.sp,
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                            child: Text(
                                                              ViewAccommodationdata
                                                                      ?.accommodation?[
                                                                          i]
                                                                      .link ??
                                                                  "N/A",
                                                              style: TextStyle(
                                                                fontSize: 13.sp,
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.8),
                                                                fontFamily:
                                                                    'sofi',
                                                                letterSpacing:
                                                                    1,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 1.h),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 10.w,
                                                      width: 10.w,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                        color: buttoncolor,
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(Icons.edit,
                                                            color:
                                                                Colors.white),
                                                        onPressed: () {
                                                          // Implement the edit functionality here
                                                          log('AA Id = ${ViewAccommodationdata?.accommodation?[i].id}');
                                                          Get.to(Accommodation1(
                                                            isEdit: true,
                                                            Acid: ViewAccommodationdata
                                                                ?.accommodation?[
                                                                    i]
                                                                .id,
                                                          ));
                                                        },
                                                      ),
                                                    ),
                                                    SizedBox(width: 2.w),
                                                    Container(
                                                      height: 10.w,
                                                      width: 10.w,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                        color: buttoncolor,
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(Icons.delete,
                                                            color:
                                                                Colors.white),
                                                        onPressed: () {
                                                          buildErrorDialog2(
                                                            context,
                                                            '',
                                                            'Are You Sure You Want to Remove ?',
                                                            () {
                                                              Get.back();
                                                              deleteaccoumndtionap(
                                                                ViewAccommodationdata
                                                                        ?.accommodation?[
                                                                            i]
                                                                        .id ??
                                                                    "",
                                                              );
                                                            },
                                                            buttonname:
                                                                'Remove',
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 1.h),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ]
                                    ],
                                  ),
                                ),
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(height: 3.h),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  viewguestsap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().AddAGuestviewapi().then((response) async {
          ViewAccommodationdata =
              ViewAccommodationModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              ViewAccommodationdata?.status == "1") {
            log("88888888");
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

  deleteaccoumndtionap(String value) {
    checkInternet().then((internet) async {
      EasyLoading.show(
          status: 'Removing Please Wait ..',
          indicator: CircularProgressIndicator(
            color: Colors.white,
          ));
      if (internet) {
        taskprovider().deleteguestsapi(value.toString()).then((response) async {
          deleateGuestsdata =
              DeleateGuestsModel1.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && deleateGuestsdata?.status == "1") {
            EasyLoading.showSuccess("Removed");
            viewguestsap();
            setState(() {
              isLoading = false;
            });
          } else {
            setState(() {
              EasyLoading.showError("Can\'t Remove");
              isLoading = false;
            });
          }
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }
}
