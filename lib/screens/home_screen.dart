// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import '../services/api_service.dart';
// import 'login_screen.dart';

// class HomeScreen extends StatelessWidget {
//   final ApiService api;

//   HomeScreen({required this.api});

//   Widget card(String title, VoidCallback onTap) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8),
//         padding: EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xff667eea), Color(0xff764ba2)],
//           ),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
//         ),
//         child: Row(
//           children: [
//             Icon(Icons.lock, color: Colors.white),
//             SizedBox(width: 10),
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void call(BuildContext context, Future fn) async {
//     try {
//       final res = await fn;

//       showDialog(
//         context: context,
//         builder: (_) => AlertDialog(content: Text(res.data.toString())),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error")));
//     }
//   }

//   // 🔥 FIXED LOGOUT (FIREBASE)
//   void logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();

//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => LoginScreen()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async => false, // 🚫 back disable
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text("Dashboard"),
//           backgroundColor: Color(0xff764ba2),

//           actions: [
//             IconButton(
//               icon: Icon(Icons.logout),
//               onPressed: () => logout(context),
//             ),
//           ],
//         ),

//         body: Padding(
//           padding: EdgeInsets.all(15),
//           child: Column(
//             children: [
//               card("Protected", () => call(context, api.getProtected())),
//               card("Admin", () => call(context, api.getAdmin())),
//               card("User", () => call(context, api.getUser())),
//               card("Rate Limited", () => call(context, api.getRateLimited())),
//               card("Proxy", () => call(context, api.getProxy())),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class HomeScreen extends StatelessWidget {
//   void logout() async {
//     await FirebaseAuth.instance.signOut();
//     // ❌ no navigation needed
//     // StreamBuilder will send user back to LoginScreen
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Home"),
//         backgroundColor: Color(0xff764ba2),
//         actions: [IconButton(icon: Icon(Icons.logout), onPressed: logout)],
//       ),

//       body: Center(
//         child: Text("Welcome Home 🚀", style: TextStyle(fontSize: 22)),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import '../services/api_service.dart';

// class HomeScreen extends StatelessWidget {
//   final ApiService api = ApiService(); // 🔥 add API here

//   HomeScreen({super.key});

//   // 🔥 CARD UI
//   Widget card(String title, VoidCallback onTap) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8),
//         padding: EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xff667eea), Color(0xff764ba2)],
//           ),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
//         ),
//         child: Row(
//           children: [
//             Icon(Icons.lock, color: Colors.white),
//             SizedBox(width: 10),
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔥 API CALL HANDLER
//   void call(BuildContext context, Future fn) async {
//     try {
//       final res = await fn;

//       showDialog(
//         context: context,
//         builder: (_) => AlertDialog(
//           title: Text("Response"),
//           content: Text(res.data.toString()),
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   // 🔥 FIREBASE LOGOUT
//   void logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();
//     // StreamBuilder automatically sends user back to LoginScreen
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Dashboard"),
//         backgroundColor: Color(0xff764ba2),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.logout),
//             onPressed: () => logout(context),
//           ),
//         ],
//       ),

//       body: Padding(
//         padding: EdgeInsets.all(15),
//         child: Column(
//           children: [
//             // 🔥 YOUR API ENDPOINTS UI (same as before)
//             card("Protected", () => call(context, api.getProtected())),
//             card("Admin", () => call(context, api.getAdmin())),
//             card("User", () => call(context, api.getUser())),
//             card("Rate Limited", () => call(context, api.getRateLimited())),
//             card("Proxy", () => call(context, api.getProxy())),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final ApiService api = ApiService();

  void logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  Widget card(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff667eea), Color(0xff764ba2)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(Icons.lock, color: Colors.white),
            SizedBox(width: 10),
            Text(title, style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  void call(BuildContext context, Future fn) async {
    try {
      final res = await fn;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text(res.data.toString())),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Color(0xff764ba2),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            card("Protected", () => call(context, api.getProtected())),
            card("Admin", () => call(context, api.getAdmin())),
            card("User", () => call(context, api.getUser())),
            card("Rate Limited", () => call(context, api.getRateLimited())),
            card("Proxy", () => call(context, api.getProxy())),
          ],
        ),
      ),
    );
  }
}
