import 'package:flutter/material.dart';
import 'dart:math';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int num = 1 ;
  var random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      centerTitle: true,
      backgroundColor: Colors.red,
      title: Text("Dice Game",
      style: TextStyle(
        fontFamily: "Quicksand",
        fontSize: 30,
        fontWeight: FontWeight.bold

      ),
      
      ),
     ),

     body: Center(
      child: Container(
       padding: EdgeInsetsDirectional.all(50),
        height: 500,
        width: 350,
        decoration: BoxDecoration(
           color: const Color.fromARGB(255, 202, 202, 202),
          borderRadius: BorderRadius.all(Radius.circular(50)),
          boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.5), // Shadow color
        spreadRadius: 3,                      // How wide the shadow spreads
        blurRadius: 7,                        // How soft the shadow looks
        offset: Offset(3, 3),                 // X and Y direction
      ),
    ]

        ),
        


        child:Column(
          children: [

            Image.asset("assets/images/dice-$num.png",width:200 ,),

            Padding(padding: EdgeInsetsGeometry.fromLTRB(10, 30, 10, 10),
            child:Text("you got number - $num",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold

            ),
            )
            
            ),

            ElevatedButton(onPressed: (){
             setState(() {



               num = 1+ random.nextInt(6);
             }); 
            }, child: Text("roll"))


          ],

       

        )
        
      ),
     ),
    );
  }
}
