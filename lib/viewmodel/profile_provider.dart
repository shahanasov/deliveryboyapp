import 'package:flutter/material.dart';

class ProfileProvider with ChangeNotifier {
  String name = "John Doe";
  String email = "johndoe@example.com";
  String phone = "+91 8086808600";
  String address = "123, Main Street, Kochi, Kerala";
  String profileImage = "assets/images/boy.png";
}
