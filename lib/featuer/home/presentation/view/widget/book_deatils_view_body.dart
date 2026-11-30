
import 'package:bookly_app/featuer/home/presentation/view/widget/similar_book_section.dart';
import 'package:flutter/material.dart';
 import 'books_details_section.dart';
import 'custom_appbar_book_details_view.dart';


class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              children: [
                CustomAppBarBookDetailsView(),
                 BooksDetailsSection(),

                Expanded(child: SizedBox(height: 50)),
                SimilarBookSection(),
                const SizedBox(height: 20),
              ],
            ),
          ) ,
        ),
      ],
    );
  }
}


