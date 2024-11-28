import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Authenticate/LoginPage.dart';
import 'package:wedding_planner/chnages/yellowHomePage.dart';
import 'package:wedding_planner/widgets/const.dart';

import '../Authenticate/MainScreen.dart';
import '../widgets/sharedpreferance.dart';

class SplashLogo extends StatefulWidget {
  const SplashLogo({super.key});

  @override
  State<SplashLogo> createState() => _SplashLogoState();
}

class _SplashLogoState extends State<SplashLogo> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getdata();
    Timer(
      Duration(seconds: 3),
      () {
        Get.to(
            userData?.user?.id == null || userData?.user?.id == ""
                ? Get.to(LoginPage())
                : Get.to(YellowHomeScreen(sele: 1,))
           // LoginPage()
        );
      },
    );
  }
  getdata() async {
    userData = await SaveDataLocal.getDataFromLocal();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  height:60.w,
                  width: 60.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.0)
                  ),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.0),
                      child: Image.asset('assets/newlogo.jpeg')
                  )
                // Lottie.asset('assets/pl.json'),
              ),

            ],
          ),
          Text(
            'HUBBBLE TECH',
            style: TextStyle(
              fontFamily: 'wbold',
              fontSize: 20.sp,
              color: buttoncolor,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 1.h),
        ],
      ),
    );
  }
}
