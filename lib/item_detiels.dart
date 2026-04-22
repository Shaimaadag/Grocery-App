import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemDetiels extends StatefulWidget {
  const ItemDetiels({super.key});

  @override
  State<ItemDetiels> createState() => _ItemDetielsState();
}

class _ItemDetielsState extends State<ItemDetiels> {
  final List<Map<String, dynamic>> gridItems = [
    {"Image": "assets/png/house.png", "Price": "80 kcal", "name": "100 Gram"},
    {"Image": "assets/png/Colors.png", "Price": "100 %", "name": "Organic"},
    {"Image": "assets/png/Nova.png", "Price": "1 Year", "name": "Expiration"},
    {"Image": "assets/png/Eco.png", "Price": "4.8 kcal", "name": "Review"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 18.h, left: 24.w),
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
              Stack(
                children: [
                  Container(
                    width: 600.w,
                    height: 280.h,
                    color: Colors.white,
                    child: SizedBox(),
                  ),
                  Positioned(
                    top: 18.h,
                    left: 61.w,
                    child: Image.asset(
                      width: 188.w,
                      height: 235.h,
                      "assets/jpg/choclet.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20.h,
                    left: 332.w,
                    child: Container(
                      width: 42.w,
                      height: 42.h,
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
                          Icons.camera_alt_outlined,
                          color: Color(0xFFDEDEDE),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 100.h,
                    left: 292.w,
                    child: Container(
                      width: 74.w,
                      height: 74.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFF2382AA),
                          width: 2.w,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Image.asset(
                          "assets/jpg/nutella.jpg",
                          width: 46.w,
                          height: 57.h,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 185.h,
                    left: 292.w,
                    child: Container(
                      width: 74.w,
                      height: 74.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFF2382AA),
                          width: 2.w,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Image.asset(
                          "assets/jpg/zaki.jpg",
                          width: 46.w,
                          height: 57.h,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Row(
                  children: [
                    Text(
                      "480da / 1Kg",
                      style: TextStyle(
                        color: Color(0xFFFF324B),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      width: 152.w,
                      height: 27.h,
                      decoration: BoxDecoration(
                        color: Color(0xFFE9F5FA),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "52% OFF ends in 3 days",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Color(0xFF2382AA),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 8.h),
                child: Text(
                  "Bell Pepper Nutella karmen lopu Karmen mon",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 8.h),
                child: Row(
                  children: [
                    Text(
                      "Quantity : 1Kg",
                      style: TextStyle(
                        color: Color(0xFF2382AA),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFF2382AA),
                      size: 18.sp,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Text(
                  "Categories : solip , kolimatrio , hellop , mafirat , moplopiranto",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF979899),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 4.h),
                child: GridView.builder(
                  shrinkWrap:
                      true, // يخلي الـ GridView ياخذ بس المساحة اللي محتاجها
                  physics:
                      NeverScrollableScrollPhysics(), // يمنع التمرير داخل GridView لأن عندك ScrollView فوقه
                  itemCount: gridItems.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 6.w,
                    mainAxisSpacing: 6.h,
                    childAspectRatio: 3,
                  ),
                  itemBuilder: (context, index) {
                    final items = gridItems[index];
                    return Container(
                      // width: 120,
                      //height: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFF2382AA),
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            items["Image"]!,
                            width: 24.w,
                            height: 24.h,
                          ),
                          Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center, // يوسّط المحتوى
                            children: [
                              Text(
                                items["Price"]!,
                                style: TextStyle(
                                  color: Color(0xFF2382AA),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                items["name"]!,
                                style: TextStyle(
                                  color: Color(0xFF979899),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        width: 390.w,
        height: 73.h,
        decoration: BoxDecoration(color: Color(0xFFE9F5FA)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                children: [
                  Text(
                    "Total price",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    "800.00da",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xFFFF324B),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 211.w,
              height: 53.h,
              decoration: BoxDecoration(
                color: Color(0xFF2382AA),
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.remove, color: Color(0xFFF3F5F7)),
                  Text(
                    "1pcs",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.add, color: Color(0xFFF3F5F7)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Image.asset("assets/png/oooo.png", width: 50.w, height: 50.h),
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
            icon: Image.asset('assets/png/bag.png', width: 50.w, height: 50.h),
            label: 'Bag',
          ),
        ],
      ),
    );
  }
}
