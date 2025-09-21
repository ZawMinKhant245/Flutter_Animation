import 'dart:math';

import 'package:flutter/material.dart';

class DrawerAnimation extends StatelessWidget {
  const DrawerAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return MyDrawer(
      drawer: Material(
        child: Container(
          color: Colors.blueGrey,
          child: ListView.builder(
              padding: EdgeInsets.only(top: 100,left: 80),
              itemCount: 20,
              itemBuilder:(context,index){
                return ListTile(
                  title: Text('Items $index'),
                );
              }
          ),
        ),
      ),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Drawer'),
          ),
          body: Container(
            color: Colors.blueGrey,
          ),
        ),
    );
  }
}
 class MyDrawer extends StatefulWidget {
  final Widget child;
  final Widget drawer;

   const MyDrawer({super.key, required this.drawer, required this.child});

   @override
   State<MyDrawer> createState() => _MyDrawerState();
 }

 class _MyDrawerState extends State<MyDrawer> with TickerProviderStateMixin{

  late AnimationController _xAnimationControllerForChild;
  late Animation<double> _yAnimationForChild;

  late AnimationController _xAnimationControllerForDrawer;
  late Animation<double> _yAnimationForDrawer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _xAnimationControllerForChild = AnimationController(
        vsync: this,
      duration: const Duration(milliseconds: 300)
    );
    _yAnimationForChild=Tween<double>(
      begin: 0.0,
      end: -pi / 2,
    ).animate(_xAnimationControllerForChild);

    _xAnimationControllerForDrawer = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300)
    );
    _yAnimationForDrawer=Tween<double>(
      begin: pi / 2.7,
      end: 0.0,
    ).animate(_xAnimationControllerForDrawer);

  }
  @override
  void dispose() {
    _xAnimationControllerForDrawer.dispose();
    _xAnimationControllerForChild.dispose();
    // TODO: implement dispose
    super.dispose();
  }
   @override
   Widget build(BuildContext context) {
    final screenWigth=MediaQuery.of(context).size.width;
    final maxDrag=screenWigth *0.8;
     return GestureDetector(
       onHorizontalDragUpdate: (details){
         final delta=details.delta.dx/ maxDrag;
         _xAnimationControllerForDrawer.value += delta;
         _xAnimationControllerForChild.value += delta;
       },
       onHorizontalDragEnd: (details){
         if(_xAnimationControllerForChild.value < 0.5){
           _xAnimationControllerForChild.reverse();
           _xAnimationControllerForDrawer.reverse();
         }else{
           _xAnimationControllerForChild.forward();
           _xAnimationControllerForDrawer.forward();
         }
       },
       child: AnimatedBuilder(
         animation: Listenable.merge(
           [
             _xAnimationControllerForChild,
             _xAnimationControllerForDrawer,
           ]
         ),
         builder: (BuildContext context, Widget? child) {
           return  Stack(
             children: [
               Container(
                 color: Colors.grey,
               ),
               Transform(
                   alignment: Alignment.centerLeft,
                   transform: Matrix4.identity()..setEntry(3,2,0.001,)..translate(_xAnimationControllerForChild.value * maxDrag)..rotateY(_yAnimationForChild.value),
                   child: widget.child),
               Transform(
                   alignment: Alignment.centerRight,
                   transform: Matrix4.identity()..setEntry(3,2,0.001,)..translate(-screenWigth + _xAnimationControllerForDrawer.value * maxDrag)..rotateY(_yAnimationForDrawer.value),
                   child: widget.drawer),
             ],
           );
         },

       ),
     );
   }
 }

