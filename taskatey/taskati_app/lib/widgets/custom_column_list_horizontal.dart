// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:taskati_app/screens/home_screen.dart';

class CustomColumnListHorizontal extends StatefulWidget 
{
  TextStyle mycustomtextstyle= TextStyle(color:Colors.blue, fontSize: 24,fontWeight:FontWeight.bold);
  String monthe;
  String day;
  String date;
  bool? isactive;
  bool? isselected;
   CustomColumnListHorizontal({super.key,required this.date,
   required this.day,required this.monthe,
   this.isactive
   });

  @override
  State<CustomColumnListHorizontal> createState() => _CustomColumnListHorizontalState();
}

class _CustomColumnListHorizontalState extends State<CustomColumnListHorizontal> {
  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: () {
      setState(() {
       isactive=false;
        isactive=isselected;
      });
    },
      child: Container(height: 120,decoration: BoxDecoration(
       color: isactive?Colors.blue:Colors.white,
       borderRadius:BorderRadius.circular(15) 
      ),
        child: Column(
          children: [
            Text(widget.monthe,style: TextStyle(fontSize: 25),),
             SizedBox(height: 10),
             Text(widget.day,style:TextStyle(fontSize: 22),),
             SizedBox(height: 10) ,
            Text(widget.date,style: TextStyle(fontSize: 18),),
             SizedBox(height: 10) 
        
          ],
        ),
      ),
    );
  }
}