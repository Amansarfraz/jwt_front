// // import 'package:flutter/material.dart';
// // import '../services/api_service.dart';

// // class SignupScreen extends StatefulWidget {
// //   @override
// //   _SignupScreenState createState() => _SignupScreenState();
// // }

// // class _SignupScreenState extends State<SignupScreen> {
// //   final api = ApiService();
// //   final username = TextEditingController();
// //   final password = TextEditingController();

// //   String role = "user";

// //   void signup() async {
// //     await api.signup(username.text, password.text, role);

// //     ScaffoldMessenger.of(
// //       context,
// //     ).showSnackBar(SnackBar(content: Text("Signup Successful")));

// //     Navigator.pop(context);
// //   }

// //   Widget field(String hint, controller) {
// //     return Container(
// //       margin: EdgeInsets.symmetric(vertical: 8),
// //       child: TextField(
// //         controller: controller,
// //         decoration: InputDecoration(
// //           hintText: hint,
// //           filled: true,
// //           fillColor: Colors.white,
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(15),
// //             borderSide: BorderSide.none,
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xff764ba2), Color(0xff667eea)],
// //           ),
// //         ),
// //         child: Center(
// //           child: Container(
// //             margin: EdgeInsets.all(20),
// //             padding: EdgeInsets.all(20),
// //             decoration: BoxDecoration(
// //               color: Colors.white.withOpacity(0.9),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Text(
// //                   "Create Account",
// //                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //                 ),

// //                 field("Username", username),
// //                 field("Password", password),

// //                 DropdownButton(
// //                   value: role,
// //                   items: ["user", "admin"]
// //                       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
// //                       .toList(),
// //                   onChanged: (v) => setState(() => role = v!),
// //                 ),

// //                 SizedBox(height: 10),

// //                 ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.deepPurple,
// //                     minimumSize: Size(double.infinity, 45),
// //                   ),
// //                   onPressed: signup,
// //                   child: Text("Signup"),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import '../services/api_service.dart';

// class SignupScreen extends StatefulWidget {
//   @override
//   _SignupScreenState createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final api = ApiService();
//   final username = TextEditingController();
//   final password = TextEditingController();

//   String role = "user";

//   void signup() async {
//     if (username.text.isEmpty || password.text.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
//       return;
//     }

//     await api.signup(username.text.trim(), password.text.trim(), role);

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text("Signup Successful")));

//     Navigator.pop(context);
//   }

//   Widget field(String hint, controller) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 8),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintText: hint,
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xff764ba2), Color(0xff667eea)],
//           ),
//         ),
//         child: Center(
//           child: Container(
//             margin: EdgeInsets.all(20),
//             padding: EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.92),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   "Create Account",
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                 ),

//                 field("Username", username),
//                 field("Password", password),

//                 DropdownButton(
//                   value: role,
//                   items: ["user", "admin"]
//                       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                       .toList(),
//                   onChanged: (v) => setState(() => role = v!),
//                 ),

//                 SizedBox(height: 10),

//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     minimumSize: Size(double.infinity, 45),
//                   ),
//                   onPressed: signup,
//                   child: Text("Signup"),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class SignupScreen extends StatefulWidget {
//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final email = TextEditingController();
//   final password = TextEditingController();

//   void signup() async {
//     if (email.text.isEmpty || password.text.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
//       return;
//     }

//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: email.text.trim(),
//         password: password.text.trim(),
//       );

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Signup Successful")));

//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Signup Failed: $e")));
//     }
//   }

//   Widget input(String hint, controller, {bool obscure = false}) {
//     return TextField(
//       controller: controller,
//       obscureText: obscure,
//       decoration: InputDecoration(hintText: hint),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             input("Email", email),
//             input("Password", password, obscure: true),

//             SizedBox(height: 10),

//             ElevatedButton(onPressed: signup, child: Text("Signup")),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  bool isLoading = false;

  void signup() async {
    if (email.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Signup Successful")));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Signup Failed")));
    }

    setState(() => isLoading = false);
  }

  Widget input(
    String hint,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff764ba2), Color(0xff667eea)],
          ),
        ),
        child: Center(
          child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.92),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                input("Email", email),
                input("Password", password, obscure: true),

                SizedBox(height: 15),

                isLoading
                    ? CircularProgressIndicator()
                    : ElevatedButton(onPressed: signup, child: Text("Signup")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
