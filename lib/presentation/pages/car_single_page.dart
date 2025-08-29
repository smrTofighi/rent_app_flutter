import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:rent_app_flutter/core/utils/helper.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/presentation/pages/car_map_page.dart';
import 'package:rent_app_flutter/presentation/widgets/car_info_row.dart';
import 'package:rent_app_flutter/presentation/widgets/mini_map.dart';

class CarSinglePage extends StatefulWidget {
  const CarSinglePage({super.key, required this.car});

  final CarEntity car;

  @override
  State<CarSinglePage> createState() => _CarSinglePageState();
}

class _CarSinglePageState extends State<CarSinglePage> {
  void showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('به علت کندی سرور تصاویر دیر نمایش میدهد')),
    );
  }

  int activeIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(
        Duration(seconds: 2),
            () => showSnackbar(),
      );
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Iconsax.arrow_left_1_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CachedNetworkImage(
                imageUrl: widget.car.images[activeIndex],
                imageBuilder: (context, imageProvider) =>
                    Image.network(
                          widget.car.images[activeIndex],
                          key: ValueKey(widget.car.images[activeIndex]),
                        )
                        .animate(key: ValueKey(activeIndex))
                        .fade(duration: 500.ms)
                        .slide(
                          begin: const Offset(-0.2, 0),
                          curve: Curves.easeOut,
                        ),
                height: 145,
                width: double.infinity,
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
              ),
              Gap(10),
              Divider(),
              Gap(10),
              Text(
                convertToPersianNumber(widget.car.model),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              Gap(12),
              Text(
                "موتور ${widget.car.engine}",
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),
              Gap(12),
              Divider(),
              Gap(12),
              Text(
                'رنگ های موجود',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Gap(12),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ListView.builder(
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        activeIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      width: 45,
                      height: 45,
                      padding: EdgeInsets.all(3),
                      margin: EdgeInsets.only(left: 8),
                      duration: Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          width: 3,
                          color: index == activeIndex
                              ? Colors.grey.shade700
                              : Colors.transparent,
                        ),
                      ),
                      child: Center(
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          width: 35,
                          height: 35,

                          decoration: BoxDecoration(
                            color: Color(
                              int.parse("0xFF${widget.car.colors[index]}"),
                            ),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                    ),
                  ),
                  itemCount: widget.car.colors.length,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(15),
              Divider(),
              Gap(15),
              Column(
                spacing: 18,
                children: [
                  CarInfoRow(
                    title: '${widget.car.maxRange} کیلومتر',
                    desc: 'حداکثر مسافت',
                    icon: Iconsax.routing_outline,
                  ),
                  CarInfoRow(
                    title: '${widget.car.fuelTank} لیتر',
                    desc: 'حجم باک سوخت',
                    icon: Iconsax.gas_station_outline,
                  ),
                  CarInfoRow(
                    title: '${widget.car.capacity} نفر',
                    desc: 'تعداد سرنشینان',
                    icon: Iconsax.user_bold,
                  ),
                ],
              ),
              MiniMap(location: widget.car.location),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CarMapPage(car: widget.car),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                  backgroundColor: Colors.blueAccent,
                ),
                child: Text(
                  'رزرو ${widget.car.model}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
