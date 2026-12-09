import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:personalapp/login_page.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: SingleChildScrollView(
        child: Column (
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 10,),

            Center(
              child: Image.asset(
                 'assets/images/steam avatar.png',
                width: 95,
                height: 95,
                fit: BoxFit.cover,
              ),
            ),

            Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //name
                  Text("Full Name", style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
                  Text("David Beckham", style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  )),

                  SizedBox(height: 15,),

                  //email
                  Text("Email", style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
                  Text("davidbeckham@gmail.com", style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  )),

                  SizedBox(height: 15,),


                  //company
                  Text("Company", style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
                  Text("DITS", style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  )),

                  SizedBox(height: 15,),


                  //contact
                  Text("Contact", style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
                  Text("08003453333", style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  )),

                  SizedBox(height: 60,),

                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Text('Edit', style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20,),

                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        // End Firebase login session
                        await FirebaseAuth.instance.signOut();

                        // Redirect to LoginScreen and clear navigation history
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                              (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                          side: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                      ),
                      child: const Text('Logout', style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ),
                  ),

                ],
              ),
            )
          ],
        ),
      )

    );
  }
}
