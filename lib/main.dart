import 'package:flutter/material.dart';

void main() => runApp(const MonedasApp());

class MonedasApp extends StatelessWidget {
  const MonedasApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recuento de Monedas',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> monedas = [
    {'den': '5 CTS.', 'monedas': 220, 'cartuchos': 2, 'tragadas': 2, 'valor': 0.05},
    {'den': '20 CTS.', 'monedas': 150, 'cartuchos': 5, 'tragadas': 2, 'valor': 0.20},
    {'den': '50 CTS.', 'monedas': 155, 'cartuchos': 4, 'tragadas': 10, 'valor': 0.50},
    {'den': '2 €', 'monedas': 245, 'cartuchos': 4, 'tragadas': 10, 'valor': 2.00},
  ];

  final List<Map<String, dynamic>> cartuchos = [
    {'cantidad': 2.50, 'valor': 0.05, 'numMonedas': 50, 'cartuchos': 1},
    {'cantidad': 8.00, 'valor': 0.20, 'numMonedas': 40, 'cartuchos': 1},
    {'cantidad': 20.00, 'valor': 0.50, 'numMonedas': 40, 'cartuchos': 1},
    {'cantidad': 50.00, 'valor': 2.00, 'numMonedas': 25, 'cartuchos': 1},
  ];

  double get totalRecarga =>
      monedas.fold(0.0, (sum, it) => sum + (it['monedas'] * it['valor']));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuento de Monedas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Tabla principal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            DataTable(
              columns: const [
                DataColumn(label: Text('CAU')),
                DataColumn(label: Text('MONEDAS')),
                DataColumn(label: Text('CARTUCHOS')),
                DataColumn(label: Text('TRAGADAS')),
                DataColumn(label: Text('TOTAL €')),
              ],
              rows: monedas.map((m) {
                final total = m['monedas'] * m['valor'];
                return DataRow(cells: [
                  DataCell(Text(m['den'])),
                  DataCell(Text('${m['monedas']}')),
                  DataCell(Text('${m['cartuchos']}')),
                  DataCell(Text('${m['tragadas']}')),
                  DataCell(Text(total.toStringAsFixed(2) + ' €')),
                ]);
              }).toList(),
            ),
            const SizedBox(height: 8),
            Text('TOTAL RECARGA: ${totalRecarga.toStringAsFixed(2)} €',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(height: 32),
            const Text('Desglose de Cartuchos', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            DataTable(
              columns: const [
                DataColumn(label: Text('CANTIDAD')),
                DataColumn(label: Text('VALOR €')),
                DataColumn(label: Text('Nº MONEDAS')),
                DataColumn(label: Text('CARTUCHOS')),
              ],
              rows: cartuchos.map((c) {
                return DataRow(cells: [
                  DataCell(Text('${c['cantidad'].toStringAsFixed(2)} €')),
                  DataCell(Text('${c['valor'].toStringAsFixed(2)} €')),
                  DataCell(Text('${c['numMonedas']}')),
                  DataCell(Text('${c['cartuchos']}')),
                ]);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
