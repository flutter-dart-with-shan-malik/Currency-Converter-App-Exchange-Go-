import 'package:flutter/material.dart';

class Dirham2Rupees extends StatefulWidget {
  const Dirham2Rupees({super.key});

  @override
  State<Dirham2Rupees> createState() => _Dirham2RupeesState();
}

class _Dirham2RupeesState extends State<Dirham2Rupees> {
  double result = 0;
  TextEditingController userAmount = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true, // 👈 allows layout to resize when keyboard appears
      body: SingleChildScrollView(    // 👈 prevents overflow by making the whole page scrollable
        child: Column(
          children: [
            Container(
              width: size.width,
              height: size.height * 0.3,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(22),
                  bottomLeft: Radius.circular(22),
                ),
                color: Color.fromARGB(255, 2, 63, 77),
              ),
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.08),
                  Text(
                    'Dirhams',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Times New Roman',
                      fontSize: size.height * 0.04,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'to',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Times New Roman',
                      fontSize: size.height * 0.03,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  Text(
                    'Rupees',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Times New Roman',
                      fontSize: size.height * 0.04,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.03),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: userAmount,
                keyboardType: const TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.money_sharp),
                  hintText: 'Enter amount in Dirhams',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                side: const BorderSide(style: BorderStyle.solid),
              ),
              onPressed: () {
                setState(() {
                  result = double.parse(userAmount.text) * 76.59;
                });
              },
              child: Text(
                'Convert',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size.height * 0.03,
                ),
              ),
            ),
            SizedBox(height: size.height * 0.05),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Rs: ${result != 0 ? result.toStringAsFixed(2) : "0"}',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: size.height * 0.04,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
