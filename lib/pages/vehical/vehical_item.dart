import 'package:flutter/cupertino.dart';
import 'package:first_flutter_flower/design/colors.dart';
import 'package:flutter/material.dart';
import 'package:first_flutter_flower/design/images.dart';

class VehicalItem extends StatelessWidget {

  const VehicalItem({super.key});

  @override 
  Widget build(BuildContext context){
    return SizedBox(
      height: 64,
      child: Card(
      margin: EdgeInsets.zero,
      color: surfaceColor,
      elevation:0.06,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      
      child: InkWell(
        borderRadius:BorderRadius.circular(8),
        onTap:(){},
        child:Padding(
        padding: const EdgeInsets.only(left: 8,right:16),
        child: Row(children:<Widget>[
          car_Img,
          _title(),
          _state()
        ]),
      ),
      )
    )
    );
    
  }

  Widget _title(){
    return Expanded(
      child:Padding(
      padding: const EdgeInsets.only(left: 8,right:8),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      
      children: <Widget>[
      const Text('BMW X5',
        maxLines: 2,
        overflow:TextOverflow.ellipsis,
        style: TextStyle(
          color: sacodareColor,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      // const Text('Driver', style:TextStyle(
      //   color:sacodarevariantColor,
      //   fontSize: 14,
      //   fontWeight: FontWeight.w400,
      // )),

      RichText(
        maxLines: 1,
        overflow:TextOverflow.ellipsis,
        text: const TextSpan(
        style:TextStyle(fontSize: 14),
        children:<TextSpan>[
          TextSpan(text:'Driver: ',
          
          style:TextStyle(
            color:sacodarevariantColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          )),
          TextSpan(text:'Paul ',
          
          style:TextStyle(
            color:sacodareColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ))

        ]
        
      ))
      ])
    )
    );
  }

  Widget _state(){
    return InkResponse(
      onTap:(){},
      child:  Column(
      mainAxisAlignment:MainAxisAlignment.center,
      children: <Widget>[
      car_img_svg,
      const Text('pickup',style: TextStyle(
        color:sacodarevariantColor,
        fontSize: 12,
        fontWeight:FontWeight.w400
      ),)
    ],)
    );
    
  }

}