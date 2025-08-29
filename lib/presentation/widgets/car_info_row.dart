import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CarInfoRow extends StatelessWidget {
  const CarInfoRow({super.key, required this.title, required this.desc, required this.icon});
  final String title;
  final String desc;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey,),
        Gap(4),
        Text('$desc :', style: TextStyle(color: Colors.grey),),
        Gap(6),
        Text(title, style: TextStyle(fontWeight: FontWeight.bold),)
      ],
    );
  }
}
