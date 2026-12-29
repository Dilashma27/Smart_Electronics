
import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/models/product_model.dart';

class CategoryPage extends StatefulWidget {
  final Function(ProductModel) onAddToCart;

  const CategoryPage({
    super.key,
    required this.onAddToCart,
  });
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String selectedBrand = 'All Brands';

  List<String> favorites = [];

  @override
  Widget build(BuildContext context) {
    final List<String> brands = [
      'All Brands',
      'Apple',
      'Samsung',
      'Google Pixel',
      'OnePlus',
    ];

    
final List<ProductModel> products = [
  ProductModel(
    name: 'iPhone 18 Pro 128GB Natural Titanium',
    brand: 'Apple',
    price: 'Rs. 245,000',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_u9i4Y_SKEH8nPXU2eQcXrtQU4ewq2Fg7TGdrYXSWDQ&s=10',
  ),

  ProductModel(
    name: 'Samsung Headphone',
    brand: 'Samsung',
    price: 'Rs. 85,000',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjKMNQWvz_x7YNqhmcVB2UMY5_qvvAvFeF-P3OwJnnrg&s=10',
  ),

  ProductModel(
    name: 'JBL Speaker',
    brand: 'JBL',
    price: 'Rs. 12,000',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNn8KFk20gEUQ-qC1WgMZrhp9eIJAcfoG7t78sZSnTZg&s',
  ),

  ProductModel(
    name: 'Air iPad',
    brand: 'Apple',
    price: 'Rs. 50,000',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUTI47rbT08KwT0sOPz9uC-YQdsWOdln94ts-51h0bUA&s=10',
  ),
];


  List<ProductModel> filteredProducts = products;

    if (selectedBrand != 'All Brands') {
      filteredProducts = products.where((product) {
        return product.brand == selectedBrand;
      }).toList();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SMART ELECTRONICS',
                style: TextStyle(
                  color: Color(0xFF2457A6),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'SmartPhones & Tablets',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: brands.map((brand) {
                    bool isSelected = selectedBrand == brand;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedBrand = brand;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF15283E)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.grey.shade200,
                          ),
                        ),
                        child: Text(
                          brand,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                  return Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //Favourite section 
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () {
                            setState(() {
                              if (favorites.contains(product.name)) {
                                favorites.remove(product.name);
                              } else {
                                favorites.add(product.name!);
                              }
                            });
                          },
                          icon: Icon(
                            favorites.contains(product.name)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: favorites.contains(product.name)
                                ? Colors.red
                                : Colors.grey,
                            size: 20,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Product image
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              product.image!,
                              width: double.infinity,

                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Product name
                        Text(
                          product.name!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Price and add button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                product.price!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFF2864E8),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                onPressed: () {
                                  widget.onAddToCart(product);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${product.name} Added to cart',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
