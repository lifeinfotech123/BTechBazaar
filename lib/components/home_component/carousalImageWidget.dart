
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CarousalImageWidget extends StatefulWidget {
  const CarousalImageWidget({super.key});

  @override
  State<CarousalImageWidget> createState() => _CarousalImageWidgetState();
}

class _CarousalImageWidgetState extends State<CarousalImageWidget>
    with SingleTickerProviderStateMixin {
  final List<String> images = [
    'https://www.vtechbazaar.com/storage/app/public/banner/2025-08-10-6898c4e492b26.webp',
    "https://www.vtechbazaar.com/storage/app/public/banner/2025-08-10-6898c0d75f5ce.webp",
    'https://www.vtechbazaar.com/storage/app/public/banner/2025-08-07-689486b036de8.webp',
    'https://www.vtechbazaar.com/storage/app/public/banner/2025-08-07-68948390da568.webp',
  ];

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
  }

  void _nextPage() {
    _animationController.reset();
    setState(() {
      _currentIndex = (_currentIndex + 1) % images.length;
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
    if (images.isEmpty) {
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
            itemCount: images.length,
            itemBuilder: (context, index) {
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
                    images[index],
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
          children: List.generate(images.length, (index) {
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
