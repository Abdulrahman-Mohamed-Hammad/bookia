import 'package:bookia/core/feature/Home/data/cubit/home_cubit.dart';
import 'package:bookia/core/feature/Home/data/cubit/state1.dart';

import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    // var cubit = context.read<CubitMain>();
    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset(Kicons.logo, height: 33),
        backgroundColor: Kcolors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: SvgPicture.asset(Kicons.search, height: 24),
          ),
        ],
      ),
      body: BlocBuilder<CubitMain, MainState>(
        buildWhen: (previous, current) => current is Finish1,
        builder: (context, state) {
          if (state is Finish1) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(13),
                child: Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CarouselSlider.builder(
                        itemBuilder: (context, index, realIndex) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Kcolors.black,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: CachedNetworkImage(
                              imageUrl:
                                  (state
                                      .response!
                                      .data!
                                      .sliders![index]
                                      .image) ??
                                  "",
                              fit: BoxFit.cover,
                            ),
                          );
                        },

                        options: CarouselOptions(
                          height: 150,
                          enlargeCenterPage: true,
                          viewportFraction: 1,
                        ),
                        itemCount: state.response?.data!.sliders!.length,
                      ),
                      Align(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SmoothPageIndicator(
                            controller: PageController(initialPage: 0),
                            count: 5,
                            effect: ExpandingDotsEffect(
                              dotHeight: 7,
                              dotWidth: 7,
                              activeDotColor: Kcolors.yellow,
                              spacing: 4,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Best Seller",
                              style: Kfont.BigFont(fontSize: 24),
                            ),
                            GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: state.bestSellerResponse?.data!.products?.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,childAspectRatio: 0.60
                                  ),  
                              itemBuilder: (context, index) {
                                return Container(
                                 decoration: BoxDecoration(borderRadius:BorderRadius.circular(10), color: Color(0xFFF5EFE1) ),
                                  padding: EdgeInsets.all(10),
                                  margin: EdgeInsets.all(4),child: Column(
                                    children: [
                                      Expanded(flex: 7,child: ClipRRect(borderRadius: BorderRadius.circular(5),child: CachedNetworkImage(imageUrl: state.bestSellerResponse?.data!.products?[index]?.image ?? "",))),
                                      const Gap(5),
                                       Expanded(flex: 1,child: Text(state.bestSellerResponse?.data!.products?[index]?.name ?? "",style: Kfont.BigFont(color:  Color(0XFF2F2F2F),fontSize: 14),)),
                                       
                                      Expanded(flex: 2,
                                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(state.bestSellerResponse?.data!.products?[index]?.price ?? ""),
                                            ElevatedButton(onPressed: (){}, child:Text("Buy",style: Kfont.BigFont(fontSize: 12,color: Kcolors.white),),style: ElevatedButton.styleFrom(backgroundColor: Color(0XFF2F2F2F),shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(4)),fixedSize: Size(72, 15)),)
                                          ],
                                        ),
                                      )
                                      
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
