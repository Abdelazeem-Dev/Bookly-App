import 'package:flutter/material.dart';

import 'best_seller_list_view_item.dart';

class BestSallerListView extends StatelessWidget {
  const BestSallerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(0),
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric( vertical: 8.0),
          child: const BestsellerListViewItem(),
        );
      },
    );
  }
}
