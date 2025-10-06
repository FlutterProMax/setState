import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Home(),
  ));
}


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int number = 0;

  List<String> images = [
    "Abduvali",
    "Ziyodulloh",
    "Elshodbek",
    "Ibrohimjon",
    "Behruzbek",
    "Sanjarbek",
    "Yahyobek",
    "Elnurbek"
  ];

  List<String> names = [
    "Mr.Cristiano Abduvali",
    "Mr.Lionel Ziyodulloh",
    "Mr.Elshodbek Junior",
    "Mr.Zlatan Ibrohimjon",
    "Mr.Ousmane Behruzbek",
    "Mr.Roberto Sanjarbek",
    "Mr.Antonio Yahyobek",
    "Mr.Lamine Elnurbek"
  ];

  int index = 0;

  List<String> levels = [
    "Yalqov",
    "Legend",
    "Junior",
    "Maymuncha",
    "Intermediate"
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutterchilar",
          style: TextStyle(
            fontSize: 25,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.green[600],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.lightGreen, Colors.lightGreenAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            tileMode: TileMode.clamp,
          ),
        ),
        child: Center(
          child: SizedBox(
            width: 360,
            child: Card(
              elevation: 5,
              shadowColor: Colors.lightGreenAccent,
              color: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              ),
              child: Padding(
                padding: EdgeInsets.all(40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 120,
                      backgroundImage: NetworkImage("https://sf3-two.vercel.app/${images[number]}.jpg"),
                    ),
                    SizedBox(height: 30),
                    Text("${names[number]}",
                      style: TextStyle(
                          fontSize: 25,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.stacked_bar_chart_rounded,
                          color: Colors.green[600],
                          size: 30,
                        ),
                        SizedBox(width: 20),
                        Text("${levels[index]}",
                          style: TextStyle(
                            color: Colors.green[600],
                            fontWeight: FontWeight.bold,
                            fontSize: 27,
                          ),
                        ),
                        SizedBox(width: 15.0),
                        IconButton(
                            onPressed: (){
                              setState(() {
                                if(index < levels.length - 1){
                                  index += 1;
                                } else{
                                  index = 0;
                                }
                              });
                            },
                            icon: Icon(Icons.refresh,
                              size: 30,
                              color: Colors.green[600],
                              weight: 20.0,
                            ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            setState(() {
              if(number < images.length - 1){
                number += 1;
              } else{
                number = 0;
              }
            });
          },
        child: Icon(
          Icons.change_circle_outlined,
          size: 27,
          color: Colors.white,
        ),
        backgroundColor: Colors.green[500],
      ),
    );
  }
}
