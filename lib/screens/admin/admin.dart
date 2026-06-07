import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:food_delivry_app/header/header.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // Function to delete a product after confirmation
  void _deleteProduct(BuildContext context, String docId, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Product"),
        content: Text("Are you sure you want to delete '$name'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('foods')
                  .doc(docId)
                  .delete();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Product deleted successfully")),
              );
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // Unified form function for both Adding and Editing products
  void _openProductForm({String? docId, Map<String, dynamic>? currentData}) {
    final nameController = TextEditingController(text: currentData?['name'] ?? '');
    final priceController = TextEditingController(text: currentData?['price'] ?? '');
    final rateController = TextEditingController(text: currentData?['rate'] ?? '4.5');
    final imageController = TextEditingController(text: currentData?['image'] ?? 'assets/images/img1.PNG');
    String? selectedCategory = currentData?['category'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  docId == null ? "Add New Product" : "Edit Product",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xffFF6B00)),
           
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Product Name", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price (e.g., \$25 or 25 LYD)", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: rateController,
                  decoration: const InputDecoration(labelText: "Rating", border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: imageController,
                  decoration: const InputDecoration(labelText: "Image URL or Asset Path", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                
                // Dynamically fetch categories for the admin selection
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance.collection('categories').snapshots(),
                  builder: (context, catSnapshot) {
                    if (!catSnapshot.hasData) return const LinearProgressIndicator();
                    
                    List<DropdownMenuItem<String>> catItems = catSnapshot.data!.docs.map((doc) {
                      return DropdownMenuItem<String>(
                        value: doc['name'].toString(),
                        child: Text(doc['name'].toString()),
                      );
                    }).toList();

                    return DropdownButtonFormField<String>(
                      value: selectedCategory,
                      hint: const Text("Select Category"),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                      items: catItems,
                      onChanged: (value) {
                        selectedCategory = value;
                      },
                    );
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFF6B00),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    if (nameController.text.isEmpty || priceController.text.isEmpty || selectedCategory == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please fill all required fields")),
                      );
                      return;
                    }

                    final productData = {
                      "name": nameController.text.trim(),
                      "price": priceController.text.trim(),
                      "rate": rateController.text.trim(),
                      "image": imageController.text.trim(),
                      "category": selectedCategory,
                    };

                    if (docId == null) {
                      // Add new product
                      await FirebaseFirestore.instance.collection('foods').add(productData);
                    } else {
                      // Update existing product
                      await FirebaseFirestore.instance.collection('foods').doc(docId).update(productData);
                    }

                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(docId == null ? "Product added successfully" : "Product updated successfully")),
                    );
                  },
                  child: Text(docId == null ? "Add" : "Save Changes", style: const TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper widget to load image either from Network or Local Assets
  Widget _buildProductImage(String imagePath) {
    if (imagePath.startsWith('http') || imagePath.startsWith('https')) {
      return Image.network(
        imagePath,
        width: 85,
        height: 85,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 40, color: Colors.grey),
      );
    } else {
      return Image.asset(
        imagePath,
        width: 85,
        height: 85,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 40, color: Colors.grey),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FAFC),
      appBar: Header.headerBar(
        context,
        text:"Product Management",
        textColor: Colors.white,
        backColor: Color(0xffFF6B00),
        showCart:false,
        backArrow: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color.fromARGB(255, 235, 144, 102)),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.trim().toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search for a product...",
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  prefixIcon: Icon(Icons.search, color: Colors.grey.shade400),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // REMOVED: Filters Bar row completely to make the screen cleaner

          // Products List Stream from Firestore
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('foods').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xffFF6B00)));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No products added yet."));
                }

                // Client-side filtering based on search query
                var docs = snapshot.data!.docs.where((doc) {
                  String name = (doc['name'] ?? "").toString().toLowerCase();
                  return name.contains(_searchQuery);
                }).toList();

                if (docs.isEmpty) {
                  return const Center(child: Text("No search results found."));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    var doc = docs[index];
                    String docId = doc.id;
                    var itemData = doc.data() as Map<String, dynamic>;

                    String name = itemData["name"] ?? "No Name";
                    String category = itemData["category"] ?? "Uncategorized";
                    String price = itemData["price"] ?? "\$0.0";
                    String image = itemData["image"] ?? "";

                    return Container(
               
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.05),
                            spreadRadius: 1,
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border.all(color: Colors.grey.shade100),
                      ),
                      child: Row(
                        children: [
                          // 1. Product Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _buildProductImage(image),
                          ),
                          const SizedBox(width: 14),

                          // 2. Product Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  category,
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  price,
                                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xffFF6B00)),
                                ),
                                const SizedBox(height: 6),
                                // Active Badge
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffE8F8F0),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    "Active",
                                    style: TextStyle(color: Color(0xff27AE60), fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // 3. Action Buttons (Vertical Alignment)
                          Row(
                            children: [
                              // Edit Button
                              _buildActionButton(
                                icon: Icons.edit_outlined,
                                label: "Edit",
                                iconColor: const Color(0xffFF6B00),
                                bgColor: const Color(0xffFFF3EB),
                                onTap: () => _openProductForm(docId: docId, currentData: itemData),
                              ),
                              const SizedBox(width: 12),
                              // Delete Button
                              _buildActionButton(
                                icon: Icons.delete_outline,
                                label: "Delete",
                                iconColor: Colors.red,
                                bgColor: const Color(0xffFFECEC),
                                onTap: () => _deleteProduct(context, docId, name),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      // This is now the main entry point to add items
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffFF6B00),
        onPressed: () => _openProductForm(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  // Edit/Delete Action Buttons Helper
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color iconColor,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}