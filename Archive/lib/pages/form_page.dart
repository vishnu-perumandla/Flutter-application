import 'package:flutter/material.dart';
import '../widgets/roll_number_banner.dart';

class FormPage extends StatefulWidget {
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  String result = "";

  void submit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        result = "Hello ${nameController.text}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RollNumberBanner(),

            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Enter Name",
                prefixIcon: const Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Name cannot be empty";
                }
                if (value.length < 3) {
                  return "Minimum 3 characters required";
                }
                return null;
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: submit,
              child: const Text("Submit"),
            ),

            const SizedBox(height: 10),

            Text(result),
          ],
        ),
      ),
    );
  }
}