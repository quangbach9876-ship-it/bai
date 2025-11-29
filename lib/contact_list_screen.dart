import 'package:flutter/material.dart';

class ContactsListScreen extends StatelessWidget {
  const ContactsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = List.generate(
      30,
          (index) => Contact(
        name: 'Contact ${index + 1}',
        phone: '0123 456 7${index.toString().padLeft(2, '0')}',
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts List'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(
                contact.name.substring(0, 1),
              ),
            ),
            title: Text(contact.name),
            subtitle: Text(contact.phone),
          );
        },
      ),
    );
  }
}

class Contact {
  final String name;
  final String phone;

  Contact({
    required this.name,
    required this.phone,
  });
}
