import 'package:flutter/material.dart';
import 'package:taskati_app/Models/task_model.dart';

class CustomCard extends StatelessWidget {
  final TaskModel task;
  const CustomCard({super.key,required this.task});

  @override
  Widget build(BuildContext context) {
    return  Card(
      child:  Container(height:170 ,
                            decoration: BoxDecoration(
                              color: task.taskcolor,
                              borderRadius: BorderRadius.circular(25)),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(padding: EdgeInsets.all(8),
                                  child: Column(
                                    children: [
                                      Text(task.tasktitle,style: TextStyle(color:const Color.fromARGB(255, 223, 226, 227),fontSize: 25),),
                                      SizedBox(height: 5,),
                                      Row(
                                        children: [
                                          Icon(Icons.alarm_on_outlined,size:60,color: Colors.white),SizedBox(width: 10,),
                                        Text(task.taskstartTime,style: TextStyle(color:Colors.white,fontSize: 20)),SizedBox(width:20),
                                        Text(task.taskendtime,style: TextStyle(color:Colors.white,fontSize: 20))
                                        
                                          
                                        ],
                                      ),
                                      SizedBox(height: 5,),
                                      Text(task.taskdescription,style: TextStyle(color:Color.fromARGB(255, 237, 239, 240),fontSize: 20),),
                                      
                                      
                                      
                                    ],
                                  )),
                                
                                Row(
                                  children: [
                                    VerticalDivider(
                                      indent: 15,
                                      endIndent: 15,
                                      thickness: 2,
                                    ),
                                  
                                RotatedBox(quarterTurns: 3,
                                child: Text(task.taskstatus,
                                 style: TextStyle(color: 
                                  Color.fromARGB(255, 249, 249, 247),fontSize:30 )
                                  )
                                  )
                                  ]
                                  )
                                 
                                  ])
                                  ));}}
                                  
                                 
                                 
                                  
                                  
                          
                          
                          
                          
                      
