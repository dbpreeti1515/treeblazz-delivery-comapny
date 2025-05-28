import 'package:flutter/material.dart';
import 'package:tb_company/features/dynamic/drivers/screens/drivers_screen.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';

import '../../../../data/models/driver_model.dart';

class OnlineDrivesScreen extends StatelessWidget {
  static const String routeName = '/onlineDriversScreen';
  const OnlineDrivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Online Drivers"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return  DriverProfileCard(driver: DriverModel.empty(),);
          },
        ),
      ),
    );
  }
}
