import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart' show Contact, FlutterContacts;

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<Contact>? _contacts;
  bool _permissionDenied = false;

  @override
  void initState() {
    super.initState();
    _fetchContacts();
  }

  Future _fetchContacts() async {
    if (!await FlutterContacts.requestPermission(readonly: true)) {
      setState(() => _permissionDenied = true);
    } else {
      final contacts = await FlutterContacts.getContacts();
      setState(() => _contacts = contacts);
    }
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
      debugShowCheckedModeBanner: false, home: Scaffold(body: _body()));

  Widget _body() {
    if (_permissionDenied) {
      return const Center(child: Text('Permission denied'));
    }
    if (_contacts == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Container(
      color: const Color.fromARGB(255, 42, 45, 52),
      child: ListView.builder(
          itemCount: _contacts!.length,
          itemBuilder: (context, i) => ListTile(
              title: Text(
                '${_contacts![i].displayName} ',
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () async {
                final fullContact =
                    await FlutterContacts.getContact(_contacts![i].id);
                // ignore: use_build_context_synchronously
                await Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => ContactPage(fullContact!)));
              })),
    );
  }
}

class ContactPage extends StatelessWidget {
  final Contact contact;
  const ContactPage(this.contact, {super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text(contact.displayName)),
      body: Column(children: [
        Center(
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: const Color.fromARGB(255, 36, 52, 60)),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            color: const Color.fromARGB(255, 98, 128, 152),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'First name: ${contact.name.first}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('Last name: ${contact.name.last}',
                                  style: const TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                  'Phone number: ${contact.phones.isNotEmpty ? contact.phones.first.number : '(none)'}',
                                  style: const TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                  'Email address: ${contact.emails.isNotEmpty ? contact.emails.first.address : '(none)'}',
                                  style: const TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ]));
}
