import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:rent_app_flutter/core/utils/helper.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/gen/assets.gen.dart';
import 'package:rent_app_flutter/presentation/pages/car_single_page.dart';

class CarCard extends StatelessWidget {
  const CarCard({super.key, required this.car});

  final CarEntity car;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CarSinglePage(car: car)),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color(0xFFF3F3F3),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black12, spreadRadius: 5, blurRadius: 10),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: car.images[1],
              imageBuilder: (context, imageProvider) => Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 15),
                height: 130,
                child: Image.network(car.images[1]).animate().fade(),
              ),
              placeholder: (context, url) => SizedBox(
                width: double.infinity,
                height: 130,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Text('error'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    car.brand,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.deepOrange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Iconsax.gas_station_bold,
                        color: Colors.white,
                        size: 20,
                      ),
                      Text(
                        ' ${convertToPersianNumber(car.fuelTank.toString())} لیتر',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(10),
            Text(
              convertToPersianNumber(car.model),
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Gap(5),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Text('قم'),
                SizedBox(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    spacing: 2,
                    children: [
                      Text(
                        convertToPersianNumber(
                          addCommaToNumber(car.pricePerDay),
                        ),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      ImageIcon(
                        AssetImage(Assets.images.toman.path),
                        color: Colors.white,
                        size: 32,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
