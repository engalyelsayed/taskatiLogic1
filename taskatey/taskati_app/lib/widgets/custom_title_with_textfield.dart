// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';

class CustomTitleWithTextfield extends StatelessWidget {
 
  final double customwidth;
  final String customTitle;
  final int mxline;
  final String customhint;
  final IconButton?sufixicon;
  final TextEditingController controller;
   const CustomTitleWithTextfield({super.key, required this.customwidth, required this.customTitle, required this.mxline, this.sufixicon, required this.customhint, required this.controller});

  @override
  Widget build(BuildContext context) {
    return   Container(width:customwidth,
          child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start
              ,children: [
              Text(customTitle,style: TextStyle(fontSize: 22,color:Colors.indigo)),
              TextFormField(maxLines: mxline,
              
                decoration: InputDecoration(hint: Text(customhint),
                suffixIcon: sufixicon,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)
                  )
                ),
              ),
            
            
            ],),
         
        );
  }
}