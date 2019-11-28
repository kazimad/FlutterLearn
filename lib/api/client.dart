import 'package:dio/dio.dart';
import 'package:module_2_home_task/models/photo.dart';
import 'package:retrofit/retrofit.dart';

part 'client.g.dart';

@RestApi(baseUrl: "https://jsonplaceholder.typicode.com")
abstract class RestClient {
  factory RestClient(Dio dio) = _RestClient;

  @GET("/photos")
  Future<List<Photo>> getPhotos();
}
