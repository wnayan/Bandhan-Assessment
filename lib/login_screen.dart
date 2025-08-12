// import 'package:bandhan_agritech_assesment/detection_screen.dart';
// import 'package:bandhan_agritech_assesment/sign_up_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State {
//   // Hardcoded credentials
//   String validEmail = 'test@example.com';
//   String validPassword = '123456';

// final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
  
    
//   void _login() {
//     final email = _emailController.text.trim().toLowerCase();
//     final password = _passwordController.text;
//     if (email == validEmail && password == validPassword) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => DetectionScreen()),
//       );
//     } else {
//       showDialog(
//         context: context,
//         builder: (_) => AlertDialog(
//           title: Text('Login Failed'),
//           content: Text('Invalid email or password.'),
//           actions: [
//             TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: Text('OK')
//             )
//           ],
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox(
//         width: MediaQuery.of(context).size.width,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 30.0, bottom: 20),
//                   child: Center(
//                     child: Text(
//                       "Bandhan Agritech",
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 26,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 30.0, bottom: 20),
//                   child: Center(
//                     child: Text(
//                       "Login to your Account",
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20.0, bottom: 20),
//                   child: Container(
//                     height: 50,
//                     width: MediaQuery.of(context).size.width - 100,
//                     decoration: BoxDecoration(
//                       color: const Color.fromRGBO(255, 255, 255, 1),
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: const [
//                         BoxShadow(
//                           blurRadius: 10,
//                           spreadRadius: 0,
//                           color: Color.fromRGBO(0, 0, 0, 0.15),
//                         ),
//                       ],
//                     ),
//                     child:  TextFormField(
//                 controller: _emailController,
//                 decoration: InputDecoration(
//                   contentPadding: EdgeInsets.all(10),
//                   labelText: 'Email',border: InputBorder.none),
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (val) =>
//                   val == null || val.isEmpty ? 'Enter email' : null,
//               ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20.0, bottom: 20),
//                   child: Container(
//                     height: 50,
//                     width: MediaQuery.of(context).size.width - 100,
//                     decoration: BoxDecoration(
//                       color: const Color.fromRGBO(255, 255, 255, 1),
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Color.fromRGBO(0, 0, 0, 0.15),
//                           blurRadius: 10,
//                           spreadRadius: 0,
//                         ),
//                       ],
//                     ),
//                     child:    TextFormField(
//                 controller: _passwordController,
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.all(10),
//                   labelText: 'Password'),
//                 obscureText: true,
//                 validator: (val) =>
//                   val == null || val.isEmpty ? 'Enter password' : null,
//               ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20.0, bottom: 20),
//                   child: GestureDetector(
//                     onTap: () {
//                        if(_formKey.currentState?.validate() ?? false){
//                     _login();
//                   }
                     
//                     },
//                     child: Container(
//                       height: 50,
//                       width: MediaQuery.of(context).size.width - 100,
//                       decoration: BoxDecoration(
//                         color: const Color.fromRGBO(14, 161, 125, 1),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Sign In",
//                           style: GoogleFonts.poppins(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w500,
//                             color: const Color.fromRGBO(255, 255, 255, 1),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 // Spacer(),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 170.0),
//                   child: GestureDetector(
//                     onTap: () {},
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       // crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           "Don’t have an account?",
//                           style: GoogleFonts.poppins(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.of(context).push(
//                               MaterialPageRoute(
//                                 builder: (context) => SignUpScreen(),
//                               ),
//                             );
//                           },
//                           child: Text(
//                             "Sign up",
//                             style: GoogleFonts.poppins(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w400,
//                               color: const Color.fromRGBO(14, 161, 125, 1),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:bandhan_agritech_assesment/detection_screen.dart';
import 'package:bandhan_agritech_assesment/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Hardcoded credentials
  String validEmail = 'test@example.com';
  String validPassword = '123456';

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _login() {
    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text;
    if (email == validEmail && password == validPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DetectionScreen()),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Login Failed'),
          content: Text('Invalid email or password.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Form( // <-- Added Form here
            key: _formKey, // <-- Connect form key here
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 30.0, bottom: 20),
                      child: Center(
                        child: Text(
                          "Bandhan Agritech",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 26,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30.0, bottom: 20),
                      child: Center(
                        child: Text(
                          "Login to your Account",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0, bottom: 20),
                      child: Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width - 100,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(255, 255, 255, 1),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 0,
                              color: Color.fromRGBO(0, 0, 0, 0.15),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            labelText: 'Email',
                            border: InputBorder.none,
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: (val) =>
                              val == null || val.isEmpty ? 'Enter email' : null,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0, bottom: 20),
                      child: Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width - 100,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(255, 255, 255, 1),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              color: Color.fromRGBO(0, 0, 0, 0.15),
                              blurRadius: 10,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(10),
                            labelText: 'Password',
                          ),
                          obscureText: true,
                          validator: (val) => val == null || val.isEmpty
                              ? 'Enter password'
                              : null,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0, bottom: 20),
                      child: GestureDetector(
                        onTap: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            _login();
                          }
                        },
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width - 100,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(14, 161, 125, 1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Sign In",
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromRGBO(255, 255, 255, 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 170.0),
                      child: GestureDetector(
                        onTap: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account?",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => SignUpScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign up",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(14, 161, 125, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
