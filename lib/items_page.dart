import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemsPage extends StatelessWidget {
  ItemsPage({super.key});

  final List<Map<String, dynamic>> products = [
    {
      "image": "assets/jpg/choclet.jpg",
      "name": "Bell Pepper Nutellakarmen lopu...",
      "price": "480a",
      "oldPrice": "930da",
      "discount": "52% off",
    },
    {
      "image": "assets/jpg/prince.jpg",
      "name": "Bell Pepper Nutellakarmen lopu...",
      "price": "110da",
      "oldPrice": "195da",
      "discount": "52% off",
    },
    {
      "image": "assets/jpg/bjorg.jpg",
      "name": "Bell Pepper Nutellakarmen lopu...",
      "price": "315da",
      "oldPrice": "630da",
      "discount": "52% off",
    },
    {
      "image": "assets/jpg/danone.jpg",
      "name": "Bell Pepper Nutellakarmen lopu x4...",
      "price": "140da",
      "oldPrice": "100da",
      "discount": "52% off",
    },
    {
      "image": "assets/png/skyr.png",
      "name": "skyr",
      "price": "300da",
      "oldPrice": "250da",
      "discount": "52% off",
    },
    {
      "image": "assets/png/millka.png",
      "name": "milka",
      "price": "360da",
      "oldPrice": "220da",
      "discount": "52% off",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 12.h, left: 24.w),
                      child: Container(
                        width: 56.w,
                        height: 56.h,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFFFF),
                          border: Border.all(
                            color: Color(0xFFF1F1F5),
                            width: 1.w,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 12.h, left: 14.w),
                      child: Container(
                        width: 260.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(32.r),
                          border: Border.all(
                            color: Color(0xFFF1F1F5),
                            width: 2.w,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(8.r),
                          child: Row(
                            children: [
                              Icon(Icons.search_off, color: Color(0xFF2382AA)),
                              SizedBox(width: 4.w),
                              Text(
                                "Search category...",
                                style: TextStyle(
                                  color: Color(0xFF979899),
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                TabBar(
                  labelColor: Color(0xFF2382AA), // لون النص لما يكون مختار
                  unselectedLabelColor: Color(0xFF979899), // النصوص الثانية
                  indicatorColor: Color(0xFF2382AA), // لون الخط اللي تحت
                  //isScrollable: true,
                  labelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  indicatorWeight: 1.w, // سماكة الخط
                  tabs: [
                    Tab(text: "All"),
                    Tab(text: "Spicy"),
                    Tab(text: "Fruits"),
                    Tab(text: "Sweet"),
                    Tab(text: "Kitchen"),
                  ],
                ),
                Container(
                  width: 390.w,
                  height: 24.h,
                  color: Color(0xFF07C146),
                  alignment: Alignment.center,
                  child: Text(
                    "You are online now",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.r),
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.all(16.r),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10.w,
                      mainAxisSpacing: 10.h,
                      childAspectRatio: .76,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFFFFFFF),
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: Color(0xFFDEDEDE),
                                width: 1.w,
                              ),
                            ),
                          ),
                          if (index == 0)
                            Positioned(
                              top: 0.h,
                              left: 0.w,
                              child: Container(
                                width: 50.w,
                                height: 50.h,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE9F5FA),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(16.r),
                                  ),
                                ),
                                child: Text(
                                  product["discount"],
                                  style: TextStyle(
                                    color: Color(0xFF2382AA),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  textAlign: TextAlign.center,
                                  // overflow: TextOverflow.clip,
                                ),
                              ),
                            ),
                          Positioned(
                            top: 10.h,
                            left: 133.w,
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: Color(0xFFDEDEDE),
                            ),
                          ),
                          Positioned(
                            top: 24.h,
                            left: 42.w,
                            child: Image.asset(
                              product["image"]!,
                              width: 78.4.w,
                              height: 98.h,
                            ),
                          ),
                          if (index != 3)
                            Positioned(
                              top: 93.h,
                              left: 115.w,
                              child: Container(
                                width: 36.w,
                                height: 36.h,
                                decoration: BoxDecoration(
                                  color: Color(0xFF2382AA),
                                  shape: BoxShape.circle,
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                              ),
                            ),
                          if (index == 3)
                            Positioned(
                              right: 16.w,
                              left: 16.w,
                              top: 90.h,
                              child: Container(
                                height: 32.h,
                                decoration: BoxDecoration(
                                  color: Color(0xFF2382AA),
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Icon(
                                      Icons.remove,
                                      color: Color(0xFFF3F5F7),
                                    ),
                                    Text(
                                      "1pcs",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Color(0xFFFFFFFF),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Icon(Icons.add, color: Color(0xFFF3F5F7)),
                                  ],
                                ),
                              ),
                            ),
                          Positioned(
                            top: 129.h,
                            left: 16.w,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product["price"],
                                  style: TextStyle(
                                    color: Color(0xFFFF324B),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      product["oldPrice"],
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      product["discount"],
                                      style: TextStyle(
                                        color: Color(0xFF2382AA),
                                        fontSize: 8.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 120.w,
                                  child: Text(
                                    product["name"],
                                    style: TextStyle(
                                      color: Color(0xFF1B1C1E),
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    overflow: TextOverflow.visible,
                                    softWrap: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/png/hhhhh.png',
                width: 50.w,
                height: 50.h,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/png/color.png',
                width: 50.w,
                height: 50.h,
              ),
              label: 'Color',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/png/basket.png',
                width: 50.w,
                height: 50.h,
              ),
              label: 'Basket',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/png/bag.png',
                width: 50.w,
                height: 50.h,
              ),
              label: 'Bag',
            ),
          ],
        ),
      ),
    );
  }
}
