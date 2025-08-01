import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_polls/controllers/auth_controller.dart';

class PoolsList extends StatefulWidget {
  const PoolsList({super.key});

  @override
  State<PoolsList> createState() => _PoolsListState();
}

class _PoolsListState extends State<PoolsList> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: FloatingActionButton(
        onPressed: context.read<AuthController>().signOut,
        child: const Text('Sair'),
      ),
    );
  }
}
