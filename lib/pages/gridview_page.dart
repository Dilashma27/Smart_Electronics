
import 'package:material_ui/material_ui.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> productNames = [
      "iPhone 18 Pro",
      "Sony Headphone",
    ];

    List<String> productPrices = [
      "Rs. 245,000",
      "Rs. 85,000",
    ];

    List<String> productImages = [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_u9i4Y_SKEH8nPXU2eQcXrtQU4ewq2Fg7TGdrYXSWDQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjKMNQWvz_x7YNqhmcVB2UMY5_qvvAvFeF-P3OwJnnrg&s=10",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Flash Deals",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "See All",
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF1764C0),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        SizedBox(height: 5),

        Text(
          "Offers you don't want to miss",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),

        SizedBox(height: 15),

        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: productNames.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),

          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(12),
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
                        productImages[index],
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    productNames[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    productPrices[index],
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF1764C0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
