import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/service/service_provider.dart';
// import 'service_api_provider.dart';

class ServiceCarousalImgWidget extends StatefulWidget {
  const ServiceCarousalImgWidget({super.key});

  @override
  State<ServiceCarousalImgWidget> createState() => _ServiceCarousalImgWidgetState();
}

class _ServiceCarousalImgWidgetState extends State<ServiceCarousalImgWidget>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _animationController;

  int _currentIndex = 0;
  final Duration slideDuration = const Duration(seconds: 3);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);

    _animationController = AnimationController(
      vsync: this,
      duration: slideDuration,
    );

    _animationController.forward();
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _nextPage();
      }
    });

    Future.microtask(() =>
        Provider.of<ServiceApiProvider>(context, listen: false).fetchBanners());
  }

  void _nextPage() {
    final provider = Provider.of<ServiceApiProvider>(context, listen: false);
    if (provider.banners.isEmpty) return;

    _animationController.reset();
    setState(() {
      _currentIndex = (_currentIndex + 1) % provider.banners.length;
    });
    _pageController.animateToPage(
      _currentIndex,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceApiProvider>(context);

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.banners.isEmpty) {
      return const Center(child: Text("No images available"));
    }

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
              _animationController.reset();
              _animationController.forward();
            },
            itemCount: provider.banners.length,
            itemBuilder: (context, index) {
              final banner = provider.banners[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    banner.image,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(child: Icon(Icons.error));
                    },
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(provider.banners.length, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 30,
              height: 4,
              child: index == _currentIndex
                  ? AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return LinearProgressIndicator(
                    value: _animationController.value,
                    backgroundColor: Colors.grey.withOpacity(0.3),
                    color: Colors.blue,
                  );
                },
              )
                  : LinearProgressIndicator(
                value: 0,
                backgroundColor: Colors.grey.withOpacity(0.3),
                color: Theme.of(context).primaryColor,
              ),
            );
          }),
        ),
      ],
    );
  }
}


class BannerModel {
  final String title;
  final String image;

  BannerModel({required this.title, required this.image});

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      title: json['title'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
