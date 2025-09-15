import 'package:flutter/material.dart';

void main() {
  runApp(BidApp());
}

class BidApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bidding Page',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Bidding Page'),
        ),
        body: Center(
          child: MaximumBid(),
        ),
      ),
    );
  }
}

class MaximumBid extends StatefulWidget {
  @override
  _MaximumBidState createState() => _MaximumBidState();
}

class _MaximumBidState extends State<MaximumBid> {
  int currentBid = 0;

  void increaseBid() {
    setState(() {
      currentBid += 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Current Maximum Bid:',
          style: TextStyle(fontSize: 20),
        ),
        SizedBox(height: 10),
        Text(
          '\$${currentBid.toString()}',
          style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),
        ElevatedButton(
          onPressed: increaseBid,
          child: Text('Increase Bid'),
        ),
      ],
    );
  }
}
