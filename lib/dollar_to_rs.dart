import 'package:flutter/material.dart';

class Dollars2Rupees extends StatefulWidget {
  const Dollars2Rupees({super.key});

  @override
  State<Dollars2Rupees> createState() => _Dollars2RupeesState();
}

class _Dollars2RupeesState extends State<Dollars2Rupees> {
  double result=0;
  TextEditingController userAmount=TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Column(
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
                  Text('Dollars', style: TextStyle(
                    color: Colors.white, 
                    fontFamily: 'Times New Roman',
                    fontSize: size.height*0.04,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),),
                  Text('to', style: TextStyle(
                    color: Colors.white, 
                    fontFamily: 'Times New Roman',
                    fontSize: size.height*0.03,
                    fontStyle: FontStyle.italic,
                    // fontWeight: FontWeight.bold,
                  ),),
                  Text('Rupees', style: TextStyle(
                    color: Colors.white, 
                    fontFamily: 'Times New Roman',
                    fontSize: size.height*0.04,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),),
                 
                ],
              ),
            ),
            SizedBox(
              height: size.height*0.03,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: userAmount,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.monetization_on),
                  hintText: 'Enter amount in Dollars',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15)
                  )
                ),
              ),
            ),
            SizedBox(
              height: size.height*0.02,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                side: BorderSide(
                  style: BorderStyle.solid,
                )
              ),
              onPressed: (){
                setState(() {
                  result=double.parse(userAmount.text)*281.30;
                });
              }, child: Text('Convert',
            style: TextStyle(
              color: Colors.white,
              fontSize: size.height*0.03
            ),)),
            SizedBox(
              height: size.height*0.05,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text('Rs: ${result!=0? result.toStringAsFixed(2) : result=0}',
              style: TextStyle(
                color: Colors.black,
                fontSize: size.height*0.04,
                fontWeight: FontWeight.bold,
              ),)
            ),
                    ],
        ),
      ),
    );
  }
}