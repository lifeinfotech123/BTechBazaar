import 'package:flutter/material.dart';
import 'package:flutter/material.dart';


import 'package:flutter/material.dart';

import '../../components/widgets/vendor_card_wideget.dart';
class VendorsScreen extends StatelessWidget {
  const VendorsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final vendors = [
      {
        "name": "Tech World",
        "backroundImage": "https://cdn.dribbble.com/userupload/6508147/file/original-11794da09cf2fda821918b0be52877cf.jpg?format=webp&resize=400x300&vertical=center",
        "img": "https://themeisle.com/blog/wp-content/uploads/2024/06/Online-Image-Optimizer-Test-Image-JPG-Version.jpeg",
        "rating": "4.5",
        "product": "120",
        "review": "45",
      },
      {
        "name": "Gadget Hub",
        "backroundImage": "https://thumbs.dreamstime.com/b/incredibly-beautiful-sunset-sun-lake-sunrise-landscape-panorama-nature-sky-amazing-colorful-clouds-fantasy-design-115177001.jpg",
        "img": "https://imageupscaler.com/wp-content/uploads/2024/07/deblured-cutty-fox.jpg",
        "rating": "3.8",
        "product": "80",
        "review": "30",
      },
      {
        "name": "Digital Store",
        "backroundImage": "https://static.vecteezy.com/system/resources/thumbnails/006/240/302/small_2x/abstract-soft-focus-sunset-field-landscape-of-yellow-flowers-and-grass-meadow-warm-golden-hour-sunset-sunrise-time-tranquil-spring-summer-nature-closeup-and-blurred-forest-background-idyllic-nature-photo.jpg",
        "img": "https://statusneo.com/wp-content/uploads/2023/02/MicrosoftTeams-image551ad57e01403f080a9df51975ac40b6efba82553c323a742b42b1c71c1e45f1.jpg",
        "rating": "4.9",
        "product": "200",
        "review": "100",
      },
      {
        "name": "FOURTHEVEN...",
        "backroundImage": "https://i0.wp.com/picjumbo.com/wp-content/uploads/green-natural-background-with-trees-and-wooden-foundation-free-image.jpeg?w=600&quality=80",
        "img": "https://img.freepik.com/free-photo/portrait-young-school-student_23-2151110117.jpg?semt=ais_incoming&w=740&q=80",
        "rating": "0.0",
        "product": "52",
        "review": "0",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Vendors"),
      ),
      body: ListView.builder(
        itemCount: vendors.length,
        itemBuilder: (context, index) {
          final v = vendors[index];
          return VendorCardWidget(
            name: v["name"]!,
            backroundImage: v["backroundImage"]!,
            img: v["img"]!,
            rating: v["rating"]!,
            product: v["product"]!,
            review: v["review"]!,
          );
        },
      ),
    );
  }
}