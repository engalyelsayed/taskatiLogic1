// ignore_for_file: sized_box_for_whitespace, must_be_immutable

import 'package:flutter/material.dart';
import 'package:taskati_app/widgets/custom_button.dart';
import 'package:taskati_app/widgets/custom_title_with_textfield.dart';

class AddTask extends StatelessWidget {
   AddTask({super.key});
  TextEditingController tasktitlecontroller =TextEditingController();
   TextEditingController taskdescriptioncontroller =TextEditingController();
    TextEditingController taskdatecontroller =TextEditingController();
    
     TextEditingController taskstarttimecontroller =TextEditingController();
      TextEditingController taskendtimecontroller =TextEditingController();
      GlobalKey <FormState> formkey=GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title:Text("addtask",style: TextStyle(color: Colors.blue,fontSize: 20),),
        centerTitle: true,),
        body:Form(
          key:formkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child:Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly
              ,
              children: [
                CustomTitleWithTextfield(customwidth: MediaQuery.sizeOf(context).width,
                 customTitle: 'Title', mxline:1, customhint: 'write the task title', controller:tasktitlecontroller,),
                 SizedBox(height: 20,),
                 CustomTitleWithTextfield(customwidth:  MediaQuery.sizeOf(context).width,
                  customTitle: "Describtion", mxline: 3, customhint: 'details about your task', controller: taskdescriptioncontroller,),
                  SizedBox(height: 10,),
                  CustomTitleWithTextfield(customwidth:  MediaQuery.sizeOf(context).width,
                   customTitle: "Date",
                    mxline: 1,sufixicon: IconButton(onPressed: (){}, icon: Icon(Icons.calendar_view_day_rounded)), customhint: '17/12/2025', controller: taskdatecontroller,),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        CustomTitleWithTextfield(customwidth:  MediaQuery.sizeOf(context).width*.46,
                         customTitle: "Start Time", mxline: 1,sufixicon:
                          IconButton(onPressed:(){}, icon: Icon(Icons.alarm),), customhint: '10:45 Am', controller: taskstarttimecontroller,),
                          SizedBox(width:  MediaQuery.sizeOf(context).width*.02,),
                             CustomTitleWithTextfield(customwidth:  MediaQuery.sizeOf(context).width*.48,
                         customTitle: "EndTime", mxline: 1,sufixicon:
                          IconButton(onPressed:(){
                           
                          }, icon: Icon(Icons.alarm),), customhint: '11:45 Pm', controller: taskendtimecontroller,),
                      ],
                    ),SizedBox(height: 10,),
                    Row(
                      children: List.generate(3,(index)=> CircleAvatar(radius:25 ,backgroundColor: Colors.red,))
                        
                
                        ),
                        SizedBox(height: 25,),
                
                
                
                
                        CustomButton(clabel: "Addtask",
                         cwidth: 250, labelfont: 30, cheight: 70, craduis: 15,
                          ontab:(){}, ccolor: Colors.deepPurple, labelcolor: Colors.white)
                      
                    
              ],
            ),
             
                
            ),
        ),
        ),
    );
      
  }
}