import 'package:flutter/material.dart';
import 'constants.dart';

class BottomButton extends StatelessWidget {
  const BottomButton({
    super.key,
    required this.onTap,
    required this.buttonTitle,
  });
  final GestureTapCallback onTap;
  final String buttonTitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: onTap,
      
        child: Container(
          decoration: BoxDecoration(
            color: kBottomContainerColour,
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.only(top: 10.0),
          width: double.infinity,
          padding: EdgeInsets.only(bottom: 20.0),
          height: kBottomContainerHeight,
          child: Center(child: Text(buttonTitle, style: kLargeButtonTextStyle)),
        ),
      ),
    );
  }
}
