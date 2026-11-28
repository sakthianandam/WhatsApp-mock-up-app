import 'package:flutter/material.dart';
import 'package:whats_app/constants/widgets.dart' show iconbutton;

class Payments extends StatefulWidget {
  const Payments({super.key});

  @override
  State<Payments> createState() => _PaymentsState();
}

class _PaymentsState extends State<Payments> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
            child: Container(
              child: Row(
                children: [
                  iconbutton(Icons.arrow_back_outlined, () {}),
                  Text(
                    "Payments",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),Expanded(child:SizedBox()),iconbutton(Icons.more_vert, () {

                  },)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
