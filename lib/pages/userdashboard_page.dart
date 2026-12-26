
import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/gridview_page.dart';

class UserdashboardPage extends StatefulWidget {
  const UserdashboardPage({super.key});

  @override
  State<UserdashboardPage> createState() => _UserdashboardPageState();
}

class _UserdashboardPageState extends State<UserdashboardPage> {
  int selectedIndex = 0;

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget categoryItem(IconData icon, String name) {
    return Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Color(0xFFEAF1FA),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Color(0xFF1764C0),
            size: 26,
          ),
        ),
        SizedBox(height: 8),
        Text(name, style: TextStyle(fontSize: 10)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Welcome Section
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "SMART ELECTRONICS",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Hi Dilashma",
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "What smart devices are you looking for today?",
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Color(0xFFEAF1FA),
                      child: Icon(Icons.person, color: Colors.blue),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Search Bar
                Container(
                  height: 45,
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F6F8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search iPhone 15 Pro, M3 MacBook",
                            hintStyle: TextStyle(fontSize: 12),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      Icon(Icons.mic_none, color: Colors.grey),
                      SizedBox(width: 10),
                      Icon(Icons.tune, color: Color(0xFF1764C0)),
                    ],
                  ),
                ),

                SizedBox(height: 25),

                // Categories Heading
                Text(
                  "Shop by Category",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 15),

                // Categories Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    categoryItem(Icons.smartphone, "Phones"),
                    categoryItem(Icons.laptop, "Laptops"),
                    categoryItem(Icons.home_outlined, "Smart Home"),
                    categoryItem(Icons.headphones, "Audio"),
                    categoryItem(Icons.watch, "Wearables"),
                  ],
                ),

                SizedBox(height: 30),

                // Flash Deals and Product Grid
                GridViewPage(),
              ],
            ),
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: changePage,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
