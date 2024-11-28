import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/headerwidget.dart';
import 'package:wedding_planner/widgets/pdfView.dart';

import 'Modal/GetcontractsListModel.dart';
import 'Provider/taskprovider.dart';

class Contracts extends StatefulWidget {
  const Contracts({super.key});

  @override
  State<Contracts> createState() => _ContractsState();
}
final GlobalKey<ScaffoldState> scaffoldKeycont = GlobalKey<ScaffoldState>();
bool isLoading = true;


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
    return  Scaffold(
      backgroundColor: bgcolor,
      key: scaffoldKeycont,
      drawer: drawer1(),
      body: Column(
        children: [
          SizedBox(
            height: 5.h,
          ),
          header(
              text: "Contracts",
              callback1: () {
                scaffoldKeycont.currentState?.openDrawer();
              }),
          SizedBox(height: 1.h),
      Column(
        children: [
          for (var i = 0;
          i <
              (GetcontractsListdata?.data?.length ?? 0);
          // Show only up to 4 items
          i++)
            InkWell(
              onTap: () {
                // Base URL where PDF files are hosted
                const String baseUrl = "https://wedding.londontechequity.co.uk/portal/public/contracts_file/";
                // Construct the full URL
                String? fullUrl = GetcontractsListdata?.data?[i].contractFile != null
                    ? baseUrl + GetcontractsListdata!.data![i].contractFile!
                    : null;
                if (fullUrl != null) {
                  Get.to(
                    PdfView(link: fullUrl),
                  );
                }
              },

              child: Container(
                margin: EdgeInsets.symmetric(vertical: 0.5.h),
                padding: EdgeInsets.all(2.w),
                // height: 12.h,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Color(0xffecf3ef)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                                margin:
                                EdgeInsets.symmetric(horizontal: 1.w),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(900),
                                ),
                                height: 12.w,
                                width: 13.w,
                                // padding: EdgeInsets.all(1.w),
                                child:Icon(Icons.picture_as_pdf)
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            SizedBox(
                              width: 70.w,
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    GetcontractsListdata?.data?[i].contactTitle ?? "N/A",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontFamily: "sofi",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.sp,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  Text(
                                    GetcontractsListdata?.data?[i].contractDesc?.split('/').last ?? "",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontFamily: "sofi",
                                      color: Colors.black.withOpacity(0.8),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.sp,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],

      )
        ],
      ),
    );
  }


  contractsview() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().contarstlistapi().then((response) async {
          GetcontractsListdata = GetcontractsListModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 && GetcontractsListdata?.status == "0") {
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
