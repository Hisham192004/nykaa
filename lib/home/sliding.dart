import 'package:flutter/material.dart';

class SlidingBanner extends StatelessWidget {
  const SlidingBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> bannerImages = [
      'https://images-static.nykaa.com/uploads/4b3d8754-e77b-408b-8d53-5409cd178a15.jpg?tr=w-600,cm-pad_resize',
      'https://images-static.nykaa.com/uploads/b6dc4427-06f2-42a8-a491-26acc306d077.jpg?tr=w-600,cm-pad_resize',
      'https://licenceindia.s3.ap-south-1.amazonaws.com/s3fs-public/2024-11/Untitled%20design%20-%202024-11-22T160509.706.jpg',
    ];

    return SizedBox(
      height: 500,
      child: PageView.builder(
        itemCount: bannerImages.length,
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                bannerImages[index],
                fit: BoxFit.cover,
              ),
              Container(color: Colors.black.withOpacity(0.3)),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
            ),
              ),),
            ],);
        },
      ),
    );
  }
}
