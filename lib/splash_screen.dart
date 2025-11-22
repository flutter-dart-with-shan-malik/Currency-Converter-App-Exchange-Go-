import 'dart:async';
import 'package:currency_converter/home_page.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomePage()));
    });
  }
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 74, 81),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             SizedBox(
              height: size.height*0.40,
             ),
             Icon(Icons.monetization_on, color: Colors.white, size: 150,),
             const Spacer(),
            SizedBox(
              width: size.width,
              child: const Text(
                'Developed By',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Times New Roman',
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: size.height * 0.01,
            ),
           SizedBox(
              width: size.width,
              child: const Text(
                'Shan Malik',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white,
                  fontFamily: 'Times New Roman',
                  fontSize: 35,
                  fontWeight: FontWeight.bold,),
              ),
            ),
          ],
        ),
      ),
      );
  }
}