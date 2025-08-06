import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:stopwatch/Data/lap_data.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _isActive = false;
  var _isRunning = false;
  Timer? _timer;
  int _milliseconds = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  SizedBox(
                      height: 250,
                      width: 250,
                      child: Image.asset("assets/images/clock_frame.png")
                  ),
                  Positioned(
                    left: 27,
                    top: 87,
                    child: Row(
                      children: [
                        Text(_formatTime(_milliseconds),style: TextStyle(color: Colors.white, fontSize: 50),),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          Container(
            height: 300,
            width: 300,
            color: Colors.transparent,
            child: ListView.builder(
              itemCount: LapData.getLength(),
                itemBuilder: (context, index){
                  int reversedIndex = LapData.getLength() - 1 - index;
                  return LapData.CustomLapWidget(reversedIndex);
                }
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _isActive ? Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: _isRunning ? Colors.white : Colors.white38)
                  ),
                  child: IconButton(onPressed: _isRunning ? addFlag : null,
                      icon: Icon(Icons.flag, color: _isRunning ? Colors.white : Colors.white38, size: 30,))
              ) : SizedBox(),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.lightBlueAccent)
                ),
                  child: IconButton(onPressed: _isRunning ? _stopSW : _startSW, icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow_rounded, color: Colors.lightBlueAccent, size: 50,))
              ),
              _isActive ? Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: _isRunning ? Colors.white38 : Colors.white)
                  ),
                  child: IconButton(onPressed: _isRunning ? null : _resetSW, icon: Icon(Icons.replay, color: _isRunning ? Colors.white38 : Colors.white, size: 30,))
              ) : SizedBox(),
            ],
          )
        ],
      ),
    );
  }

  void _startSW(){
    _isRunning = true;
    if(_isActive == false){
      _isActive = true;
    }
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer){
      setState(() {
        _milliseconds += 100;
      });
    });
  }

  void _stopSW(){
    setState(() {
      _timer?.cancel();
      _isRunning = false;
    });
  }

  void _resetSW(){
    setState(() {
      _isActive = false;
      _milliseconds = 0;
      LapData.resetLapArray();
    });
  }

  String _formatTime(int millis){
    int milliseconds = (millis % 1000) ~/ 10; // two-digit millis (00–99)
    int seconds = (millis ~/ 1000) % 60;
    int minutes = (millis ~/ 60000) % 60;
    return '${_twoDigits(minutes)}:${_twoDigits(seconds)}:${_twoDigits(milliseconds)}';
  }

  void addFlag(){
    setState(() {
      LapData.addToLap(_formatTime(_milliseconds));
    });
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');
}