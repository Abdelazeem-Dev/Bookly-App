import 'package:bookly_app/core/error/failuer.dart';
import 'package:bookly_app/featuer/home/data/models/book_model.dart';
import 'package:bookly_app/featuer/home/data/repoes/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/api_service.dart';

class HomeRepoImpl extends HomeRepo {
  final ApiService apiService;

  HomeRepoImpl(this.apiService);

  @override
  Future<Either<Failures,List< BookModel>>> fetchNewest()async {
    try {
      var data =await apiService.getBooks(
        endPoint: '&q=programming :keyes&download=epub&Sorting=newset',
      );
      List<BookModel> books = [];
      for (var item in  data) {
        books.add(BookModel.fromJson(item));
      }
      return  right(books);
    } catch (e) {

        if(e is DioException){return Left( ServerFailures.fromDioError(e));}
        return Left( ServerFailures(e.toString()),
      );
    }
  }

  @override
  Future<Either<Failures, List<BookModel>>> fetchFeatureBook()async {
    try {
      var data =await apiService.getBooks(
        endPoint: '&q=programming :keyes&download=epub',
      );
      List<BookModel> books = [];
      for (var item in  data) {
        books.add(BookModel.fromJson(item));
      }
      return  right(books);
    } catch (e) {

      if(e is DioException){return Left( ServerFailures.fromDioError(e));}
      return Left( ServerFailures(e.toString()),
      );
    }
  }
}
