import 'package:bookia/core/feature/Home/data/repo/best_seller_response/best_seller_response.dart';
import 'package:bookia/core/feature/Home/data/repo/response_slider/response_slider.dart';

class MainState {}

class IntialMainState extends MainState {}

class Loading1 extends MainState {}

class Finish1 extends MainState {
  Finish1({ this.response,this.bestSellerResponse});
  ResponseSlider? response;
  BestSellerResponse? bestSellerResponse;
}
