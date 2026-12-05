import 'package:bookly_app/core/error/failuer.dart';
import 'package:bookly_app/featuer/home/data/models/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo{
 Future<Either<Failures,List<BookModel>>> fetchNewest();
 Future<Either<Failures,List<BookModel>>>fetchFeatureBook();
}