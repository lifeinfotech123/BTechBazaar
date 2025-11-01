
import 'package:btech_bazaar/components/service_components/services_categories_widget.dart';
import 'package:flutter/material.dart';

import '../../../components/drawer_widet.dart';
import '../../components/service_components/service_carousal_img_widget.dart';
// import 'components/home_component/categories_widget.dart';




class ServicesScreen extends StatelessWidget {
  ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: const DrawerWidget(),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ServiceCarousalImgWidget(),
            const ServicesCategoriesWidget(

            ),
          ],
        ),
      ),
    );
  }
}