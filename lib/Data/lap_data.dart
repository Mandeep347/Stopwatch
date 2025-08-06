import 'package:flutter/material.dart';

class LapData{
  static List<String> _lapArr = ["00:01:23", "00:02:10", "00:03:05"];

  static CustomLapWidget(int index){
    return Column(
      children: [
        SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(children: [ Icon(Icons.flag, color: Colors.white60,size: 20,),Text(": ${index+1}", style: TextStyle(color: Colors.white60, fontSize: 20),)],),
            Text(_lapArr[index], style: TextStyle(color: Colors.blue, fontSize: 30),),
          ],
        )
      ],
    );
  }

  static addToLap(String data){
    _lapArr.add(data);
  }

  static getLength(){
    return _lapArr.length;
  }

  static resetLapArray(){
    _lapArr = [];
  }
}