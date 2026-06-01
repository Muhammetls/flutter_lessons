import 'package:flutter/material.dart';

class DropDownButton extends StatefulWidget {
  const DropDownButton({super.key});

  @override
  State<DropDownButton> createState() => _DropDownButtonState();
}

class _DropDownButtonState extends State<DropDownButton> {
  String selectedvalue = 'english';
  List<String> menuoptions = ['english', 'russian', 'turkmen'];
  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      dropdownColor: Colors.grey,
      value: selectedvalue,
      items: menuoptions.map((i) {
        return DropdownMenuItem(
          
          value: i,
          child: Text(i, style: TextStyle(color: Colors.white, fontSize: 19)),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedvalue = value!;
        });
      },
    );
  }
}
