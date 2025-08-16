import 'package:flutter/material.dart';
import 'package:parking/style/font%20style/fontstyle.dart';
import '../../../style/color/color.dart';
import '../../../widgets/button/custombutton.dart';
import '../../../widgets/textfield/customtextfield.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController=TextEditingController();
  final passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [
            Container(
              color:Colors.white
            ),
            Container(
              height: 400,
              decoration: const BoxDecoration(
                color: ParkingColors.primary,
                // gradient: LinearGradient(colors: [
                //   Color.fromARGB(255, 0, 102, 102),
                //   Color.fromARGB(255, 0, 102, 102)
                // ],
                // begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter
                // ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Center(
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.white,
                            child: Image(
                              image: AssetImage('assets/images/c1.png',),
                            ),
                          )),
                      SizedBox(height: 10,),
                      Center(
                        child: Text('Vinsup Parking',style: ParkingStyle.heading(color: Colors.white, fntweight: FontWeight.bold),),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),

                  SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
            // Positioned LOGIN Container
            Positioned(
              top: 300,
              left: 40,
              right: 40,
              child: Container(
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      'Login Account',
                      style:ParkingStyle.headingLarge(color: Colors.black, fntweight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Enter Your Email & Password to continue!',
                      style: ParkingStyle.titleLarge(color: Colors.black, fntweight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomTextField(controller: emailController, keyboardType: TextInputType.emailAddress, labeltext: 'Email'),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomTextField(controller: passwordController, keyboardType: TextInputType.text, labeltext: 'Password',obscureText: true,),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomButton(title: 'Login', onpressed: (){Navigator.pushNamed(context, '/dashboardscreen');}),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
