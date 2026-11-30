 import 'package:flutter/material.dart';

import 'custom_book_image.dart';

class FeatureListViewBuilder extends StatelessWidget {
  const FeatureListViewBuilder({super.key  });

   @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.23,
       child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount:10,
        itemBuilder: (context, index) {
          return CustomBookImage();
        },
      ),
    );
  }
}
