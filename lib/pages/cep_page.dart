import 'package:api_alunos/services/cep_service.dart';
import 'package:flutter/material.dart';

class CepPage extends StatefulWidget {
  const CepPage({super.key});

  @override
  State<CepPage> createState() => _CepPageState();
}

class _CepPageState extends State<CepPage> {
  final TextEditingController controller = TextEditingController();
  Map<String, dynamic>? result;
  bool isLoading = false;

  void searchCep() async {
    setState(() => isLoading = true);
    final data = await CepService.fetchCep(controller.text);
    setState(() {
      result = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(title: const Text("Consulta de CEP")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            //Caixa de texto para o CEP
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: "Digite o CEP (ex: 85035180)",
              ),
            ),
            const SizedBox(height: 30),
            //Botão de consulta do CEP
            ElevatedButton(
              onPressed: searchCep,
              child: const Text("Consultar CEP"),
            ),
            const SizedBox(height: 20),
            //mostrar o resultado e o indicador de carregamento
            if (isLoading) const CircularProgressIndicator(color: Colors.white),
            //se o resultado for diferente de nulo, mostrar os dados do endereço em forma de card
            if (result != null)
              Card(
                child: ListTile(
                  title: Text("${result!['street']} - CEP: ${result!['cep']}"),
                  subtitle: Text(
                    "${result!['neighborhood']} - ${result!['city']}/${result!['state']}",
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
