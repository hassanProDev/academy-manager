import 'package:flutter/material.dart';

class InstructorPage extends StatelessWidget {
  const InstructorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 12,
        ),
        child: ListView.builder(itemBuilder: (constext,index){
          return Container();
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
