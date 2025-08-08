import 'package:flutter/material.dart';
import 'package:quiseapp/quismodel.dart';

class Quishomeexp extends StatefulWidget {
  const Quishomeexp({super.key});

  @override
  State<Quishomeexp> createState() => _QuishomeexpState();
}

class _QuishomeexpState extends State<Quishomeexp> {
  late PageController quizcontroller;
  late List<String?> useranswer;
  @override
  void initState() {
    super.initState();
    quizcontroller = PageController();
    useranswer = List.filled(queAns.length, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: PageView.builder(controller:quizcontroller,
      itemCount: queAns.length,
      itemBuilder: (context, index) {return Container(child: Column(mainAxisAlignment:MainAxisAlignment.center,children: [Center(child: Text(queAns[index]["questions"],),),],));

      }));
  }
}
