import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shopping_app/models/bag.dart';
import 'package:shopping_app/widgets/bag_item.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Home> {
  List<Bag> bags = listOfBags();
  List<String> heroImages = [
    'assets/images/hero1.png',
    'assets/images/hero2.png',
  ];
  CarouselSliderController buttonCarouselController =
      CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            carousel(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: bags.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 230,
                  crossAxisCount: 2,
                  mainAxisSpacing: 24,
                  crossAxisSpacing: 13,
                ),
                itemBuilder: (context, index) {
                  return BagItem(bag: bags[index]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 65,
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(100),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(FeatherIcons.home, size: 30),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(FeatherIcons.search, size: 30),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(FeatherIcons.heart, size: 30),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(FeatherIcons.shoppingCart, size: 30),
            ),
          ],
        ),
      ),
    );
  }

  Stack carousel() {
    return Stack(
      children: [
        CarouselSlider.builder(
          carouselController: buttonCarouselController,
          itemCount: heroImages.length,
          options: CarouselOptions(height: 230, viewportFraction: 1),
          itemBuilder: (context, index, realIndex) {
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(heroImages[index]),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      " This \n seasons's \n latest ",
                      style: TextStyle(
                        backgroundColor: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        Positioned(
          bottom: -1,
          right: 22,
          child: Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(50, 50),
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  padding: EdgeInsets.all(8),
                ),
                onPressed: () {
                  buttonCarouselController.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.linear,
                  );
                },
                child: Icon(Icons.arrow_back, color: Colors.white, size: 30),
              ),
              SizedBox(width: 3),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(50, 50),
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  padding: EdgeInsets.all(8),
                ),
                onPressed: () {
                  buttonCarouselController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.linear,
                  );
                },
                child: Icon(Icons.arrow_forward, color: Colors.white, size: 30),
              ),
            ],
          ),
        ),
      ],
    );
  }

  AppBar appBar() {
    return AppBar(
      toolbarHeight: 90,
      title: Text(
        'bagzz',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: SvgPicture.asset('assets/icons/menu.svg'),
        onPressed: () {},
        iconSize: 40,
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 12),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          child: Image.asset('assets/images/avatar.jpg', fit: BoxFit.contain),
        ),
      ],
    );
  }
}
