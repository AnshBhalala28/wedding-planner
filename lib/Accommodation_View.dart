import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Accommodation_New.dart';
import 'package:wedding_planner/Modal/ViewAccommodationModel.dart';
import 'package:wedding_planner/Provider/taskprovider.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/headerwidget.dart';
import 'package:wedding_planner/widgets/load.dart';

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
    return  commanScreen(
      isLoading:isLoading ,
      scaffold: Scaffold(
        backgroundColor: bgcolor,
        key: scaffoldKeyviewacc,
        drawer: drawer1(),
        body:  isLoading?Container():Padding(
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
                      header(
                          text: "Accommodation",
                          callback1: () {
                            scaffoldKeyviewacc.currentState?.openDrawer();
                          }),
                      SizedBox(height:3.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              Get.to(Accommodation1());
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 5.h,
                              width: 48.w,
                              decoration: BoxDecoration(
                                  color: buttoncolor,
                                  borderRadius: BorderRadius.circular(90)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(
                                    Icons.add,
                                    color: textfieldcolor,
                                    size: 20.sp,
                                  ),
                                  Text(
                                    'Add Guests',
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
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 0.5.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ...List.generate(
                              (_isExpanded ? ViewAccommodationdata?.accommodation?.length : 3) ?? 0,
                                  (i) {
                                final accommodation = ViewAccommodationdata?.accommodation?[i];
                                return Card(
                                  color: Colors.white60,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  elevation: 0,
                                  margin: EdgeInsets.symmetric(vertical: 1.h),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Guests:',
                                                  style: TextStyle(
                                                    fontSize: 15.sp,
                                                    color: buttoncolor,
                                                    fontFamily: 'sofi',
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                ...?accommodation?.guest?.asMap().entries.map((entry) {
                                                  final int index = entry.key + 1;
                                                  final guest = entry.value;
                                                  return Text(
                                                    '$index. ${guest.name}',
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
                                                      color: Colors.black.withOpacity(0.8),
                                                      fontFamily: 'sofi',
                                                      letterSpacing: 1,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  );
                                                }).toList(),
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Number of Rooms:',
                                                  style: TextStyle(
                                                    fontSize: 15.sp,
                                                    color: buttoncolor,
                                                    fontFamily: 'sofi',
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 0.5.h),
                                                SizedBox(
                                                  width: 52.w,
                                                  child: Text(
                                                    accommodation?.numberOfRooms ?? "N/A",
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
                                                      color: Colors.black.withOpacity(0.8),
                                                      fontFamily: 'sofi',
                                                      letterSpacing: 1,
                                                      fontWeight: FontWeight.bold,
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Note:',
                                                  style: TextStyle(
                                                    fontSize: 15.sp,
                                                    color: buttoncolor,
                                                    fontFamily: 'sofi',
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 0.5.h),
                                                SizedBox(
                                                  width: 52.w,
                                                  child: Text(
                                                    accommodation?.note ?? "N/A",
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
                                                      color: Colors.black.withOpacity(0.8),
                                                      fontFamily: 'sofi',
                                                      letterSpacing: 1,
                                                      fontWeight: FontWeight.bold,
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Link:',
                                                  style: TextStyle(
                                                    fontSize: 15.sp,
                                                    color: buttoncolor,
                                                    fontFamily: 'sofi',
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 0.5.h),
                                                SizedBox(
                                                  width: 52.w,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      // Copy the link to the clipboard
                                                      Clipboard.setData(ClipboardData(text: accommodation?.link ?? "N/A"));
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(
                                                          backgroundColor: buttoncolor,
                                                            content: Text("Link copied to clipboard!",style: TextStyle(
                                                          fontFamily: "sofi",
                                                          color: Colors.white,
                                                          fontSize: 15.sp,
                                                        ),)),
                                                      );
                                                    },
                                                    child: Text(
                                                      accommodation?.link ?? "N/A",
                                                      style: TextStyle(
                                                        fontSize: 13.sp,
                                                        color: Colors.black.withOpacity(0.8),
                                                        fontFamily: 'sofi',
                                                        letterSpacing: 1,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),))
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 1.h),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: 10.w,
                                              width: 10.w,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(50),
                                                color: buttoncolor,

                                              ),
                                              child: IconButton(
                                                icon: Icon(Icons.edit, color: Colors.white),
                                                onPressed: () {
                                                  // Implement the edit functionality here
                                                  print("Edit clicked for accommodation $i");
                                                },
                                              ),
                                            ),
                                            SizedBox(
                                              width: 2.w,
                                            ),
                                            Container(
                                              height: 10.w,
                                              width: 10.w,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(50),
                                                color: buttoncolor,

                                              ),
                                              child: IconButton(
                                                icon: Icon(Icons.delete, color: Colors.white),
                                                onPressed: () {
                                                  buildErrorDialog2(context, '',
                                                      'Are You Sure You Want to Remove Your Itinerary This Can\'t be Undone ?',
                                                          () {
                                                        Get.back();
                                                        deleteaccoumndtionap(ViewAccommodationdata
                                                            ?.accommodation?[i].id ??
                                                            "");
                                                      }, buttonname: 'Remove');
                                                },
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(

                                          height: 1.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            if ((ViewAccommodationdata?.accommodation?.length ?? 0) > 3)
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _isExpanded = !_isExpanded;
                                  });
                                },
                                child: Container(
                                  width: 70.w,
                                  height: 5.h,
                                  decoration: BoxDecoration(
                                    color: buttoncolor,
                                    borderRadius: BorderRadius.circular(25.sp),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _isExpanded ? 'View Less..' : 'View More..',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "sofi",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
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
      ),
    );
  }

  viewguestsap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().AddAGuestviewapi().then((response) async {
          ViewAccommodationdata = ViewAccommodationModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && ViewAccommodationdata?.status == "1") {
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

  deleteaccoumndtionap( String value) {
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
          if (response.statusCode == 200 &&
              deleateGuestsdata?.status == "1") {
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




