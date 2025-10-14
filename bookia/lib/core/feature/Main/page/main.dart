import 'package:bookia/core/feature/Home/data/cubit/home_cubit.dart';
import 'package:bookia/core/feature/Home/home.dart';
import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  List<Widget> body = [Home()];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: index,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Kcolors.white,
          showUnselectedLabels: false,
          showSelectedLabels: false,
          elevation: 0,
          fixedColor: Colors.transparent,
          enableFeedback: true,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Kicons.home, color: Kcolors.black),
              label: "",
              activeIcon: SvgPicture.asset(Kicons.home, color: Kcolors.yellow),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Kicons.bookmark, color: Kcolors.black),
              label: "a",
              activeIcon: SvgPicture.asset(
                Kicons.bookmark,
                color: Kcolors.yellow,
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Kicons.category, color: Kcolors.black),
              label: "b",
              activeIcon: SvgPicture.asset(
                Kicons.category,
                color: Kcolors.yellow,
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Kicons.profile, color: Kcolors.black),
              label: "c",
              activeIcon: SvgPicture.asset(
                Kicons.profile,
                color: Kcolors.yellow,
              ),
            ),
          ],
          onTap: (value) {
            setState(() {
              index = value;
            });
          },
        ),
      ),
      body: BlocProvider<CubitMain>(
        create: (context) => CubitMain(),
        child: body[0],
      ),
    );
  }
}
