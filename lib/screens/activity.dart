import 'package:flutter/material.dart';
import 'package:activitygen/widgets/fields.dart';
import 'package:activitygen/widgets/display.dart';

class ActivityPage extends StatelessWidget {
  final TextEditingController?  keycontroller, typecontroller, participantcontroller;
  const ActivityPage({super.key, this.keycontroller, this.typecontroller,  this.participantcontroller});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text('Activity Generator', style:TextStyle(color:Colors.white, fontWeight: FontWeight.bold)),
        actions: [Icon(Icons.replay)]
      ),
      body:Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: ListView(
    children: [
      const SizedBox(height: 30),

      Row(
        children: const [
          Expanded(child: Fields(hintText: 'Key')),
          SizedBox(width: 10),
          Expanded(child: Fields(hintText: 'Type')),
        ],
      ),

      const SizedBox(height: 10),

      const Fields(hintText: 'Participant'),
      DisplayField(value:'Activity'),
      DisplayField(value:'Availability'),
      DisplayField(value:'Participant'),
      DisplayField(value: 'Price'),
      DisplayField(value:'Type'),
      DisplayField(value:'Duration'),
      DisplayField(value:'kidFriendly'),
      DisplayField(value:'Link'),
      DisplayField(value:'Key'),
      DisplayField(value:'Accessibility'),
      SizedBox(width: 30, child: ElevatedButton(onPressed: (){

      }, 
      //label: Text('Reload'),
      child: Icon(Icons.refresh)
      )
      )
    ],
  ),
  
),

    );
  }
}