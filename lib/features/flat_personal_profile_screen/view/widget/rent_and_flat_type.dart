import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:roomate/data/models/overrall_model.dart';

class RentAndFlatType extends StatelessWidget {
  final double screenWidth;
  final OverallModel overallModel;

  RentAndFlatType({required this.screenWidth,required this.overallModel,});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Rent:", style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: screenWidth * 0.045, fontWeight: FontWeight.w500)),
            SizedBox(height: 5),
            Container(
              padding: EdgeInsets.all(screenWidth * 0.031),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.black),
              ),
              child: Row(
                children: [
                  Icon(Icons.currency_rupee, size: screenWidth * 0.06, color: Colors.black),
                  SizedBox(width: 8),
                  Text('${overallModel.listYourFlat.rentPerPerson} / month per person', style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
          ],
        ),
        SizedBox(width: screenWidth * 0.06),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Flat:", style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: screenWidth * 0.045, fontWeight: FontWeight.w500)),
            SizedBox(height: 5),
            Container(
              padding: EdgeInsets.all(screenWidth * 0.031),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.black),
              ),
              child: Text('${overallModel.listYourFlat.flatType}', style: Theme.of(context).textTheme.bodyLarge),
            ),
          ],
        ),
      ],
    );
  }
}
