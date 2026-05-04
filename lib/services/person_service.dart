import 'dart:convert';

import 'package:http/http.dart' as http;
class PersonService {
  static const String token = "25980|x90QIB5FkL5iUlWjwCFC5HC2owIwqk3b";

static Future<Map<String, dynamic>?> generatePerson() async{
  try{
    final response = await http.get(
      Uri.parse(
        //foi colocado o email no get da API que não estava mostrando
        "https://api.invertexto.com/v1/faker?token=$token&fields=name,cpf,email&locale=pt_BR"
        ),
      );
      if(response.statusCode == 200){
        return jsonDecode(response.body);
      }else{
      throw Exception("Erro ao gerar pessoa");
      }
    }catch(e){
      print("Erro PERSON API: $e");
      return null;
    }
  }
}
