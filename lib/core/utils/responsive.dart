import 'package:flutter/material.dart';

class Responsive {
  static double w(context) => MediaQuery.of(context).size.width;
  static double h(context) => MediaQuery.of(context).size.height;
}
