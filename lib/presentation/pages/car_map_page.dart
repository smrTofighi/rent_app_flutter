import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:gap/gap.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:rent_app_flutter/core/utils/helper.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/presentation/bloc/address_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class CarMapPage extends StatelessWidget {
  const CarMapPage({super.key, required this.car});

  final CarEntity car;

  void _shareLocation() {
    final url =
        "https://www.google.com/maps/search/?api=1&query=${car.location.latitude},${car.location.longitude}";
    SharePlus.instance.share(ShareParams(text: url, title: 'موقعیت خودرو'));

  }

  Future<void> _openMap ()async{
    final url = Uri.parse('https://www.google.com/maps/dir/?api=1&destination=${car.location.latitude},${car.location.longitude}');
    await launchUrl(url, mode: LaunchMode.externalApplication);

  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AddressBloc()..add(GetAddressLocationEvent(location: car.location)),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Iconsax.arrow_left_1_outline),
            ),
          ],
          centerTitle: true,
          title: Text('موقعیت خودرو'),
        ),
        body: FlutterMap(
          options: MapOptions(
            initialCenter: LatLng(
              car.location.latitude,
              car.location.longitude,
            ),
            initialZoom: 14,

            // interactionOptions: InteractionOptions(
            //   flags: InteractiveFlag.none,
            // ),
          ),
          children: [
            TileLayer(
              urlTemplate: "https://a.tile.openstreetmap.de/{z}/{x}/{y}.png",
              userAgentPackageName: 'com.example.app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  width: 80.0,
                  height: 80.0,
                  point: LatLng(car.location.latitude, car.location.longitude),
                  child: const Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 40.0,
                  ),
                ),
              ],
            ),
          ],
        ),
        extendBody: true,
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          width: double.infinity,
          height: MediaQuery.sizeOf(context).height * 0.35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: BlocBuilder<AddressBloc, AddressState>(
            builder: (context, state) {
              if (state is AddressLoadedState) {
                return Column(
                  spacing: 4,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        Container(
                          width: MediaQuery.sizeOf(context).width * 0.45,
                          height: 120,
                          padding: EdgeInsets.all(4),
                          child: CachedNetworkImage(
                            imageUrl: car.coverImage,
                            imageBuilder: (context, imageProvider) =>
                                Image.network(car.coverImage),
                            placeholder: (context, url) =>
                                Center(child: CircularProgressIndicator()),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            Text(
                              car.model,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              car.brand,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(),
                    Gap(10),
                    Row(
                      spacing: 8,
                      children: [
                        Icon(
                          Iconsax.location_outline,
                          color: Colors.blueAccent,
                        ),
                        Text(state.address.address),
                      ],
                    ),
                    Gap(10),
                    Row(
                      spacing: 8,
                      children: [
                        Icon(Iconsax.call_outline, color: Colors.blueAccent),
                        Text(convertToPersianNumber('989124453214+')),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.40,
                          child: ElevatedButton.icon(
                            icon: Icon(
                              Iconsax.share_outline,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              _shareLocation();
                            },
                            label: Text(
                              'اشتراک گذاری',
                              style: TextStyle(color: Colors.white),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.40,
                          child: ElevatedButton.icon(
                            icon: Icon(
                              Iconsax.routing_outline,
                              color: Colors.blueAccent,
                            ),
                            onPressed: () {
                              _openMap();
                            },
                            label: Text(
                              'مسیریابی',
                              style: TextStyle(color: Colors.blueAccent),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
              if (state is AddressFailureState) {
                return Column(
                  spacing: 4,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        Container(
                          width: MediaQuery.sizeOf(context).width * 0.45,
                          height: 120,
                          padding: EdgeInsets.all(4),
                          child: CachedNetworkImage(
                            imageUrl: car.coverImage,
                            imageBuilder: (context, imageProvider) =>
                                Image.network(car.coverImage),
                            placeholder: (context, url) =>
                                Center(child: CircularProgressIndicator()),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            Text(
                              car.model,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              car.brand,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      spacing: 8,
                      children: [
                        Icon(
                          Iconsax.location_outline,
                          color: Colors.blueAccent,
                        ),
                        Text(state.message),
                      ],
                    ),
                  ],
                );
              }
              if (state is AddressLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
