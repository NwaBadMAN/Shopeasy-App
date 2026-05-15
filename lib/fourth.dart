import 'package:flutter/material.dart';

class Fourth extends StatefulWidget {
  const Fourth({super.key});

  @override
  State<Fourth> createState() => _FourthState();
}

class _FourthState extends State<Fourth> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: EdgeInsets.only(top: 60, right: 25, left: 25),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    print("Clicked");
                  },
                  icon: Icon(Icons.chevron_left, size: 30, color: Colors.black),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    print("Clicked");
                  },
                  icon: Icon(
                    Icons.favorite_outline,
                    size: 30,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    print("Clicked");
                  },
                  icon: Icon(Icons.share, size: 30, color: Colors.black),
                ),
              ],
            ),
            SizedBox(height: 30),

            Image.asset("assets/images/10.WEBP", width: 250, height: 250),

            SizedBox(height: 30),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Wireless Headphones",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 30,
                      color: const Color.fromARGB(255, 255, 230, 4),
                    ),

                    Text(
                      "4.6 (128 reviews)",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      "\$59.99",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      "\$80.99",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      "40% off",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Text(
                      "Color:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(width: 5),
                    Text("Pink", style: TextStyle(fontSize: 20)),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            print("Pink selected");
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.pink,
                          ),
                        ),

                        SizedBox(width: 12),

                        GestureDetector(
                          onTap: () {
                            print("Black selected");
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.black,
                          ),
                        ),

                        SizedBox(width: 12),

                        GestureDetector(
                          onTap: () {
                            print("Blue selected");
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Quantity",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Minus button
                        IconButton(
                          onPressed: () {
                            setState(() {
                              if (quantity > 1) quantity--;
                            });
                          },
                          icon: const Icon(Icons.remove),
                        ),

                        /// Quantity text
                        Text(
                          "$quantity",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        /// Plus button
                        IconButton(
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Descriptions",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "Experience high quality sound with",
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      "noise cancellation and long battery life",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    print("Add Clicked");
                  },

                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: 150,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Color.fromARGB(255, 5, 5, 96),
                  ),
                  child: Text(
                    "Add to Cart",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
