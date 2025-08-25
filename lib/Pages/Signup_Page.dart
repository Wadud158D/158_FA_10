import 'package:flutter/material.dart';
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("Images/welcomepage Image 2025-08-14 at 14.38.11_dea84bc3.jpg",fit: BoxFit.cover,)   //ink oil and gesture detector
            ,),
          Positioned(
              top: 30,
              left: 10,
              child: IconButton(onPressed:(){
                Navigator.pop(context);
              }, icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,))
          ),
          Center(
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 200,
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20)
                        )

                    ),
                    child: Column(
                      children: [
                        Text(style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple),
                          'Welcome',
                        ),
                        SizedBox(
                          height: 20,
                          width: 20,
                        ),
                        TextField(
                          decoration: InputDecoration(
                              labelText: 'Email',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              )
                          ),
                        ),
                        SizedBox(
                          height: 10,
                          width: 10,
                        ),
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                          width: 10,
                        ),
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          width: 30,
                        ),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:Colors.deepPurple,
                              foregroundColor: Colors.white,
                              minimumSize: Size(200, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                            onPressed: (){}, child:Text('Sign In')),
                        SizedBox(
                          height: 20,
                          width: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('already have an account?'),
                            TextButton(onPressed: (){
                              Navigator.pop(context);
                            }, child: Text('Sign In'))
                          ],
                        )
                      ],
                    ),


                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
