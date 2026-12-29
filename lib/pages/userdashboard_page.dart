import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/models/product_model.dart';
import 'package:smart_electronics/pages/cart_page.dart';
import 'package:smart_electronics/pages/category_page.dart';
import 'package:smart_electronics/pages/gridview_page.dart';
import 'package:smart_electronics/pages/login_page.dart';

class UserdashboardPage extends StatefulWidget {
  const UserdashboardPage({super.key});

  @override
  State<UserdashboardPage> createState() => _UserdashboardPageState();
}

class _UserdashboardPageState extends State<UserdashboardPage> {
  int selectedIndex = 0;

  final ScrollController _recommendedController = ScrollController();

  List<ProductModel> cartItems = [];

  void addToCart(ProductModel product) {
    setState(() {
      cartItems.add(product);
    });
  }

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void scrollRecommended(double position) {
    if (_recommendedController.hasClients) {
      double nextPosition = _recommendedController.offset + position;

      if (nextPosition < 0) {
        nextPosition = 0;
      }

      if (nextPosition > _recommendedController.position.maxScrollExtent) {
        nextPosition = _recommendedController.position.maxScrollExtent;
      }

      _recommendedController.animateTo(
        nextPosition,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _recommendedController.dispose();
    super.dispose();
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
          child: Icon(icon, color: Color(0xFF1764C0)),
        ),
        SizedBox(height: 8),
        Text(name, style: TextStyle(fontSize: 10)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    List<ProductModel> products = [
      ProductModel(
        name: 'Samsung Headphone',
        brand: 'Samsung',
        price: 'Rs. 85,000',
        image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjKMNQWvz_x7YNqhmcVB2UMY5_qvvAvFeF-P3OwJnnrg&s=10',
      ),
      ProductModel(
        name: 'iPad Air',
        brand: 'Apple',
        price: 'Rs. 50,000',
        image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUTI47rbT08KwT0sOPz9uC-YQdsWOdln94ts-51h0bUA&s=10',
      ),
      ProductModel(
        name: 'JBL Speaker',
        brand: 'Samsung',
        price: 'Rs. 12,500',
        image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNn8KFk20gEUQ-qC1WgMZrhp9eIJAcfoG7t78sZSnTZg&s',
      ),
      ProductModel(
        name: 'iPhone 18 Pro',
        brand: 'Apple',
        price: 'Rs. 245,000',
        image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_u9i4Y_SKEH8nPXU2eQcXrtQU4ewq2Fg7TGdrYXSWDQ&s=10',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: switch (selectedIndex) {
        // Home Page
        0 => SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(18, 12, 18, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                        icon: Icon(Icons.arrow_back, size: 18),
                        color: Color(0xFF1764C0),
                       
                      ),

                      Text(
                        "SMART ELECTRONICS",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1764C0),
                        ),
                      ),

                      Spacer(),

                      ClipOval(
                        child: Image.asset(
                          'assets/images/img1.jpg',
                          width: 42,
                          height: 42,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  Text(
                    "Hi Dilashma",
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "What smart devices are you looking for today?",
                    style: TextStyle(fontSize: 12),
                  ),

                  SizedBox(height: 20),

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

                  Text(
                    "Shop by Category",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 15),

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

                  SizedBox(height: 25),

                  GridViewPage(),

                  SizedBox(height: 25),

                  Text(
                    "Recommended for You",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 12),

                  SizedBox(
                    height: 190,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Product List
                        ListView.builder(
                          controller: _recommendedController,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          itemCount: products.length,

                          itemBuilder: (context, index) {
                            final product = products[index];
                            return Container(
                              width: 145,
                              margin: EdgeInsets.only(right: 12),
                              padding: EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Color(0xFFEAF1FA)),
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.network(
                                        product.image,
                                        width: double.infinity,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 8),

                                  Text(
                                    product.name,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 5),

                                  Text(
                                    product.price,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        Positioned(
                          left: 0,
                          child: IconButton(
                            onPressed: () {
                              scrollRecommended(-160);
                            },
                            icon: Icon(
                              Icons.arrow_back_ios,
                              size: 16,
                              color: Color(0xFF1764C0),
                            ),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),

                        Positioned(
                          right: 0,
                          child: IconButton(
                            onPressed: () {
                              scrollRecommended(160);
                            },
                            icon: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Color(0xFF1764C0),
                            ),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        1 => CategoryPage(onAddToCart: addToCart),
        2 => CartPage(cartItems: cartItems),
        _ => Center(child: Text("Page coming soon")),
      },

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: changePage,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF1764C0),
        unselectedItemColor: Colors.black,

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
