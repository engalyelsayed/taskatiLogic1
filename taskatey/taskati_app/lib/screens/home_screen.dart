// ignore_for_file: avoid_unnecessary_containers, sized_box_for_whitespace, must_be_immutable, prefer_const_constructors_in_immutables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati_app/Models/task_model.dart';
import 'package:taskati_app/screens/add_task.dart';
import 'package:taskati_app/widgets/custom_button.dart';
import 'package:taskati_app/widgets/custom_card.dart';
import 'package:taskati_app/widgets/custom_column_list_horizontal.dart';
bool isselected=false;
bool isactive=false;
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
 
  List<Map<dynamic,dynamic>> dayes=[
  {"month":"oct","day":"sat","date":"15"},
  {"month":"oct","day":"sun","date":"16"},
  {"month":"oct","day":"mon","date":"17"},
   {"month":"oct","day":"tue","date":"18"},
  {"month":"oct","day":"we","date":"19"},
  {"month":"oct","day":"thu","date":"20"},
   {"month":"oct","day":"fri","date":"22"},
  {"month":"oct","day":"sat","date":"23"},
  {"month":"oct","day":"sun","date":"24"},
   {"month":"oct","day":"mo","date":"25"},
  {"month":"oct","day":"tu","date":"26"},
  {"month":"oct","day":"we","date":"27"},];














 

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Hello,Sayed ",
                            style: TextStyle(color: Colors.blue, fontSize: 24),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Have anice day",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 140, 168, 191),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 40,
                        backgroundImage:AssetImage(
                          "assets/images/lion.jpg",
                        ),
                      ),
                    ],
                  ),  
          
          SizedBox(height: 10),
          Row(
            //
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "October 30,2025 ",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 16, 16, 17),
                              fontSize: 24,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Today",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 16, 16, 17),
                              fontSize: 24,
                            ),
                          ),
            
                    ]), CustomButton(
                        clabel: "+AddTask",
                        cwidth: 125,
                        labelfont: 22,
                        cheight: 55,
                        craduis: 15,
                        ontab: () {
                          Navigator.push(context, MaterialPageRoute(builder: (c)=>AddTask()));
                        },
                        ccolor: Colors.indigo,
                        labelcolor: Colors.white,
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
        
        Container(height:140,width: double.infinity,
                    child: ListView.separated(
                    scrollDirection:Axis.horizontal ,
                    itemCount: dayes.length,
                    separatorBuilder: (BuildContext context, int index) => 
                    const SizedBox(height: 20,),
                    itemBuilder: (BuildContext context, int index) {
                      return Container( width: 100,
                      decoration: BoxDecoration(
                        color:Colors.indigo,
                        borderRadius: BorderRadius.circular(25)
                      ),
                        child: InkWell(onTap: () {
                          setState(() {
                            isactive=!isactive;
                          });
                        },
                          child:CustomColumnListHorizontal (date: dayes[index]["date"], day: dayes[index]["day"], monthe: dayes[index]["month"],)
                        ),
                      );
                      }
                      ),
                  ),
                 SizedBox(height: 20,) ,
                 Visibility(
                  visible:Tasks.isEmpty,
                  replacement: 
                   Container(height: 400,width:double.maxFinite,
                     child: ListView.separated(
                     scrollDirection:Axis.vertical ,
                     itemCount:Tasks.length,
                     separatorBuilder: (BuildContext context, int index) => 
                     const SizedBox(height: 10,),
                     itemBuilder: (BuildContext context, int index)=> CustomCard(task:Tasks[index],)
                      
                                    
                             
                             
                               
                                 
                               ),
   
      ),
      child:  Lottie.asset("assets/images/splach_icon.json",)
        
      )
      ])
      )));
   
  }
}