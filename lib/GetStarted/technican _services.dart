import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/login_screen.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TechnicianServicesPage extends StatefulWidget {
  final String technicianId;
  final String type;
  final String phone;
  final double lat;
  final double lon;
  const TechnicianServicesPage({
    super.key,
    required this.technicianId,
    required this.type,
    required this.phone,
    required this.lat,
    required this.lon,
  });

  @override
  State<TechnicianServicesPage> createState() => _TechnicianServicesPageState();
}

class _TechnicianServicesPageState extends State<TechnicianServicesPage> {
  final Map<String, bool> _selected = {
    "Tire Change": false,
    "Oil & Fluid Refill": false,
    "Fuel Delivery": false,
    "On-Site Mechanic": false,
    "Battery Jump Start": false,
    "Winch Service": false,
  };

  bool _otherSelected = false;
  final TextEditingController _otherController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Services")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Choose what you can do:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                ..._selected.keys.map(
                  (service) => CheckboxListTile(
                    title: Text(service),
                    value: _selected[service],
                    onChanged: (v) {
                      setState(() => _selected[service] = v!);
                    },
                  ),
                ),

                CheckboxListTile(
                  title: const Text("Others"),
                  value: _otherSelected,
                  onChanged: (v) {
                    setState(() => _otherSelected = v!);
                  },
                ),

                if (_otherSelected)
                  TextField(
                    controller: _otherController,
                    decoration: const InputDecoration(
                      hintText: "Write other services...",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        setState(() {
                          _selected[value.trim()] =
                              true; // يضاف كخدمة جديدة + متعلّم عليها
                        });
                        _otherController.clear(); // يمسح الكتابة
                      }
                    },
                  ),

                SizedBox(height: 20),

                CustomButton(
                  text: Text(
                    "Confirm",
                    style: AppTextStyles.mtext_1lg(context, color: n500),
                  ),
                  onTap: () {
                    _saveServices();
                    savelat_lon();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            LoginScreen(type: widget.type, phone: widget.phone),
                      ),
                    );
                  },
                  color: p500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveServices() async {
    List<String> finalList = _selected.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    if (_otherSelected && _otherController.text.isNotEmpty) {
      finalList.add(_otherController.text);
    }

    await FirebaseFirestore.instance
        .collection("technicians")
        .doc(widget.technicianId)
        .update({"services": finalList});
  }

  Future<void> savelat_lon() async {
    await FirebaseFirestore.instance
        .collection("technicians")
        .doc(widget.technicianId)
        .update({
          "position": {"lat": widget.lat, "lon": widget.lon},
        });
  }
}
