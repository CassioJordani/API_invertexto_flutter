import 'package:api_alunos/services/validator_service.dart';
import 'package:flutter/material.dart';

class ValidatorPage extends StatefulWidget {
  final bool isCnpj;
  const ValidatorPage({super.key, this.isCnpj = false});

  @override
  State<ValidatorPage> createState() => _ValidatorPageState();
}

class _ValidatorPageState extends State<ValidatorPage> {
  final TextEditingController controller = TextEditingController();
  String result = "";

  Future<void> validate() async {
    final value = controller.text;
    bool isValid;

    if (widget.isCnpj) {
      isValid = await ValidatorService.validateCNPJ(value);
    } else {
      isValid = await ValidatorService.validateCPF(value);
    }

    setState(() {
      final tipo = widget.isCnpj ? "CNPJ" : "CPF";
      result = isValid ? "$tipo Válido" : "$tipo Inválido";
    });
  }

  @override
  Widget build(BuildContext context) {
    String title = widget.isCnpj ? "Consultar CNPJ" : "Consultar CPF";
    String label = widget.isCnpj ? "Digite o CNPJ" : "Digite o CPF";

    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          title,
          style: TextStyle(color: Colors.grey[100]),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                   Icon(
                    widget.isCnpj ? Icons.business : Icons.verified, 
                    size: 60, 
                    color: Colors.blueAccent
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: label,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: validate,
                    label: const Text("Verificar situação", style: TextStyle(color: Colors.white)),
                    icon: const Icon(Icons.check, color: Colors.white),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    result,
                    style: const TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}