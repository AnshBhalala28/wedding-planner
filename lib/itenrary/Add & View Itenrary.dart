import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Modal/EmailSendModel.dart';
import 'package:wedding_planner/Modal/deleteItineraryModal.dart';
import 'package:wedding_planner/Modal/itienraryModal.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/load.dart';

import '../Modal/VenuedetailModal.dart';
import '../Modal/itenraryUploadModal.dart';
import '../Provider/taskprovider.dart';
import '../widgets/buildErrorDialog.dart';
import '../widgets/const.dart';
import '../widgets/headerwidget.dart';
import 'Itenrary Details.dart';

class AddViewItenrary extends StatefulWidget {
  const AddViewItenrary({super.key});

  @override
  State<AddViewItenrary> createState() => _AddViewItenraryState();
}

final GlobalKey<ScaffoldState> scaffoldKey16 = GlobalKey<ScaffoldState>();
bool isLoading = true;
bool mailSending = false;
File? _pickedFile;

class _AddViewItenraryState extends State<AddViewItenrary> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    IteinraryApi();
    venueap();
  }

  @override
  Widget build(BuildContext context) {
    bool isPhone = MediaQuery.of(context).size.shortestSide < 600;
    return commanScreen(
      isLoading: isLoading,
      scaffold: Scaffold(
        backgroundColor: bgcolor,
        key: scaffoldKey16,
        drawer: drawer1(),
        body: isLoading
            ? Container()
            : Column(
                children: [
                  SizedBox(
                    height: 5.h,
                  ),
                  header(
                      text: "Itinerary",
                      callback1: () {
                        scaffoldKey16.currentState?.openDrawer();
                      }),
                  SizedBox(height: 1.h),
                  itienrarymodal?.status == "0" && itienrarymodal?.data == null
                      ? Container()
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              height: isPhone ? 0.h : 7.h,
                            ),
                            InkWell(
                                onTap: () {
                                  buildErrorDialog2(context, '',
                                      'Are You Sure You Want to Remove Your Itinerary This Can\'t be Undone ?',
                                      () {
                                    Get.back();
                                    deleteitineraryApi();
                                  }, buttonname: 'Remove');
                                },
                                child: Icon(
                                  CupertinoIcons.trash,
                                  color: Colors.red,
                                  size: 15.sp,
                                )),
                            SizedBox(width: 3.w),
                          ],
                        ),
                  mailSending
                      ? Container(
                          height: 75.h,
                          child: Center(
                            child: CupertinoActivityIndicator(),
                          ),
                        )
                      : itienrarymodal?.status == "0" &&
                              itienrarymodal?.data == null
                          ? Container(
                              height: 83.h,
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset('assets/Upload.png',
                                        height: 27.h, color: buttoncolor),
                                    SizedBox(height: 3.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 2.7.w),
                                        InkWell(
                                          onTap: () {
                                            addcheklistdialog();
                                          },
                                          child: Text(
                                            'Upload Your File / Image',
                                            style: TextStyle(
                                                color: buttoncolor,
                                                fontSize: 15.5.sp,
                                                fontFamily: 'sofi',
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 1.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 2.7.w),
                                        Text(
                                          'or',
                                          style: TextStyle(
                                              color: buttoncolor,
                                              fontSize: 15.5.sp,
                                              fontFamily: 'sofi',
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 1.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 2.7.w),
                                        InkWell(
                                          onTap: () {
                                            addcheklistmaildialog();
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: 55.w,
                                            height: 4.5.h,
                                            decoration: BoxDecoration(
                                              color: buttoncolor,
                                              borderRadius:
                                                  BorderRadius.circular(25.sp),
                                            ),
                                            child: Text(
                                              'Share File via email',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14.sp,
                                                fontFamily: 'sofi',
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5.w),
                                  ]),
                            )
                          : Container(
                              height: 78.h,
                              child: InkWell(
                                onTap: () {
                                  String filePath =
                                      itienrarymodal?.data?.filePath ?? "";
                                  print(filePath);
                                  if (filePath.endsWith('.pdf')) {
                                    Get.to(ItenraryDetails(link: filePath));
                                  } else if (filePath.isNotEmpty) {
                                    // Assuming it's an image if it's not a PDF
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          content: Stack(
                                            children: [
                                              CachedNetworkImage(
                                                fit: BoxFit.cover,
                                                imageUrl: filePath ?? '',
                                                progressIndicatorBuilder: (context,
                                                        url, progress) =>
                                                    Center(
                                                        child:
                                                            CircularProgressIndicator()),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        Image.asset(
                                                  'assets/def.jpeg',
                                                ),
                                              ),
                                              Positioned(
                                                  top: 1.h,
                                                  left: 58.w,
                                                  child: Container(
                                                      height: 10.w,
                                                      width: 10.w,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(100),
                                                        color: buttoncolor,
                                                      ),
                                                      child: InkWell(
                                                          onTap: () {
                                                            Get.back();
                                                          },
                                                          child: Icon(
                                                            Icons.close,
                                                            color: Colors.white,
                                                          ))))
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                  }
                                },
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                          (itienrarymodal?.data?.filePath
                                                      .toString())!
                                                  .endsWith('.pdf')
                                              ? 'assets/pdf.png'
                                              : 'assets/VImage.png',
                                          height: 27.h,
                                          color: buttoncolor),
                                      SizedBox(height: 2.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(width: 2.7.w),
                                          Text(
                                            (itienrarymodal?.data?.filePath
                                                        .toString())!
                                                    .endsWith('.pdf')
                                                ? 'View Your File'
                                                : 'View Your Image',
                                            style: TextStyle(
                                                color: buttoncolor,
                                                fontSize: 15.5.sp,
                                                fontFamily: 'sofi',
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ]),
                              ),
                            ),
                  // Add the "Send File to Email" button below
                ],
              ),
      ),
    );
  }

  addcheklistdialog() {
    bool isPhone = MediaQuery.of(context).size.shortestSide < 600;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: bgcolor,
          child: Stack(
            children: [
              Container(
                  width: 80.w,
                  child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: Text(
                                'Add Itinerary File / Image',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontFamily: 'sofi',
                                    color: buttoncolor,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    FilePickerResult? result =
                                        await FilePicker.platform.pickFiles();
                                    if (result != null) {
                                      setState(() {
                                        _pickedFile = File(result
                                            .files.single.path
                                            .toString());
                                        IteinraryUploadApi();

                                        Get.back();
                                      });
                                    } else {}
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.all(2.5.w),
                                    decoration: BoxDecoration(
                                        color: buttoncolor,
                                        borderRadius:
                                            BorderRadius.circular(25)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          CupertinoIcons.add,
                                          size: 17.sp,
                                          color: Colors.white,
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        Text(
                                          'Add Your File / Image',
                                          style: TextStyle(
                                              fontSize: 13.sp,
                                              fontFamily: 'sofi',
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                          ],
                        ),
                      ))),
              Positioned(
                  right: isPhone ? 0 : 2.w,
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        CupertinoIcons.clear_circled_solid,
                        size: 15.sp,
                      )))
            ],
          ),
        );
      },
    );
  }

  addcheklistmaildialog() {
    bool isPhone = MediaQuery.of(context).size.shortestSide < 600;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: bgcolor,
          child: Stack(
            children: [
              Container(
                  width: 80.w,
                  child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: Text(
                                'Add Itinerary File / Image and Share via Email',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 15.sp,
                                    fontFamily: 'sofi',
                                    color: buttoncolor,
                                    fontWeight: FontWeight.bold,
                                    height: 0.17.h,
                                    letterSpacing: 1),
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    FilePickerResult? result =
                                        await FilePicker.platform.pickFiles();
                                    if (result != null) {
                                      setState(() {
                                        _pickedFile = File(result
                                            .files.single.path
                                            .toString());
                                        IteinraryMailUploadApi();

                                        Get.back();
                                      });
                                    } else {}
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.all(2.5.w),
                                    decoration: BoxDecoration(
                                        color: buttoncolor,
                                        borderRadius:
                                            BorderRadius.circular(25)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          CupertinoIcons.add,
                                          size: 17.sp,
                                          color: Colors.white,
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        Text(
                                          'Add Your File / Image',
                                          style: TextStyle(
                                              fontSize: 13.sp,
                                              fontFamily: 'sofi',
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                          ],
                        ),
                      ))),
              Positioned(
                  right: isPhone ? 0 : 2.w,
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        CupertinoIcons.clear_circled_solid,
                        size: 15.sp,
                      )))
            ],
          ),
        );
      },
    );
  }

  IteinraryApi() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().itienraryapi().then((response) async {
          itienrarymodal = ItienraryModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && itienrarymodal?.status == "1") {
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

  IteinraryUploadApi() {
    EasyLoading.show(
        status: 'Uploading Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    print('here');
    final Map<String, String> data = {};
    data['itinerary_file'] = _pickedFile!.path;
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().itenraryuploadapi(data).then((response) async {
          iteneryupload =
              ItienraryuploadModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && iteneryupload?.status == "1") {
            EasyLoading.showSuccess("Uploaded");
            // Fluttertoast.showToast(
            //     msg: "Itinerary Uploaded Successfully",
            //     toastLength: Toast.LENGTH_SHORT,
            //     timeInSecForIosWeb: 1,
            //     backgroundColor: buttoncolor,
            //     textColor: Colors.white,
            //     fontSize: 11.sp);
            IteinraryApi();
          } else {
            EasyLoading.showError("Can't Uploaded");
            IteinraryApi();
          }
        });
      } else {
        EasyLoading.showError("Can't Uploaded");
        IteinraryApi();
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  IteinraryMailUploadApi() {
    EasyLoading.show(
        status: 'Uploading Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    print('here');
    final Map<String, String> data = {};
    data['itinerary_file'] = _pickedFile!.path;
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().itenraryuploadapi(data).then((response) async {
          iteneryupload =
              ItienraryuploadModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && iteneryupload?.status == "1") {
            EasyLoading.showSuccess("Uploaded");

            IteinraryApi();
            sendmailap();
          } else {
            EasyLoading.showError("Can't Uploaded");
            IteinraryApi();
          }
        });
      } else {
        EasyLoading.showError("Can't Uploaded");
        IteinraryApi();
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  deleteitineraryApi() {
    EasyLoading.show(
        status: 'Removing Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    final Map<String, String> data = {};
    data['Itenerary_id'] = itienrarymodal?.data?.id ?? '';
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().deleteItinerary(data).then((response) async {
          deleteitinerary =
              deleteItineraryModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              deleteitinerary?.status == "Success") {
            EasyLoading.showSuccess("Removed");
            IteinraryApi();
          } else {
            EasyLoading.showError("Can\'t Remove");
          }
        });
      } else {
        EasyLoading.showError("Can\'t Remove");
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  sendmailap() {
    setState(() {
      mailSending = true;
    });
    EasyLoading.show(
        status: 'Sending Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    final Map<String, String> data = {};
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().sendemailapi(data).then((response) async {
          EmailSenddata = EmailSendModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && EmailSenddata?.status == "1") {
            EasyLoading.dismiss();
            Fluttertoast.showToast(
                msg:
                    "Itinerary Send To Successfully ${venuedetail?.venueDetails?.email == "" || venuedetail?.venueDetails?.email == null ? "N/A" : venuedetail?.venueDetails?.email ?? ""}",
                toastLength: Toast.LENGTH_SHORT,
                timeInSecForIosWeb: 4,
                backgroundColor: buttoncolor,
                textColor: Colors.white,
                fontSize: 11.sp);
            setState(() {
              mailSending = false;
            });
            IteinraryApi();
          } else {
            // EasyLoading.showError("Can't Send");
            setState(() {
              mailSending = false;
            });
            IteinraryApi();
          }
        });
      } else {
        EasyLoading.showError("Can't Send");
        setState(() {
          mailSending = false;
        });
        IteinraryApi();
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  venueap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().venuedeatilapi().then((response) async {
          venuedetail = VenuedetailModal.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && venuedetail?.status == "1") {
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
}
