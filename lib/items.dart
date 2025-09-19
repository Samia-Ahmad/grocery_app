import 'package:flutter/material.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  String selectedPage = "All";
  final Color primary_color = Color.fromRGBO(35, 130, 170, 1);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 42,
                decoration: BoxDecoration(
                  //color: Colors.white60,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 18),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color.fromRGBO(35, 130, 170, 1),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  //filled: true,
                  //fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Color.fromRGBO(35, 130, 170, 1),
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CategoryButton(
                  label: 'All',
                  selectedPage: "All",
                  onPressed: () {},
                  activeColor: primary_color,
                ),
                CategoryButton(label: 'Spicy', selectedPage: "All", onPressed: () {}, activeColor: primary_color),
                CategoryButton(label: 'Frits', selectedPage: "All", onPressed: () {}, activeColor: primary_color),
                CategoryButton(label: 'Sweet', selectedPage: "All", onPressed: () {}, activeColor: primary_color),
                CategoryButton(label: 'Kitchen', selectedPage: "All", onPressed: () {}, activeColor: primary_color),
                CategoryButton(label: 'vegetabels', selectedPage: "All", onPressed: () {}, activeColor: primary_color),
                CategoryButton(label: 'Spicy', selectedPage: "All", onPressed: () {}, activeColor: primary_color),


              ],
            ),
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6),
                width: MediaQuery.of(context).size.width,
                child: Text(
                  'You are online now',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
                decoration: BoxDecoration(color: Color.fromRGBO(7, 193, 70, 1)),
              ),
            ],
          ),
          SizedBox(height: 22),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 18,
                  childAspectRatio: 0.78,
                ),
                children: [
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/nutella.png',
                    price_before: '630da',
                    price_after: '480da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/biscuit.png',
                    price_before: '195da',
                    price_after: '110da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/cornflix.png',
                    price_before: '630da',
                    price_after: '315da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/yogurt.png',
                    price_before: '140da',
                    price_after: '100da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/milk.png',
                    price_before: '300da',
                    price_after: '250da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/chocolate.png',
                    price_before: '220da',
                    price_after: '360da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/nutella.png',
                    price_before: '630da',
                    price_after: '480da',
                  ),
                  itemCustomWidget(
                    primary_color: primary_color,
                    image_path: 'assets/images/png/nutella.png',
                    price_before: '630da',
                    price_after: '480da',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryButton extends StatelessWidget {
  final String label;
  final String selectedPage;
  final VoidCallback onPressed;
  final Color activeColor;

  const CategoryButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.activeColor,
     required this.selectedPage,
  });

  @override
  Widget build(BuildContext context) {

    final bool isSelected = selectedPage == label;

    return TextButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isSelected ? activeColor : Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 3,
              width: label.length * 10, // underline length based on text
              color: activeColor,
            ),
        ],
      ),
    );
  }
}

class itemCustomWidget extends StatelessWidget {
  const itemCustomWidget({
    super.key,
    required this.primary_color,
    required this.image_path,
    required this.price_before,
    required this.price_after,
  });

  final Color primary_color;
  final String image_path;
  final String price_before;
  final String price_after;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width * 0.45,
          //height: MediaQuery.of(context).size.height * 0.29,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 12),
                width: 100,
                height: 105,
                child: Image.asset(image_path, fit: BoxFit.contain),
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  price_after,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    price_before,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Colors.grey,
                    ),
                  ),
                  Text(
                    ' 52% off',
                    style: TextStyle(
                      color: primary_color,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              Text('Bell Pepper Nutella karmen lopu...', style: TextStyle()),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 42,
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(16)),
            color: primary_color.withAlpha(30),
          ),
          child: Text(
            '52%\noff',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: primary_color,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Positioned(
          right: 22,
          top: 8,
          child: Icon(Icons.camera_alt_outlined, color: Colors.grey[400]),
        ),
        Positioned(
          top: 96,
          right: 28,
          child: CircleAvatar(
            backgroundColor: primary_color,
            child: Icon(Icons.add, color: Colors.white, size: 30),
          ),
        ),
      ],
    );
  }
}
