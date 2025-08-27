import 'package:flutter/material.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("@Banshica26",
        style: TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
          ),
        ),
      
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section (Image + Details)
            Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/banshica.jpg"), // tumhari image
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Banshica Pandey",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "+375(29)9638433",
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                    // SizedBox(height: 4),
                    // Text(
                    //   "@banshica",
                    //   style: TextStyle(fontSize: 14, color: Colors.grey),
                    // ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),
             const Text(
              "Account",
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
               SizedBox(height: 4),

            const Text(
              "+91 9876534210",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
               SizedBox(height: 4), // thoda gap
    Text(
      "Tap to to change mobile number",
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey, // 👈 yaha grey color diya
      ),
    ),
     const Divider(height: 30),
            const Text(
              "@Banshica26",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
               SizedBox(height: 4), // thoda gap
    Text(
      "username",
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey, // 👈 yaha grey color diya
      ),
    ),
 const Divider(height: 30),
            // Bio
            const Text(
              " I'm Senior Frontend Developer from Microsoft",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
               SizedBox(height: 4), // thoda gap
    Text(
      "Bio",
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey, // 👈 yaha grey color diya
      ),
    ),
  


            const Divider(height: 30),

            // Settings Section
            const Text(
              "Settings",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notification and Sounds"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text("Privacy and Security"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.data_usage),
              title: const Text("Data and Storage"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Chat settings"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.devices),
              title: const Text("Devices"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
