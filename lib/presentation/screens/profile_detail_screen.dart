import 'package:flutter/material.dart';

class ProfileDetailPage extends StatefulWidget {
  const ProfileDetailPage({super.key, required String name, required String profilePic});

  @override
  State<ProfileDetailPage> createState() => _ProfileDetailPageState();
}

class _ProfileDetailPageState extends State<ProfileDetailPage> {
  int selectedIndex = 1; // Default "Image"

  final List<String> images = [
    "https://picsum.photos/200/300",
    "https://picsum.photos/201/300",
    "https://picsum.photos/202/300",
    "https://picsum.photos/203/300",
    "https://picsum.photos/204/300",
    "https://picsum.photos/205/300",
    "https://picsum.photos/206/300",
    "https://picsum.photos/207/300",
  ];

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Ye line tumhe wapas ChatScreen me le jayegi
            Navigator.pop(context);
          },
        ),
        title: const Text("@mmldolg"),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Section
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile photo
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    "",
                    height: 70,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                // Details
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Alice ",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "Online",
                      style: TextStyle(color: Colors.green, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Phone number",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const Text(
                      "+375(29)9239003",
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),

          // Tabs
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildTabButton("Location", 0),
              buildTabButton("Image", 1),
              buildTabButton("Documents", 2),
              buildTabButton("Links", 3),
            ],
          ),
          const SizedBox(height: 12),

          // Content
          Expanded(
            child: selectedIndex == 1
                ? GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: images.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8),
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          images[index],
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                  )
                : Center(
                    child: Text(
                      selectedIndex == 0
                          ? "Locations"
                          : selectedIndex == 2
                              ? "Documents"
                              : "Links",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget buildTabButton(String text, int index) {
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blue),
        ),
        child: Text(
          text,
          style: TextStyle(
              color: isSelected ? Colors.white : Colors.blue,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
