import 'package:bookia/core/feature/Home/data/cubit/state1.dart';
import 'package:bookia/core/feature/Home/data/repo/auth_mainApp.dart';
import 'package:bookia/core/feature/Home/data/repo/best_seller_response/best_seller_response.dart';
import 'package:bookia/core/feature/Home/data/repo/response_slider/response_slider.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class CubitMain extends Cubit<MainState> {
  CubitMain() : super(IntialMainState()) {
    sliderDataAndbestseller();
  }

  void sliderData() async {
    emit(Loading1());
    var response = await AuthMainapp.getSliderdata();
    emit(Finish1(response: response!));
  }

  void sliderDataAndbestseller() async {
    emit(Loading1());
    var response = await AuthMainapp.getSliderdataAndBestSeller();
    var sliderResponse = ResponseSlider.fromJson(response![0]!.data);
    var bestSeller = BestSellerResponse.fromJson(response[1]!.data) ;
   
    emit(Finish1(response:sliderResponse,bestSellerResponse:bestSeller));
  }
}
