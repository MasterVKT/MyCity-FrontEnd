import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune_state.dart';

class CommuneBootstrapPage extends StatefulWidget {
  const CommuneBootstrapPage({super.key});

  @override
  State<CommuneBootstrapPage> createState() => _CommuneBootstrapPageState();
}

class _CommuneBootstrapPageState extends State<CommuneBootstrapPage> {
  bool _isRouting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeAndRoute();
    });
  }

  Future<void> _initializeAndRoute() async {
    if (_isRouting || !mounted) {
      return;
    }

    _isRouting = true;

    final communeState = context.read<CommuneState>();
    await communeState.initialize();

    if (!mounted) {
      return;
    }

    if (communeState.hasSelection) {
      Navigator.pushReplacementNamed(context, '/');
    } else {
      Navigator.pushReplacementNamed(context, '/commune/select');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
