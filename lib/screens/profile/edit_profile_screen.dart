import 'package:flutter/material.dart';

import '../../core/utils/helper.dart';
import '../../core/widgets/custom_button.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const TextField(
            controller: null,
            decoration: InputDecoration(
              labelText: 'Full name',
              prefixIcon: Icon(Icons.person_outline),
              hintText: 'Ayush Chaubey',
            ),
          ),
          const SizedBox(height: 14),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Phone',
              prefixIcon: Icon(Icons.phone_outlined),
              hintText: '+91 98765 43210',
            ),
          ),
          const SizedBox(height: 20),
          CustomButton(
            text: 'Save Changes',
            onPressed: () => Helper.showMessage(context, 'Profile updated'),
          ),
        ],
      ),
    );
  }
}
