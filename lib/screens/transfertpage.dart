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

class transfertpage extends StatefulWidget {
  const transfertpage({super.key});

  @override
  State<transfertpage> createState() => _transfertpageState();
}

enum RequestState {
  ongoing,
  success,
  error,
}

class _transfertpageState extends State<transfertpage> {
  RequestState? _requestState;
  String _requestCode = "";
  String _responseCode = "";
  String _responseMessage = "";

  Future<void> sendUssdRequest() async {
    setState(() {
      _requestState = RequestState.ongoing;
    });
    try {
      String responseMessage;
      await Permission.phone.request();
      if (!await Permission.phone.isGranted) {
        throw Exception("permission missing");
      }

      SimData simData = await SimDataPlugin.getSimData();
      responseMessage = await UssdService.makeRequest(
          simData.cards.first.subscriptionId, _requestCode);
      setState(() {
        _requestState = RequestState.success;
        _responseMessage = responseMessage;
      });
    } on PlatformException catch (e) {
      setState(() {
        _requestState = RequestState.error;
        _responseCode = e is PlatformException ? e.code : "";
        _responseMessage = e.message ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text("hello")),
      body: Column(children: [
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color.fromARGB(255, 78, 89, 97),
                            Color.fromARGB(255, 79, 85, 118),
                            Color.fromARGB(255, 113, 87, 145)
                          ]),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color:
                                    const Color.fromARGB(255, 127, 148, 241)),
                            child: const Icon(Icons.credit_card),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(7),
                                    bottomRight: Radius.circular(7)),
                              ),
                              child: const Center(
                                child: Text("3000",
                                    style: TextStyle(
                                        fontSize: 40, color: Colors.white)),
                              ),
                            ),
                          ),
                        )
                      ],
                    )),
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Transfère d'argent",
            style: TextStyle(fontSize: 40, color: Colors.white),
          ),
        ),
        Center(
            child: ToggleButtons(
          isSelected: _selections,
          children: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Tmoney",
                  style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Flooz",
                  style: TextStyle(fontSize: 20, color: Colors.white)),
            )
          ],
          onPressed: (int index) {
            setState(() {
              _selections[index] = !_selections[index];
              if (index == 0) {
                _selections[1] = false;
              } else {
                _selections[0] = false;
              }
            });
          },
        )),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: TextField(
              controller: numero,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: "Numéro",
                  hintText: "Numéro de téléphone",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: TextField(
              controller: montant,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: "Montant",
                  hintText: "Montant de la transaction",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: TextField(
              controller: code,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: "Code",
                  hintText: "Code",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
              onChanged: (newValue) {
                setState(() {
                  _requestCode = newValue;
                });
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: MaterialStateColor.resolveWith(
                            (states) => Colors.blue)),
                    onPressed: _requestState == RequestState.ongoing
                        ? null
                        : () {
                            String mont = montant.text;
                            String num = numero.text;
                            _requestCode = _requestCode + num + mont;
                            sendUssdRequest();
                          },
                    child: const Text(
                      "Transférer",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: MaterialStateColor.resolveWith(
                            (states) => Colors.blue)),
                    onPressed: () {},
                    child: const Text(
                      "Annuler",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const SizedBox(height: 20),
              if (_requestState == RequestState.ongoing)
                const Row(
                  children: <Widget>[
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(),
                    ),
                    SizedBox(width: 24),
                    Text('Ongoing request...'),
                  ],
                ),
              if (_requestState == RequestState.success) ...[
                const Text('Last request was successful.'),
                const SizedBox(height: 10),
                const Text('Response was:'),
                Text(
                  _responseMessage,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
              if (_requestState == RequestState.error) ...[
                const Text('Last request was not successful'),
                const SizedBox(height: 10),
                const Text('Error code was:'),
                Text(
                  _responseCode,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text('Error message was:'),
                Text(
                  _responseMessage,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ]
            ],
          ),
        ),
      ]));
}
