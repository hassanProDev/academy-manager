import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  List<Widget> children;
  CrossAxisAlignment crossAxisAlignment;
  CardContainer({super.key, this.children = const <Widget>[],this.crossAxisAlignment=CrossAxisAlignment.start});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: crossAxisAlignment,
          children: children,
        ),
      ),
    );
  }
}
