import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Modal/DeleateModel.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/headerwidget.dart';
import 'package:wedding_planner/widgets/load.dart';
import 'package:wedding_planner/widgets/pdfView.dart';

import 'Modal/ContractsUploadModel.dart';
import 'Modal/GetcontractsListModel.dart';
import 'Provider/taskprovider.dart';

class Contracts extends StatefulWidget {
  const Contracts({super.key});

  @override
  State<Contracts> createState() => _ContractsState();
}

TextEditingController _title = TextEditingController();
final GlobalKey<ScaffoldState> scaffoldKeycont = GlobalKey<ScaffoldState>();
bool isLoading = true;
File? _pickedFile;

class _ContractsState extends State<Contracts> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      isLoading = true;
    });
    contractsview();
  }

  @override
  Widget build(BuildContext context) {
    return commanScreen(
      isLoading: isLoading,
      scaffold: Scaffold(
        backgroundColor: bgcolor,
        key: scaffoldKeycont,
        drawer: drawer1(),
        body: isLoading
            ? Container()
            : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        height: 4.h,
                      ),
                      header(
                          text: "Contracts",
                          callback1: () {
                            scaffoldKeycont.currentState?.openDrawer();
                          }),
                      SizedBox(
                        height: 2.h,
                      ),
                      GestureDetector(
                        onTap: () {
                          addcheklistdialog();
                        },
                        child: Container(
                          width: 45.w,
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                              vertical: 0.5.h, horizontal: 2.w),
                          decoration: BoxDecoration(
                            color: buttoncolor,
                            borderRadius: BorderRadius.circular(25.sp),
                          ),
                          child: Center(
                              child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18.sp,
                              ),
                              Text(
                                "Upload Files",
                                style: TextStyle(
                                    fontSize: 15.sp,
                                    color: Colors.white,
                                    fontFamily: 'sofi'),
                              ),
                            ],
                          )),
                        ),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      GetcontractsListdata?.data?.length == null ||
                              GetcontractsListdata?.data?.length == 0
                          ? Container(
                              height: 85.h,
                              alignment: Alignment.center,
                              child: Text(
                                "No File Available",
                                style: TextStyle(
                                  fontFamily: "sofi",
                                  color: Colors.black.withOpacity(0.8),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.sp,
                                  letterSpacing: 1,
                                ),
                              ),
                            )
                          : Column(
                              children: [
                                for (var i = 0;
                                    i <
                                        (GetcontractsListdata?.data?.length ??
                                            0);
                                    i++)
                                  Stack(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 0.5.h),
                                        padding: EdgeInsets.all(2.w),
                                        width:
                                            MediaQuery.of(context).size.width,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(25),
                                          color: Color(0xffecf3ef),
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: 1.w),
                                                  height: 12.w,
                                                  width: 13.w,
                                                  child: Icon(
                                                    Icons.picture_as_pdf,
                                                    color: buttoncolor,
                                                    size: 24.sp,
                                                  ),
                                                ),
                                                SizedBox(width: 2.w),
                                                SizedBox(
                                                  width: 70.w,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        GetcontractsListdata
                                                                ?.data?[i]
                                                                .contactTitle ??
                                                            "N/A",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                          fontFamily: "sofi",
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 13.sp,
                                                          letterSpacing: 1,
                                                        ),
                                                      ),
                                                      Text(
                                                        GetcontractsListdata
                                                                ?.data?[i]
                                                                .contractDesc
                                                                ?.split('/')
                                                                .last ??
                                                            "",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                          fontFamily: "sofi",
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 13.sp,
                                                          letterSpacing: 1,
                                                        ),
                                                      ),
                                                      Row(
                                                        children: [
                                                          Icon(Icons.visibility,
                                                              color:
                                                                  buttoncolor,
                                                              size: 16.sp),
                                                          GestureDetector(
                                                            onTap: () {
                                                              // View logic
                                                              const String
                                                                  baseUrl =
                                                                  "https://wedding.londontechequity.co.uk/portal/public/contracts_file/";
                                                              String? fullUrl = GetcontractsListdata
                                                                          ?.data?[
                                                                              i]
                                                                          .contractFile !=
                                                                      null
                                                                  ? baseUrl +
                                                                      GetcontractsListdata!
                                                                          .data![
                                                                              i]
                                                                          .contractFile!
                                                                  : null;
                                                              if (fullUrl !=
                                                                  null) {
                                                                Get.to(
                                                                  PdfView(
                                                                      link:
                                                                          fullUrl),
                                                                );
                                                              }
                                                            },
                                                            child: Text(
                                                              " View",
                                                              style: TextStyle(
                                                                color:
                                                                    buttoncolor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    13.5.sp,
                                                                fontFamily:
                                                                    "sofi",
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width: 5.w),
                                                          Icon(Icons.download,
                                                              color:
                                                                  buttoncolor,
                                                              size: 16.sp),
                                                          GestureDetector(
                                                            onTap: () async {
                                                              // Download logic
                                                              const String
                                                                  baseUrl =
                                                                  "https://wedding.londontechequity.co.uk/portal/public/contracts_file/";
                                                              String? fullUrl = GetcontractsListdata
                                                                          ?.data?[
                                                                              i]
                                                                          .contractFile !=
                                                                      null
                                                                  ? baseUrl +
                                                                      GetcontractsListdata!
                                                                          .data![
                                                                              i]
                                                                          .contractFile!
                                                                  : null;
                                                              if (fullUrl !=
                                                                  null) {
                                                                Fluttertoast
                                                                    .showToast(
                                                                  msg:
                                                                      "Downloading ${GetcontractsListdata?.data?[i].contractDesc}",
                                                                  toastLength: Toast
                                                                      .LENGTH_SHORT,
                                                                );
                                                              }
                                                            },
                                                            child: Text(
                                                              " Download",
                                                              style: TextStyle(
                                                                color:
                                                                    buttoncolor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    13.5.sp,
                                                                fontFamily:
                                                                    "sofi",
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 1.h),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 2.5.w,
                                        right: 3.w,
                                        child: GestureDetector(
                                          onTap: () {
                                            buildErrorDialog2(context, '',
                                                'Are You Sure You Want to Remove Your Itinerary This Can\'t be Undone ?',
                                                () {
                                              Get.back();
                                              deleatecont(GetcontractsListdata
                                                      ?.data?[i].id ??
                                                  "");
                                            }, buttonname: 'Remove');
                                          },
                                          child: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                            size: 15.sp,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            )
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  deleatecont(String value) {
    EasyLoading.show(
        status: 'Removing Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    final Map<String, String> data = {};
    print(data);
    data['Contract_id'] = value.toString();
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().contardeleteapi(data).then((response) async {
          Deleatedata = DeleateModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && Deleatedata?.status == "1") {
            print("datab remove");
            EasyLoading.showSuccess("Removed");
            contractsview();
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

  contractsview() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().contarstlistapi().then((response) async {
          GetcontractsListdata =
              GetcontractsListModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              GetcontractsListdata?.status == "1") {
            print("Data Added");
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
                  padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            'Add Contracts Files',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontFamily: 'sofi',
                              color: buttoncolor,
                              fontWeight: FontWeight.bold,
                              height: 0.17.h,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        SizedBox(height: 3.h),
                        TextFormField(
                          controller: _title,
                          onChanged: (value) {},
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Meeting Title';
                            }
                            return null;
                          },
                          style: TextStyle(
                              color: Colors.black.withOpacity(0.67),
                              fontFamily: 'Meta1'),
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.title,
                              color: buttoncolor,
                              size: 15.sp,
                            ),
                            border: InputBorder.none,
                            fillColor: textfieldcolor,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide(color: textfieldcolor)),
                            disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide(color: textfieldcolor)),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide(color: textfieldcolor)),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide(color: textfieldcolor)),
                            hintText: 'Title',
                            hintStyle: TextStyle(
                              color: Colors.black.withOpacity(0.67),
                              fontFamily: 'Meta1',
                              fontSize: isPhone ? 10.sp : 15.sp,
                            ),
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
                                    _pickedFile =
                                        File(result.files.single.path!);
                                    contarctap();
                                    // Assign the selected file
                                    Get.back(); // Close the dialog after picking the file
                                  });
                                } else {
                                  // User canceled the picker
                                }
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.all(2.5.w),
                                decoration: BoxDecoration(
                                  color: buttoncolor,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      CupertinoIcons.add,
                                      size: 17.sp,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      'Add Your File',
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        fontFamily: 'sofi',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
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
                  ),
                ),
              ),
              Positioned(
                right: isPhone ? 0 : 2.w,
                child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(
                    CupertinoIcons.clear_circled_solid,
                    size: 15.sp,
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  contarctap() {
    EasyLoading.show(
        status: 'Uploading Please Wait ..',
        indicator: CircularProgressIndicator(
          color: Colors.white,
        ));
    print('here');
    final Map<String, String> data = {};
    data['contract_title'] = _title.text.toString();
    data['contract_file'] = _pickedFile!.path;
    print(data);
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().contractfileuploadapi(data).then((response) async {
          ContractsUploaddata =
              ContractsUploadModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              ContractsUploaddata?.status == "1") {
            EasyLoading.showSuccess("Uploaded");
            setState(() {
              _title.clear();
            });
            // Fluttertoast.showToast(
            //     msg: "Itinerary Uploaded Successfully",
            //     toastLength: Toast.LENGTH_SHORT,
            //     timeInSecForIosWeb: 1,
            //     backgroundColor: buttoncolor,
            //     textColor: Colors.white,
            //     fontSize: 11.sp);
            contractsview();
          } else {
            EasyLoading.showError("Can't Uploaded");
            contractsview();
          }
        });
      } else {
        EasyLoading.showError("Can't Uploaded");
        contractsview();
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  Future<void> _downloadFile(String? url) async {
    if (url == null || !Uri.parse(url).isAbsolute) {
      // Corrected URL validation
      Fluttertoast.showToast(
        msg: 'Invalid PDF URL',
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 13.sp,
      );
      return;
    }

    try {
      EasyLoading.show(status: 'Downloading...');
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final fileName =
            'Downloaded_File_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final documentsDirectory = await getApplicationDocumentsDirectory();
        final filePath = '${documentsDirectory.path}/$fileName';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        EasyLoading.dismiss();
        EasyLoading.showSuccess('File downloaded successfully');
        Fluttertoast.showToast(
          msg: 'File downloaded to: $filePath',
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: Color(0xff232323),
          textColor: Colors.white,
          fontSize: 13.sp,
        );
      } else {
        throw Exception('Failed to download file: ${response.statusCode}');
      }
    } catch (e) {
      print('Error downloading file: $e');
      EasyLoading.dismiss();
      EasyLoading.showError('Failed to download file');
      Fluttertoast.showToast(
        msg: 'Failed to download file',
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 13.sp,
      );
    }
  }
}
