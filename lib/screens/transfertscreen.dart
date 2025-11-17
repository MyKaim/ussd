import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sim_data/sim_data.dart';
import 'package:ussd_service/ussd_service.dart';

List<bool> _selections = List.generate(2, (_) => false);
TextEditingController numero = TextEditingController();
TextEditingController montant = TextEditingController();
TextEditingController code = TextEditingController();

// ignore: camel_case_types
class transfertScreen extends StatefulWidget {
  const transfertScreen({super.key});

  @override
  State<transfertScreen> createState() => _transfertScreenState();
}

class TransfertPage extends StatefulWidget {
  const TransfertPage({super.key});

  @override
  State<transfertScreen> createState() => _transfertScreenState();
}

enum RequestState {
  ongoing,
  success,
  error,
}

class _transfertScreenState extends State<transfertScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            
          ],
        ),
      ),
    );
  }
}

