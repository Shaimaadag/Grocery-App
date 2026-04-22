import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final List<Map<String, dynamic>> cartItems = [
    {
      "Image": "assets/jpg/danone.jpg",
      "name": "Bell Pepper Red x4..",
      "price": "220da",
      "oldPrice": "390da",
    },
    {
      "Image": "assets/png/skyr.png",
      "name": "Butternut Squash ",
      "price": "220da",
      "oldPrice": "390da",
    },
    {
      "Image": "assets/jpg/bjorg.jpg",
      "name": "Arabic Ginger",
      "price": "220da",
      "oldPrice": "390da",
    },
    {
      "Image": "assets/png/banana.png",
      "name": "Organic Banana",
      "price": "220da",
      "oldPrice": "390da",
    },
    {
      "Image": "assets/png/millka.png",
      "name": "Bell Pepper Red x4..",
      "price": "220da",
      "oldPrice": "390da",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 24.h, left: 24.w),
                  child: Container(
                    width: 56.w,
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      border: Border.all(color: Color(0xFFF1F1F5), width: 1.w),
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
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(color: Color(0xFFF1F1F5), width: 2.w),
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
              // isScrollable: true,
              labelStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              indicatorWeight: 2.sp, // سماكة الخط
              tabs: [
                Tab(text: "Cart items"),
                Tab(text: "Checkout"),
                Tab(text: "Delivery"),
              ],
            ),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.vertical,
                separatorBuilder: (_, __) => Divider(color: Colors.grey[300]),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return ListTile(
                    leading: Container(
                      width: 98.w,
                      height: 86.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: BoxBorder.all(color: Color(0xFFDEDEDE)),
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(6.r),
                            child: Image.asset(
                              item["Image"]!,
                              width: 81.w,
                              height: 68.h,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                          Positioned(
                            top: 0.h,
                            left: 0.w,
                            child: Container(
                              width: 24.4.w,
                              height: 24.4.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16.r),
                                ),
                                color: Color(0xFFE9F5FA),
                              ),
                              child: Align(
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.check,
                                  color: Color(0xFF2382AA),
                                  size: 16.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(
                          item["price"]!,
                          style: TextStyle(
                            color: Color(0xFFFF324B),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          item["oldPrice"]!,
                          style: TextStyle(
                            color: Color(0xFF979899),
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(
                      item["name"]!,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: Container(
                      width: 100.w,
                      height: 36.h,
                      decoration: BoxDecoration(
                        color: Color(0xFF2382AA),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(
                            Icons.remove,
                            color: Colors.white,
                            size: 18.sp,
                            weight: 700.sp,
                          ),
                          Text(
                            "1 pcs",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 18.sp,
                            weight: 700.sp,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              width: 390.w,
              height: 100.h,
              decoration: BoxDecoration(color: Color(0xFFE9F5FA)),
              child: Padding(
                padding: EdgeInsets.all(8.r),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Add more items to meet the 1500da min order value",
                        style: TextStyle(
                          color: Color(0xFF2382AA),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Total (without tax)",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "800.00da ",
                              style: TextStyle(
                                color: Color(0xFFFF324B),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),

                        Container(
                          width: 150.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: Color(0xFF8DC0D6),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Checkout",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: 14.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/png/oooo.png',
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
