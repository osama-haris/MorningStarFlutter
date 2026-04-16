import 'package:flutter/cupertino.dart';
import 'package:morningstar/utils/MorningColor.dart';

class NoInternet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: MorningColor.grayTextColor.withOpacity(0.1),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/transport.png", height: 200, width: 200),
          SizedBox(height: 25),
          Text("No internet Connection", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Padding(
            padding: EdgeInsets.all(15),
            child: Text("You are not connected to the Internet. Make sure Wi-Fi is on", textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}