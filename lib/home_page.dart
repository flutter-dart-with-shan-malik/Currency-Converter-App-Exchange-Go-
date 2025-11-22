import 'package:currency_converter/dirham_to_rs.dart';
import 'package:currency_converter/dollar_to_rs.dart';
import 'package:currency_converter/euros_to_rs.dart';
import 'package:currency_converter/inr_to_rs.dart';
import 'package:currency_converter/pound_to_rs.dart';
import 'package:currency_converter/riyal_to_rs.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final currency=[
    {
      'currency_1': 'Dollars',
      'allCurrency': Dollars2Rupees(),
      'into': 'Rupees'
    },
    {
      'currency_1': 'Dirham',
      'allCurrency': Dirham2Rupees(),
      'into': 'Rupees'
    },
    {
      'currency_1': 'Euros',
      'allCurrency': Euro2Rupees(),
      'into': 'Rupees'
    },
    {
      'currency_1': 'Riyals',
      'allCurrency': Riyal2Rupees(),
      'into': 'Rupees'
    },
    {
      'currency_1': 'INR',
      'allCurrency': INR2Rupees(),
      'into': 'Rupees'
    },
    {
      'currency_1': 'Pounds',
      'allCurrency': Pound2Rupees(),
      'into': 'Rupees'
    }
  ];
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: size.width,
            height: size.height*0.3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(22), bottomLeft: Radius.circular(22)),
              color: const Color.fromARGB(255, 2, 63, 77)
            ),
            child: Column(
              children: [
                SizedBox(
                  height: size.height*0.08,
                ),
                Text('Currency Converter', style: TextStyle(
                  color: Colors.white, 
                  fontFamily: 'Times New Roman',
                  fontSize: size.height*0.04,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                ),),
                SizedBox(
                  height: size.height*0.04,
                ),
                Icon(Icons.monetization_on, 
                    color: Colors.white, size: 75,),
              ],
            ),
          ),
          SizedBox(
            height: size.height*0.01,
          ),
          Text('From',
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Times New Roman',
            fontSize: size.height*0.04,
            fontWeight: FontWeight.bold,
          ),),
          SizedBox(
            height: size.height*0.01,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: currency.length,
              itemBuilder: (context, index){
                final money=currency[index];
                return Padding(
              padding: const EdgeInsets.only(left: 25),
              child: SizedBox(
                height: size.height*0.08,
                child: Row(
                  children: [
                    Material(
                      elevation: 15,
                      shadowColor: Colors.black,
                      color: Colors.black,
                      child: Container(
                        width: size.width*0.3,
                        height: size.height*0.06,
                        decoration: BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Center(
                          child: Text(money['currency_1'].toString(),
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: size.height*0.02,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Times New Roman'
                          ),),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width*0.06,
                    ),
                    Material(
                     
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color.fromARGB(255, 201, 179, 205),
                        ),
                        child: IconButton(onPressed: (){
                                                      Navigator.push(
                                                      context,
                                                MaterialPageRoute(builder: (context) => money['allCurrency'] as Widget),
                              );
                                                    }, icon: Icon(Icons.arrow_circle_up_sharp, 
                                          size: 42,
                                          color: Colors.black,)),
                      ),
                    ),
                    SizedBox(
                      width: size.width*0.06,
                    ),
                    Material(
                      elevation: 15,
                      shadowColor: Colors.black,
                      color: Colors.black,
                      child: Container(
                        width: size.width*0.3,
                        height: size.height*0.06,
                        decoration: BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Center(
                          child: Text(money['into'].toString(),
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: size.height*0.02,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Times New Roman'
                          ),),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
              }),
          )
          
        ],
      ),
    );
  }
}