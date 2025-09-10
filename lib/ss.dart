import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'constants/colors.dart';

Widget singleList() {
  return Card(
    child: Padding(
      padding: EdgeInsets.only(left: 5,right: 10,top: 10,bottom: 10),
      child: Row(
        children:  [
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('License',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('001')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Valid',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('20/8/2025')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Used',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('Yes')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Expiration',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('Not Expired')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('User Name',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('Jhone Doe')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Email',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('happy334@gmail.com')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Phone',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('+46 81 548 515')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Price',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('51\$')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Paid',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('50\$')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Remaining',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text('1\$')],
          ),
          SizedBox(width: 20,),
          OutlinedButton(
            onPressed: (){}, // Disabled button
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.cardTitle,
            ),
            child: Text('Edit',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 10
              ),
            ),
          ),
          SizedBox(width: 20,),
          OutlinedButton(
            onPressed: (){}, // Disabled button
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.warning,
            ),
            child: Text('Delete',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 10
              ),
            ),
          )
        ],
      ),
    ),
  );
}