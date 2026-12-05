import 'package:dio/dio.dart';

import '../../featuer/home/data/models/book_model.dart';

class ApiService {
   final _apiKey = 'AIzaSyC7RT7YxO-UxIju4Runc22HjHhitDMXiEw';
  final _baseUrl = 'https://www.googleapis.com/books/v1/volumes?filter=free-ebooks&orderBy=newest&key=';

  final Dio dio ;
  ApiService(this.dio);
  Future<List<BookModel>>getBooks({required String endPoint}) async {
    try{
     final response = await  dio.get('$_baseUrl$_apiKey$endPoint');
      return response.data;
    }catch(e){
      rethrow;
     }
  }
}