import 'package:assignmernt_3/app_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final String title;
  final String description;
  final String imagePath;
  final double initialPrice;
  final String rating;
  final String time;
  HomeScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.initialPrice,
    required this.rating,
    required this.time,
});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _spicyValue = 10.0;
  int _portionCount = 1;
  //double _basePrice = 8.24;
  late double _basePrice;
  @override
  void initState() {
    super.initState();
    _basePrice = widget.initialPrice;
  }
  Widget build(BuildContext context) {
    // TODO: implement build
    double _value;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.search, color: Colors.black),
                  onPressed: () {},
                ),
              ],
            ),

            Center(
              child: Container(
                height: 350,
                width: double.infinity,

                child: Image.asset(widget.imagePath),
              ),
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Text(
                  widget.title,
                  style: AppTextStyle.titleBlack25,
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Container(
                height: 20,
                width: double.infinity,
                child: Row(
                  children: [
                    Icon(Icons.star, color: Color(0xFFFF9633)),
                    Text(widget.rating, style: AppTextStyle.titleBlack15),
                    Text(" - ${widget.time}", style: AppTextStyle.titleBlack15),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                widget.description,
                style: AppTextStyle.titleBlack15,
              ),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text("Spicy", style: AppTextStyle.titleBlack15),
                      // Text("Spicy",style: AppTextStyle.titleBlack14,),
                      // Initial position (0.0 to 1.0)
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: _spicyValue,
                          min: 0,
                          max: 100,

                          onChanged: (value) {
                            setState(() {
                              _spicyValue=value;
                            });
                          },
                          activeColor: Colors.red,
                          inactiveColor: Color(0xFFF3F4F6),
                        ),
                      ),
                      const SizedBox(height: 4),

                      Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Mild",style: AppTextStyle.titleGreen12,),
                            const SizedBox(width: 100),
                            Text("Hot",style: AppTextStyle.titleRed12),
                          ]

                      ),
                    ],

                  ),
                ),
                const SizedBox(width: 25,),


                Expanded(

                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          Text("Portion",style: AppTextStyle.titleBlack15,),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(width:30),
                              SizedBox(
                                width: 40,
                                height: 40,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                    Colors.redAccent, // Red color from your Figma
                                    foregroundColor: Colors.white,
                                    padding:
                                    EdgeInsets.zero, // Centers the icon perfectly
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        10,
                                      ), // The "Soft Square" look
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (_portionCount>1){
                                        _portionCount--;
                                      }

                                    });
                                  },
                                  child: Icon(Icons.remove, size: 20),

                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                child: Text("$_portionCount"),
                              ),
                              SizedBox(
                                width: 40,
                                height: 40,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                    Colors.redAccent,
                                    foregroundColor: Colors.white,
                                    padding:
                                    EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        10,
                                      ),
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _portionCount++;
                                    });
                                  },
                                  child: Icon(Icons.add, size: 20),

                                ),
                              ),
                            ],
                          ),
                        ])),
              ],
            ),


            const Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row( mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    //padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    height: 70,
                    width: 125,
                    child: ElevatedButton(style:ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),onPressed: (){
                      setState(() {
                        _basePrice+=1;
                      });
                    },   child: Text(
                      "\$${(_basePrice * _portionCount).toStringAsFixed(2)}",
                      style: AppTextStyle.titleWHITE18,
                    ),
                    ),
                  ),

                  Container(
                    height: 70,
                    width: 240,
                    child: ElevatedButton(style:ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Color(0xFF3C2F2F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                    ),onPressed: (){}, child: Text(" ORDER NOW",style: AppTextStyle.titleWHITE18), ),
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }
}