import 'package:flutter/material.dart';

class CalculadoraWidget extends StatefulWidget {
  const CalculadoraWidget({super.key});

  @override
  State<CalculadoraWidget> createState() => _CalculadoraWidgetState();
}

class _CalculadoraWidgetState extends State<CalculadoraWidget> {
  final distanciaController = TextEditingController();
  final precioController = TextEditingController();
  final consumoController = TextEditingController();
  final velocidadController = TextEditingController();

  double? costo;
  double? tiempo;

  void calcular() {
    final distancia = double.tryParse(distanciaController.text);
    final precio = double.tryParse(precioController.text);
    final consumo = double.tryParse(consumoController.text);
    final velocidad = double.tryParse(velocidadController.text);

    if (distancia == null ||
        precio == null ||
        consumo == null ||
        velocidad == null ||
        distancia <= 0 ||
        precio <= 0 ||
        consumo <= 0 ||
        velocidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingrese valores válidos')),
      );
      return;
    }

    setState(() {
      costo = (distancia / consumo) * precio;
      tiempo = distancia / velocidad;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Viaje')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: distanciaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Distancia (km)'),
            ),
            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Precio (R\$/L)'),
            ),
            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Consumo (km/L)'),
            ),
            TextField(
              controller: velocidadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Velocidad (km/h)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 20),
            if (costo != null)
              Text('Costo: R\$ ${costo!.toStringAsFixed(2)}'),
            if (tiempo != null)
              Text('Tiempo: ${tiempo!.toStringAsFixed(2)} h'),
          ],
        ),
      ),
    );
  }
}