import 'package:flutter/material.dart';
import 'contact_model.dart';

class ContactApp extends StatelessWidget {
  ContactApp({super.key});

  final List<ContactModel> contacts = [
    ContactModel(name: 'Nour Ahmed', phone: '0100 000 0001'),
    ContactModel(name: 'Sara Mohamed', phone: '0100 000 0002'),
    ContactModel(name: 'Mariam Hassan', phone: '0100 000 0003'),
    ContactModel(name: 'Laila Omar', phone: '0100 000 0004'),
    ContactModel(name: 'Farah Youssef', phone: '0100 000 0005'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Contact App')),
        body: ListView.separated(
          itemCount: contacts.length,
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(child: Text(contacts[index].name[0])),
              title: Text(contacts[index].name),
              subtitle: Text(contacts[index].phone),
              trailing: const Icon(Icons.phone),
            );
          },
        ),
      ),
    );
  }
}