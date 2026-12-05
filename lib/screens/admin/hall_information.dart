import 'package:flutter/material.dart';
import 'package:venue_nexses/core/utilies/theme.dart';

class HallInformationScreen extends StatefulWidget {
const HallInformationScreen({super.key});

  @override
  State<HallInformationScreen> createState() => _HallInformationScreenState();
}

class _HallInformationScreenState extends State<HallInformationScreen> {
  List<Map<String, String>> halls = [];

  // Open Add Hall Dialog
  Future<void> openAddHallDialog() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AddHallDialog(),
    );

    if (result != null) {
      setState(() {
        halls.add(result);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: Column(
        children: [
          HallInformationHeader(
          onAddHall: openAddHallDialog,

          ),
          Expanded(
            child: HallTable(halls: halls),
          ),

          // Hall profile section will come here
        ],
      ),
    );
  }
}

// Extracted widget in the SAME file
class HallInformationHeader extends StatelessWidget {
    final VoidCallback onAddHall;

  const HallInformationHeader({super.key,required this.onAddHall});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 22,
      ),
      child: Container(
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.white,
        ),
        child: Row(
          children: [
            Expanded(
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SETUP",
                    style: TextStyle(
                      fontSize: 9,
                      color: Color(0xFF651C32),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Hall Information",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF292929),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Keep the information your customers and AI assistant use up to date.",
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8B8585),
                    ),
                  ),
                ],
              ),
            ),
        
            const SizedBox(width: 15),
        
            ElevatedButton.icon(
             onPressed: onAddHall,
              icon: const Icon(Icons.add, size: 15),
              label: const Text("Add Hall"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF651C32),
                foregroundColor: Colors.white,
                fixedSize: const Size(145, 42),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddHallDialog extends StatelessWidget {
 AddHallDialog({super.key});
   final hallNameController = TextEditingController();
   final capacityController = TextEditingController();
   final minimumController = TextEditingController();
   final priceController = TextEditingController();
   final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 650,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: const Color(0xFFFAF7F2),
          borderRadius: BorderRadius.circular(18),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add New Hall",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF651C32),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Enter your marriage hall details below.",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              const Text("Hall Name"),
              const SizedBox(height: 8),
              TextField(
                controller: hallNameController,
                decoration: InputDecoration(
                  hintText: "Enter hall name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
             const SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text("Hall Capacity"),
                const SizedBox(height: 8),
                TextField(
                  controller: capacityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                    hintText: "Enter maximum guests",
                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

              const SizedBox(width: 20),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Minimum Hall Capacity"),
                    const SizedBox(height: 8),
                    TextField(
                      controller: minimumController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter minimum guests",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

              const SizedBox(height: 18),

              const Text("Default Per Head Price"),
              const SizedBox(height: 8),

              TextField(
                controller:priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter price per guest (PKR)",
                  prefixText: "Rs. ",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              const Text("Hall Description"),
              const SizedBox(height: 8),
              TextField(
                controller: descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Write hall description",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Color(0xFF651C32)),
                    ),
                  ),

                  const SizedBox(width: 12),

                   ElevatedButton(
                    onPressed: () {
                      if (hallNameController.text.trim().isEmpty ||
                          capacityController.text.trim().isEmpty ||
                          minimumController.text.trim().isEmpty ||
                          priceController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please fill all required fields"),
                          ),
                        );
                        return;
                      }

                      Navigator.pop(
                        context,
                        {
                          "name": hallNameController.text.trim(),
                          "capacity": capacityController.text.trim(),
                          "minimum": minimumController.text.trim(),
                          "price": priceController.text.trim(),
                          "description": descriptionController.text.trim(),
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF651C32),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 14,
                      ),
                    ),
                    child: const Text("Save Hall"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class HallTable extends StatelessWidget {
  final List<Map<String, String>> halls;

  const HallTable({
    super.key,
    required this.halls,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE8DDE0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hall Details",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF651C32),
            ),
          ),

          const SizedBox(height: 20),

          if (halls.isEmpty)
            const Expanded(
              child: Center(
                child: Text(
                  "No halls added yet.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(
                      const Color(0xFF651C32),
                    ),
                    headingTextStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    dataTextStyle: const TextStyle(
                      color: Color(0xFF292929),
                      fontSize: 13,
                    ),
                    columns: const [
                      DataColumn(label: Text("Hall Name")),
                      DataColumn(label: Text("Max Capacity")),
                      DataColumn(label: Text("Minimum Capacity")),
                      DataColumn(label: Text("Per Head Price")),
                      DataColumn(label: Text("Description")),
                    ],
                    rows: halls.map((hall) {
                      return DataRow(
                        cells: [
                          DataCell(Text(hall["name"] ?? "")),
                          DataCell(Text(hall["capacity"] ?? "")),
                          DataCell(Text(hall["minimum"] ?? "")),
                          DataCell(Text("Rs. ${hall["price"] ?? ""}")),
                          DataCell(
                            SizedBox(
                              width: 200,
                              child: Text(
                                hall["description"] ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

