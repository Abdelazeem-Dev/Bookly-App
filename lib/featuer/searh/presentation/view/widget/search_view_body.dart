import 'package:bookly_app/featuer/searh/presentation/view/widget/search_result.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../../core/utils/styles.dart';
 import '../../../../home/presentation/view/widget/best_seller_list_view_item.dart';
import 'custom_text_field.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(),
        const SizedBox(height: 20,),
        Text('Best Seller', style: Styles.textStyle18),
        Expanded(child: SearchResult())
      ],
    );
  }
}

