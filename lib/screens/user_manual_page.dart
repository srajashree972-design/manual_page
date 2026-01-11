import 'package:flutter/material.dart';

class UserManualPage extends StatefulWidget {
  const UserManualPage({super.key});

  @override
  State<UserManualPage> createState() => _UserManualPageState();
}

class _UserManualPageState extends State<UserManualPage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final licenseController = TextEditingController();
  final rsaController = TextEditingController();

  String vehicleType = "Car";
  bool emergencyMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          "Login / User Manual",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.blue),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// PROFILE ICON (INTERACTIVE)
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile icon tapped")),
                );
              },
              child: CircleAvatar(
                radius: 45,
                backgroundColor: Colors.blue.shade100,
                child: const Icon(
                  Icons.person,
                  size: 45,
                  color: Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 8),
            const Text(
              "User Profile",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 20),

            buildCard(
              title: "User Details",
              children: [
                inputField(
                  "User Name",
                  Icons.person_outline,
                  nameController,
                ),
                inputField(
                  "User Age",
                  Icons.cake_outlined,
                  ageController,
                  isNumber: true,
                ),
              ],
            ),

            buildCard(
              title: "Vehicle Details",
              children: [
                DropdownButtonFormField(
                  value: vehicleType,
                  decoration: inputDecoration(
                    "Vehicle Type",
                    Icons.directions_car,
                  ),
                  items: const [
                    DropdownMenuItem(value: "Car", child: Text("Car")),
                    DropdownMenuItem(value: "Bike", child: Text("Bike")),
                    DropdownMenuItem(value: "Truck", child: Text("Truck")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      vehicleType = value!;
                    });
                  },
                ),
                const SizedBox(height: 12),
                inputField(
                  "Vehicle License",
                  Icons.confirmation_number_outlined,
                  licenseController,
                ),
              ],
            ),

            buildCard(
              title: "RSA Details",
              children: [
                inputField(
                  "RSA Provider",
                  Icons.support_agent,
                  rsaController,
                ),
              ],
            ),

            buildCard(
              title: "Mode Settings",
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      emergencyMode
                          ? "Emergency Mode ON"
                          : "Emergency Mode OFF",
                      style: TextStyle(
                        color: emergencyMode
                            ? Colors.red
                            : Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Switch(
                      value: emergencyMode,
                      activeColor: Colors.red,
                      onChanged: (value) {
                        setState(() {
                          emergencyMode = value;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SAVE BUTTON (INTERACTIVE)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("User Manual Saved Successfully"),
                    ),
                  );
                },
                child: const Text(
                  "Save Details",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  } 

  /// CARD
  Widget buildCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  /// INPUT FIELD
  Widget inputField(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        decoration: inputDecoration(label, icon),
      ),
    );
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blue),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}