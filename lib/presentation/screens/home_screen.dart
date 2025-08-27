import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_telegram/presentation/screens/myprofile_screen.dart';
// import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> allChats = [
    {
      "name": "Alice",
      "message": "Hey there 👋",
      "time": "12:30",
      "unreadCount": 2,
      "profilePic": "assets/alice.jpg",
      "important": false,
    },
    {
      "name": "Bob",
      "message": "Where are you",
      "time": "11:15",
      "unreadCount": 1,
      "profilePic": "assets/bob.jpg",
      "important": false,
    },
    {
      "name": "Charlie",
      "message": "See you tomorrow!",
      "time": "11:00",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Mr Bean",
      "message": "Send me notes asap!",
      "time": "10:30",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Mark",
      "message": "Wanna meet?",
      "time": "9:45",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Cherry",
      "message": "Give my money back",
      "time": "9:30",
      "unreadCount": 10,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Benny",
      "message": "bye",
      "time": "8:30",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Zesh",
      "message": "Okay",
      "time": "7:00",
      "unreadCount": 1,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Liza",
      "message": "sounds great",
      "time": "Yesterday",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    {
      "name": "Brother",
      "message": " Me : Mom is calling you",
      "time": "Yesterday",
      "unreadCount": 0,
      "profilePic": "assets/charlie.jpg",
      "important": false,
    },
    
    
    // Add more chats if needed
  ];

  String selectedFilter = "All";

  List<Map<String, dynamic>> getFilteredChats() {
    switch (selectedFilter) {
      case "Important":
        return allChats.where((chat) => chat['important']).toList();
      case "Unread":
        return allChats.where((chat) => chat['unreadCount'] > 0).toList();
      case "Read":
        return allChats.where((chat) => chat['unreadCount'] == 0).toList();
      default:
        return allChats;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredChats = getFilteredChats();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Telegram" ,
         style: TextStyle(color: Colors.blueAccent),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
        ],
      ),
   drawer: Drawer(
      backgroundColor: Colors.white,
  child: ListView(
    padding: EdgeInsets.zero,
    children: [
      DrawerHeader(
        
        child: Stack(
          children: [
            // Back button (top-left)
            Positioned(
              top: 0,
              left: 0,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.blue),
                onPressed: () {
                  Navigator.pop(context); // drawer band karega
                },
              ),
            ),

           // Settings icon (top-right)
Positioned(
  top: 0,
  right: 0,
  child: IconButton(
    icon: const Icon(Icons.settings, color: Colors.blue),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MyProfileScreen(), // yaha tumhara screen ka naam
        ),
      );
    },
  ),
),


            // Profile image + name (center-left)
            Positioned(
              bottom: 0,
              left: 0,
              child:Row(
  children: [
    ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        "assets/images/banshica.jpg",
        width: 70,
        height: 70,
        fit: BoxFit.cover,
      ),
    ),
    const SizedBox(width: 16),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Banshica",
          style: TextStyle(
            
            color: Colors.blue,
            fontFamily: "Nunito",
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 5),
        Text(
          "Pandey",
          style: TextStyle(
            color: Colors.blue,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ],
)
            
            ),
          ],
        ),
      ),

            

      ListTile(
        leading: const Icon(Icons.contacts,color: Colors.blueAccent,),
        title: const Text("Contacts"),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.call, color: Colors.blueAccent),
        title: const Text("Calls"),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.save, color: Colors.blueAccent),
        title: const Text("Save messages"),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.group_add, color: Colors.blueAccent,),
        title: const Text("Invite Friends"),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.help_outline, color: Colors.blueAccent),
        title: const Text("Telegram FAQ"),
        onTap: () {},
      ),
    ],
  ),
),

      body: Column(
        children: [
          // Filter buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ["All", "Important", "Unread", "Read"]
                  .map((filter) => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              selectedFilter == filter ? Colors.blue : Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                        child: Text(
                          filter,
                          style: TextStyle(
                            color:Colors.black,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),

          // Scrollable chat list
          Expanded(
            child: filteredChats.isEmpty
                ? const Center(child: Text("No chats"))
                : ListView.builder(
                    itemCount: filteredChats.length,
                    itemBuilder: (context, index) {
                      final chat = filteredChats[index];
                      return Slidable(
                        key: ValueKey(chat['name']),
                        startActionPane: ActionPane(
                          motion: const StretchMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) {
                                setState(() {
                                  chat['unreadCount'] = chat['unreadCount'] > 0 ? 0 : 1;
                                });
                              },
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              icon: Icons.done_all,
                              
                            ),
                            SlidableAction(
                              onPressed: (context) {
                                setState(() {
                                  chat['important'] = !chat['important'];
                                  if (chat['important']) selectedFilter = "Important";
                                });
                              },
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              icon: Icons.star,
                            
                            ),
                            SlidableAction(
                              onPressed: (context) {
                                setState(() {
                                  allChats.remove(chat);
                                });
                              },
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              icon: Icons.delete,
                            ),
                          ],
                        ),
                        child: ListTile(
  leading: CircleAvatar(
    backgroundImage: AssetImage(chat['profilePic']),
  ),
  title: Text(chat['name']),
  subtitle: Text(chat['message']),
  trailing: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      // Time (top right)
      Text(
        chat['time'],
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      const SizedBox(height: 4),

      // Row for unread + star
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (chat['unreadCount'] > 0)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                chat['unreadCount'].toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          // Icon(
          //   chat['important'] ? Icons.star : Icons.star_border,
          //   color: Colors.blue,
          // ),
        ],
      ),
    ],
  ),
  onTap: () {
    Navigator.pushNamed(
      context,
      '/chat',
      arguments: {'name': chat['name'], 'profilePic': chat['profilePic']},
    );
  },
                        ),
);

                    },
                  ),
          ),
        ],
      ),
    );
  }
}
