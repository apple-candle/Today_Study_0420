import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: StorePage(),
    );
  }
}

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  // 에러 해결! StatefulWidget은 build 대신 반드시 createState를 가져야 합니다.
  @override
  State<StorePage> createState() => _StorePageState(); 
}

// 2. 알맹이 클래스 (상태와 화면을 관리하는 곳)
class _StorePageState extends State<StorePage> {
  
  // 질문자님이 작성하신 build는 바로 이 안에 들어와야 합니다!
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20.0),
            child: Row(
              children: [
                Text('Woman', style: TextStyle(fontWeight: FontWeight.bold)),
                Spacer(),
                Text('Kids', style: TextStyle(fontWeight: FontWeight.bold)),
                Spacer(),
                Text('Shoes', style: TextStyle(fontWeight: FontWeight.bold)),
                Spacer(),
                Text('Bag', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Image.asset('assets/bag.jpeg'),
          SizedBox(height: 2,),
          Image.asset('assets/cloth.jpeg')
        ],
      ),
    );
  }
}