import 'package:api_alunos/pages/person_page.dart'; //página de buscar pessoa
import 'package:api_alunos/pages/validator_page.dart'; //validar CPF e CNPJ
import 'package:flutter/material.dart';
import 'package:api_alunos/pages/cep_page.dart'; //página de consulta de CEP
import 'package:api_alunos/pages/ip_page.dart'; //página de buscar localização com IP

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //titulo e estilo da appbar
      backgroundColor: const Color.fromARGB(255, 124, 165, 212),
      appBar: AppBar(
        title: Text(
          "App Invertexto",
          style: TextStyle(color: const Color.fromARGB(255, 42, 111, 190)),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      //body da página
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Bem-vindo!",
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Escolha uma opção abaixo",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            SizedBox(height: 40),
            //botão para direcionar a rota de validar CPF
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ValidatorPage()),
                );
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: const Color.fromARGB(255, 128, 162, 255),
                      size: 40,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        "Validar CPF",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 128, 158, 255),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                  ],
                ),
              ),
            ),
            //botão para ir para página de validar CNPJ
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ValidatorPage(isCnpj: true),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.business, // Ícone de empresa para CNPJ
                      color: Color.fromARGB(255, 128, 162, 255),
                      size: 40,
                    ),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Text(
                        "Validar CNPJ",
                        style: TextStyle(
                          color: Color.fromARGB(255, 128, 158, 255),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blueAccent,
                    ),
                  ],
                ),
              ),
            ),
            //botão para ir para a página de gerar pessoa
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PersonPage()),
                );
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: const Color.fromARGB(255, 128, 162, 255),
                      size: 40,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        "Gerar Pessoa",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 128, 158, 255),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                  ],
                ),
              ),
            ),
            //botão da página de consulta de CEP
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CepPage()),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.map,
                      color: Color.fromARGB(255, 128, 162, 255),
                      size: 40,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        "Consultar CEP",
                        style: TextStyle(
                          color: Color.fromARGB(255, 128, 158, 255),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                  ],
                ),
              ),
            ),
            //botão página API de localizar por IP
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const IpPage()),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.language,
                      color: Color.fromARGB(255, 128, 162, 255),
                      size: 40,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        "Localizar IP",
                        style: TextStyle(
                          color: Color.fromARGB(255, 128, 158, 255),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
