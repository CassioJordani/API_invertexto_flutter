import 'package:api_alunos/services/geoip_service.dart';
import 'package:flutter/material.dart';

class IpPage extends StatefulWidget {
  const IpPage({super.key});

  @override
  State<IpPage> createState() => _IpPageState();
}

class _IpPageState extends State<IpPage> {
  final TextEditingController controller = TextEditingController();
  Map<String, dynamic>? result;
  bool isLoading = false;

  void searchIp() async {
    setState(() => isLoading = true);
    final data = await GeoIpService.fetchIp(controller.text);
    setState(() {
      result = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(title: const Text("Localizador de IP")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: "Digite o IP (ex: 200.33.152.248)",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: searchIp, child: const Text("Localizar")),
            const SizedBox(height: 20),
            if (isLoading) const CircularProgressIndicator(color: Colors.white),
            if (result != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Cidade: ${result!['city']}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text("Estado: ${result!['state']}"),
                    Text("Sigla estado: ${result!['state_code']}"),
                    Text("País: ${result!['country']}"),
                    Text("Fuso: ${result!['time_zone']}"),
                    Text("Continente: ${result!['continent']}"),
                    Text("Sigla do País: ${result!['country_code']}"),
                    Text("Latitude: ${result!['latitude']}"),
                    Text("Longitude: ${result!['longitude']}"),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
