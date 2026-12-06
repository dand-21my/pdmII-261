import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/produto.dart';

class ProdutoService {
  Future<List<Produto>> buscarProdutos() async {
    final uri = Uri.https(
      'fakestoreapi.com',
      "/products/category/women's clothing",
    );

    try {
      final resposta = await http.get(uri).timeout(const Duration(seconds: 10));

      if (resposta.statusCode != 200) {
        throw Exception('Servidor respondeu com erro ${resposta.statusCode}');
      }

      final List<dynamic> lista = jsonDecode(resposta.body);
      return lista.map((e) => Produto.fromJson(e)).toList();
    } on SocketException {
      throw Exception('Sem conexão com a internet.');
    } on TimeoutException {
      throw Exception('A requisição demorou demais. Tente de novo.');
    } on FormatException {
      throw Exception('Resposta inválida do servidor.');
    }
  }
}
