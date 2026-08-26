import 'package:flutter/material.dart';

void main() {
  runApp(const CookpadApp());
}

class CookpadApp extends StatelessWidget {
  const CookpadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CookpadPage(),
    );
  }
}

class CookpadPage extends StatelessWidget {
  const CookpadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

             
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [

                    // LOGO
                    Container(
                      width: 55,
                      height: 55,
                      decoration: const BoxDecoration(
                        color: Colors.pink,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.restaurant,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),

                    const SizedBox(width: 10),

                    // NAMA COOKPAD
                    const Text(
                      "cookpad",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff4b1111),
                      ),
                    ),

                    const Spacer(),

                    // PROFILE
                    const CircleAvatar(
                      radius: 23,
                      backgroundColor: Colors.grey,
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 15),

                    // NOTIFIKASI
                    const Icon(
                      Icons.notifications_none,
                      size: 32,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Container(
                  height: 55,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Ketik menu....",

                      hintStyle: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),

                      prefixIcon: const Icon(
                        Icons.search,
                        size: 30,
                        color: Colors.grey,
                      ),

                      border: InputBorder.none,

                      contentPadding:
                          const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                height: 180,

                margin: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xfffff5dc),
                  borderRadius: BorderRadius.circular(5),
                ),

                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    const Text(
                      "ANEKA SNACK",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffad7821),
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "10-16 Agustus 2026",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "CookpadApron2026 #AnekaSnack",
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xff527044),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Container(
                          width: 80,
                          height: 50,
                          color: Colors.orangeAccent,
                          child: const Icon(
                            Icons.restaurant,
                            size: 35,
                          ),
                        ),

                        const SizedBox(width: 5),

                        Container(
                          width: 80,
                          height: 50,
                          color: Colors.yellow,
                          child: const Icon(
                            Icons.fastfood,
                            size: 35,
                          ),
                        ),

                        const SizedBox(width: 5),

                        Container(
                          width: 80,
                          height: 50,
                          color: Colors.grey,
                          child: const Icon(
                            Icons.cake,
                            size: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

             
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    const Text(
                      "Pencarian Populer",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Text(
                      "Diperbarui 04.30",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

           
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,

                  shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  children: [

                    // CHURROS
                    snackCard(
                      "Churros",
                      "assets/churros.png",
                    ),

                    // DONAT
                    snackCard(
                      "Donat",
                      "assets/donat.png",
                    ),

                    // PIZZA
                    snackCard(
                      "Pizza",
                      "assets/pizza.png",
                    ),

                    // BROWNIES
                    snackCard(
                      "Brownies",
                      "assets/brownis.png",
                    ),

                    // CAKE MATCHA
                    snackCard(
                      "Cake Matcha",
                      "assets/cake.png",
                    ),

                    // PUDDING
                    snackCard(
                      "Pudding",
                      "assets/pudding.png",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }


  static Widget snackCard(
    String nama,
    String foto,
  ) {
    return Container(
      height: 180,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),

      clipBehavior: Clip.antiAlias,

      child: Column(
        children: [

          // FOTO
          Expanded(
            child: Image.asset(
              foto,
              width: double.infinity,
              fit: BoxFit.cover,

             
              errorBuilder:
                  (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),

            color: Colors.white,

            child: Text(
              nama,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}