import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.delivery_dining),
            label: 'Deliver',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.orange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Delivering to",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          "Al Satwa, 81A Street",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Hi hepa!",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage("assets/Ellipse 26.png"),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Text("Services:", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                serviceBox("Food", "Up to 50%", "assets/food.png"),
                serviceBox("Health", "20 mins", "assets/health.png"),
                serviceBox("Groceries", "15 min", "assets/groceries.png"),
              ],
            ),

            SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.discount, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Got a code?\nAdd your code and save on your order",
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Text("Shortcuts:", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 20),
            // SingleChildScrollView(
            //  scrollDirection: Axis.horizontal,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                shortcutIconBox(Icons.history, "Past\norders"),
                shortcutIconBox(Icons.local_offer, "Super\nSaver"),
                shortcutIconBox(Icons.star, "Must-tries"),
                shortcutIconBox(Icons.volunteer_activism, "Give Back"),
                shortcutIconBox(Icons.shopping_bag, "Best Sellers"),
              ],
            ),

            SizedBox(height: 40),

            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.red[100],
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage("assets/made.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 50),

            Text(
              "Popular restaurants nearby",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 25),
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  restaurantBox("Allo Beirut", "32 mins", "assets/allo.png"),
                  restaurantBox("Laffah", "39 mins", "assets/laffah.png"),
                  restaurantBox("Al Rabah", "44 mins", "assets/falafil.png"),
                  restaurantBox("Barbar", "34 mins", "assets/barbar.png"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget serviceBox(String title, String time, String imagePath) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.purple[50],
          child: Image.asset(
            imagePath,
            width: 30,
            height: 30,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 5),
        Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
        Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget shortcutIconBox(IconData icon, String label) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(12),
          child: Icon(icon, size: 30, color: Colors.deepPurple),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget restaurantBox(String name, String time, String imagePath) {
    return Container(
      width: 100,
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          CircleAvatar(radius: 25, backgroundImage: AssetImage(imagePath)),
          SizedBox(height: 20),
          Text(
            name,
            style: TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
          Text(time, style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}
