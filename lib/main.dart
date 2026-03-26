import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Whatsapp",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0XFF00A884)),
        useMaterial3: false,   
      ),
      debugShowCheckedModeBanner: false,
      home: SocialPlatformsPage() ,
    );
  }
}
