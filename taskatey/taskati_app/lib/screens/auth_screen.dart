// ignore_for_file: file_names, prefer_const_constructors_in_immutables

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati_app/screens/home_screen.dart';
import 'package:taskati_app/widgets/custom_button.dart';

class AuthScreen extends StatefulWidget {
  AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  XFile? photo;

  ImagePicker picker =ImagePicker();
  void pickimagefromCamera()async{
    photo=await picker.pickImage(source:ImageSource.camera);
    setState(() {
      
    });
  }
 void pickimagefromGallery()async{
    photo=await picker.pickImage(source:ImageSource.gallery);
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 100),
                CircleAvatar(radius: 100,
                backgroundImage :(photo==null)? AssetImage("assets/images/fareees.png"):
                    Image.file(File(photo?.path?? " ")).image, ) ,
               
                SizedBox(height: 25),
                CustomButton(
                  clabel: "Chose from Gallery "
                  
                  
                  ,
                  cwidth: 300,
                  labelfont: 28,
                  cheight: 65,
                  craduis: 15,
                  ontab: (){pickimagefromGallery();},
                  ccolor: const Color.fromRGBO(98, 53, 246, 1),
                  labelcolor: Colors.white,
                ),
                SizedBox(height: 20,),
               CustomButton(
                  clabel: "Chose from Camera ",
                  cwidth: 300,
                  labelfont: 28,
                  cheight: 65,
                  craduis: 15,
                  ontab: (){pickimagefromCamera();},
                  ccolor: const Color.fromRGBO(98, 53, 246, 1),
                  labelcolor: Colors.white,
                ),
                SizedBox(height: 20,) ,
                Divider(
                  thickness:2.5 ,
                  indent: 20,
                  endIndent: 20,
                  color: const Color.fromARGB(255, 112, 115, 120),
                ),
                SizedBox(height: 15,),
                TextFormField(
                  onTapOutside: (val){
                  FocusScope.of(context).unfocus();
                },
                  decoration: InputDecoration(hint: Text("please enter avalid name"),
               enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.green))   ,
               disabledBorder:OutlineInputBorder(borderSide: BorderSide(color: const Color.fromARGB(255, 153, 25, 238)))   , 
              errorBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),

                  focusedErrorBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.orange)),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,
                     )
                    )
                  ),
                ),SizedBox(height: 20),
                TextFormField(
                  onTapOutside: (val){
                  FocusScope.of(context).unfocus();
                },
                  decoration: InputDecoration(hint: Text("please enter avalid email"),
                    border: OutlineInputBorder(borderSide:
                     BorderSide(color: Colors.indigo,
                    
                    ) ,
                             
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,
                     )
                    )
                  ),
                ),SizedBox(height: 20),TextFormField(
                  onTapOutside: (val){
                  FocusScope.of(context).unfocus();
                },
                  decoration: InputDecoration(hint: Text("please enter avalid password"),
                    border: OutlineInputBorder(borderSide:
                     BorderSide(color: Colors.indigo,
                    
                    ) ,
                             
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,
                     )
                    )
                  ),
                ),SizedBox(height: 20,),
                
      
      
      
      
                CustomButton(clabel: "Submitt", cwidth: 250, labelfont: 25, cheight: 55,
                 craduis: 15, ontab: (){
                  Navigator.pushAndRemoveUntil(context,
                   MaterialPageRoute(builder: (context)=>HomeScreen()), (e)=>false);
                 }, ccolor:Color.fromRGBO(98, 53, 246, 1),
                  labelcolor: Colors.white)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
