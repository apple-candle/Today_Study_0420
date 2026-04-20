import 'package:flutter/material.dart';
// 1. 경로 수정 (pages 폴더는 lib 바로 아래에 있으므로)
import 'pages/recipe_page.dart'; 

void main(){
  // runApp에도 const를 붙여주면 성능에 좋습니다.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "PatuaOne"),
      // 2. 소문자 recipe_page()를 대문자 RecipePage()로 수정!
      home: const RecipePage(), 
    );
  }
}