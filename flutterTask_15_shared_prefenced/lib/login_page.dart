import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  // const LoginPage({Key? key}) : super(key: key);
  String storedData = "";


  @override
  State<LoginPage> createState() => _LoginPageState();

}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController myLoginController = TextEditingController();

  @override
  void initState()  {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * .30,
              decoration: BoxDecoration(
                  image:DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage("assets/images/loginImage.png"),)
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:20, vertical: 10),
              child: Form( key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.storedData),
                    TextFormField(
                      controller: myLoginController,
                      decoration: InputDecoration(labelText: "Username, email & phone number"),
                    ),
                    customSizedBox(),
                    ElevatedButton(
                      onPressed: () async {
                        SharedPreferences sharedPreferences =await SharedPreferences.getInstance();
                        sharedPreferences.setString("myData", myLoginController.text);
                      },
                      child: Text("Save"),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        SharedPreferences sharedPreferences =await SharedPreferences.getInstance();
                        myLoginController.text = sharedPreferences.getString("myData") ?? "";
                        setState(() {

                        });
                      },
                      child: Text("Get data"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customSizedBox() => SizedBox(
    height: 10,
  );

  InputDecoration customInputDecoration(String hintText) {
    return InputDecoration(
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color:Colors.grey,
            )
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
            )
        )
    );
  }

}