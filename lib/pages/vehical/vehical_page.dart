import 'package:first_flutter_flower/design/colors.dart';
import 'package:flutter/material.dart';
import 'package:first_flutter_flower/design/demension.dart';
import 'package:first_flutter_flower/pages/vehical/vehical_list.dart';

class VehicalPage extends StatelessWidget {
  const VehicalPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dispecher by senukov.com', style: TextStyle(
          color: primaryColor,
          fontSize: fontSize20,
          fontWeight: FontWeight.w500,
        )),
        centerTitle:true,
        elevation:0,
        backgroundColor: surfaceColor,
      ),
      body: Container(color: backgroundColor, child: const VehicleList()),
    );
  }
}