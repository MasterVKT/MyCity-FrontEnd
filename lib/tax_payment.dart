import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TaxPaymentPage extends StatefulWidget {
  const TaxPaymentPage({Key? key}) : super(key: key);

  @override
  _TaxPaymentPageState createState() => _TaxPaymentPageState();
}

class _TaxPaymentPageState extends State<TaxPaymentPage> {
  List<Tax> _taxesToPay = [];
  List<TaxPayment> _paymentHistory = [];

  @override
  void initState() {
    super.initState();
    _loadTaxes();
    _loadPaymentHistory();
  }

  void _loadTaxes() {
    // Simuler le chargement des taxes depuis une API
    setState(() {
      _taxesToPay = [
        Tax(
          id: '1',
          name: 'Impôt libératoire',
          amount: 25000,
          dueDate: DateTime(2024, 12, 31),
        ),
        Tax(
          id: '2',
          name: 'OTVP',
          amount: 15000,
          dueDate: DateTime(2024, 6, 30),
        ),
        Tax(
          id: '3',
          name: 'Taxe d\'hygiène',
          amount: 5000,
          dueDate: DateTime(2024, 9, 30),
        ),
        Tax(
          id: '4',
          name: 'Taxe d\'environnement',
          amount: 10000,
          dueDate: DateTime(2024, 3, 31),
        ),
      ];
    });
  }

  void _loadPaymentHistory() {
    // Simuler le chargement de l'historique des paiements depuis une API
    setState(() {
      _paymentHistory = [
        TaxPayment(
          taxName: 'Impôt libératoire',
          amount: 25000,
          paymentDate: DateTime(2023, 12, 15),
          renewalDate: DateTime(2024, 12, 31),
        ),
        TaxPayment(
          taxName: 'OTVP',
          amount: 15000,
          paymentDate: DateTime(2023, 6, 10),
          renewalDate: DateTime(2024, 6, 30),
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Paiement de taxes'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Taxes à payer'),
              Tab(text: 'Historique'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTaxesToPayList(),
            _buildPaymentHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildTaxesToPayList() {
    return _taxesToPay.isEmpty
        ? const Center(child: Text('Aucune taxe à payer actuellement'))
        : ListView.builder(
            itemCount: _taxesToPay.length,
            itemBuilder: (context, index) {
              final tax = _taxesToPay[index];
              return Card(
                surfaceTintColor: Color.fromARGB(179, 217, 217, 217),
                elevation: 4,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tax.name,
                        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'À payer avant le: ${DateFormat('dd/MM/yyyy').format(tax.dueDate)}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            NumberFormat.currency(symbol: 'FCFA ', decimalDigits: 0)
                                .format(tax.amount),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _showPaymentDialog(tax),
                            child: const Text('Payer'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }

  Widget _buildPaymentHistory() {
    return _paymentHistory.isEmpty
        ? const Center(child: Text('Aucun historique de paiement'))
        : ListView.builder(
            itemCount: _paymentHistory.length,
            itemBuilder: (context, index) {
              final payment = _paymentHistory[index];
              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(
                    payment.taxName,
                    
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payé le: ${DateFormat('dd/MM/yyyy').format(payment.paymentDate)}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      Text(
                        'Prochain paiement: ${DateFormat('dd/MM/yyyy').format(payment.renewalDate)}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  trailing: Text(
                    NumberFormat.currency(symbol: 'FCFA ', decimalDigits: 0)
                        .format(payment.amount),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            },
          );
  }

   void _showPaymentDialog(Tax tax) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Payer ${tax.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Montant: ${NumberFormat.currency(symbol: 'FCFA ', decimalDigits: 0).format(tax.amount)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const Text('Choisissez votre méthode de paiement :'),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Annuler'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton.icon(
              icon: Image.asset("assets/images/OM.png", height: 24,),
              label: const Text('Orange Money'),
              onPressed: () {
                Navigator.of(context).pop();
                _showPinDialog(tax, 'orange_money');
              },
            ),
            ElevatedButton.icon(
              icon: Image.asset("assets/images/Momo.png", height: 24,),
              label: const Text('Mobile Money'),
              onPressed: () {
                Navigator.of(context).pop();
                _showPinDialog(tax, 'mobile_money');
              },
            ),
          ],
        );
      },
    );
  }
  void _showPinDialog(Tax tax, String paymentMethod) {
    String pin = '';
    bool isIncorrect = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Entrez votre code PIN'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    onChanged: (value) {
                      pin = value;
                      if (isIncorrect) {
                        setState(() => isIncorrect = false);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Code PIN à 4 chiffres',
                      errorText: isIncorrect ? 'Code PIN incorrect' : null,
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  child: const Text('Annuler'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                ElevatedButton(
                  child: const Text('Valider'),
                  onPressed: () {
                    if (pin == '0123') {
                      Navigator.of(context).pop();
                      _handlePayment(tax, paymentMethod);
                    } else {
                      setState(() => isIncorrect = true);
                    }
                  },
                ),
              ],
            );
          }
        );
      },
    );
  }

  void _handlePayment(Tax tax, String paymentMethod) async {
    // Simuler une requête à l'API Flutterwave
    try {
      final response = await http.post(
        Uri.parse('https://api.flutterwave.com/v3/payments'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer FLWSECK_TEST-44557771760119a29af726c38348c080-X',
        },
        body: jsonEncode({
          'tx_ref': 'tax_payment_${DateTime.now().millisecondsSinceEpoch}',
          'amount': tax.amount.toString(), // Convert amount to string
          'currency': 'XAF',
          'payment_options': paymentMethod, // Use 'payment_options'
          'customer': {
            'email': 'user@example.com',
            'phonenumber': '0123456789',
            'name': 'John Doe',
          },
          'customizations': {
            'title': 'Paiement de ${tax.name}',
            'description': 'Paiement de taxe municipale',
            'logo': 'https://www.flutterwave.com/images/logo-colored.svg', // Optional logo
          },
          'redirect_url': 'https://your_redirect_url_here', // Where to redirect after payment
        }),
      );

      if (response.statusCode == 200) { // Check for 201 Created status
        final responseData = jsonDecode(response.body);
        
        // Check if the 'status' in the response is 'success'
        if (responseData['status'] == 'success') {
          // Payment successful
          _showSuccessDialog(tax);
          _updateTaxLists(tax);
        } else {
          // Payment failed, handle the error
          _showFailureDialog('Le paiement a échoué. Veuillez réessayer.');
        }
      } else {
        // API request failed
        _showFailureDialog('Erreur de communication avec le serveur de paiement.');
      }
    } catch (error) {
      print(error);
      _showFailureDialog('Une erreur est survenue. Veuillez réessayer plus tard.');
    }
  }

  void _updateTaxLists(Tax paidTax) {
    setState(() {
      // Retirer la taxe payée de la liste des taxes à payer
      _taxesToPay.removeWhere((tax) => tax.id == paidTax.id);

      // Ajouter le paiement à l'historique
      _paymentHistory.add(TaxPayment(
        taxName: paidTax.name,
        amount: paidTax.amount,
        paymentDate: DateTime.now(),
        renewalDate: DateTime(DateTime.now().year + 1),
      ));

      // Trier l'historique par date de paiement (le plus récent en premier)
      _paymentHistory.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
    });
  }

  void _showSuccessDialog(Tax tax) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Paiement réussi'),
          content: Text(
            'Votre paiement de ${NumberFormat.currency(symbol: 'FCFA ', decimalDigits: 0).format(tax.amount)} pour ${tax.name} a été effectué avec succès.',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showFailureDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Échec du paiement'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

class Tax {
  final String id;
  final String name;
  final double amount;
  final DateTime dueDate;

  Tax({
    required this.id,
    required this.name,
    required this.amount,
    required this.dueDate,
  });
}

class TaxPayment {
  final String taxName;
  final double amount;
  final DateTime paymentDate;
  final DateTime renewalDate;

  TaxPayment({
    required this.taxName,
    required this.amount,
    required this.paymentDate,
    required this.renewalDate,
  });
}