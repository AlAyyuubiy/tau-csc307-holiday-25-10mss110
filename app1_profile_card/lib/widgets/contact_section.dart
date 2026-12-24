import 'package:flutter/material.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.email),
            title: Text('Email'),
            subtitle: Text('asafa.ayuba.2623@st.tau.edu.ng'),
          ),
          ListTile(
            leading: Icon(Icons.phone),
            title: Text('Phone'),
            subtitle: Text('08134523508'),
          ),
          ListTile(
            leading: Icon(Icons.code),
            title: Text('GitHub'),
            subtitle: Text('AlAyyuubiy'),
          ),
        ],
      ),
    );
  }
}