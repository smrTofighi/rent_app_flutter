import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:rent_app_flutter/gen/assets.gen.dart';
import 'package:rent_app_flutter/presentation/pages/car_list_page.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Spacer(),
          Container(
            width: double.infinity,
            height: 400,
            padding: EdgeInsets.fromLTRB(0, 12, 65, 12),
            child: Image.asset(Assets.cars.taraFront.path, fit: BoxFit.cover),
          ).animate().fade(),
          Gap(50),
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سفری راحت با اجاره\nماشین دلخواهت',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().moveX(begin: 45,end: 0),
                Gap(10),
                Text(
                  'بدون نگرانی و با اطمینان کامل\nبا ماشین دلخواهت سفر کن',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ).animate().moveX(begin: 45,end: 0, delay: 200.milliseconds),
                Gap(20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CarListPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.black,
                    fixedSize: Size(320, 55),
                  ),

                  child: Text(
                    'شروع',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Gap(50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
