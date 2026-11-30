import 'package:flutter/material.dart';

import '../../../../home/presentation/view/widget/best_seller_list_view_item.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(0),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),

          child: const BestsellerListViewItem(),
        );
      },
    );
  }
}