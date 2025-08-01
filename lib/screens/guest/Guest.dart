import 'package:essaie1/screens/guest/Auth.dart';
import 'package:essaie1/screens/guest/Password.dart';
import 'package:essaie1/screens/guest/Term.dart';
import 'package:flutter/material.dart';

class GuestScreens extends StatefulWidget {
  const GuestScreens({super.key});

  @override
  State<GuestScreens> createState() => _GuestScreensState();
}

class _GuestScreensState extends State<GuestScreens> {
  List<Widget> _widget = [];
  int _indexSelected = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    
    _widget.addAll([
      AuthScreens( onChangedStep: (index) =>setState(() {
        _indexSelected = index;
      })),
      TermScreens( onChangedStep: (index) =>setState(() {
        _indexSelected = index;
      })),
      PasswordScreens( onChangedStep: (index) =>setState(() {
        _indexSelected = index;
      })),
    ]);
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      child: _widget.elementAt(_indexSelected),
    );
  }
}
