// import 'dart:io';

// import 'package:flutter/material.dart';

// class FlowWidget extends StatefulWidget {
//   const FlowWidget({super.key});

//   @override
//   State<FlowWidget> createState() => _FlowWidgetState();
// }

// class _FlowWidgetState extends State<FlowWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController menuAnimation;
//   IconData lastIconClicked = Icons.notifications;
//   final List<IconData> menuitems = <IconData>[
//     Icons.home,
//     Icons.new_releases,
//     Icons.notifications,
//     Icons.settings,
//     Icons.menu,
//   ];
//   @override
//   void initState() {
//     super.initState();
//     menuAnimation = AnimationController(
//       duration: const Duration(milliseconds: 250),
//       vsync: this,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Flow(delegate: FlowMenuDelegate(menuAnimation: menuAnimation));
//   }
// }

// class FlowMenuDelegate extends FlowDelegate {
//   FlowMenuDelegate({required this.menuAnimation})
//     : super(repaint: menuAnimation);
//   final Animation<double> menuAnimation;
// @override
// bool shouldRepaint(FlowMenuDelegate oldDelegate){}
// }

