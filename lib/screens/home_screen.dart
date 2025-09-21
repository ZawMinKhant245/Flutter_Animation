import 'dart:math';

import 'package:flutter/material.dart';
import 'dart:math' show pi;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double>_animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
        vsync: this,
      duration: const Duration(seconds: 2)
    );
    _animation = Tween<double>(
        begin: 0.0,end: 2 * pi)
        .animate(_controller);
    _controller.repeat();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context,child){
            return  Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY( //change the rotation X,Y,Z
                  _animation.value
              ),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blueGrey,
                ),
              ),
            );
          },

        )
        ,),
    );
  }
}
