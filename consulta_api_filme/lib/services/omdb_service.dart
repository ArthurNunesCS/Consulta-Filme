import 'dart:convert';
import 'dart:io';
import '../models/filme.dart';

class OmdbServices {

  final String apiKey = 'd4ef1d3e';

  Future<List<Filme>> buscarfilmes(String nomeFilme) async {
    List<Filme> listaFilmes = [];

    final uri = Uri.https(
      'www.omdbapi.com',
      '/',
      {'apikey': apiKey, 's': nomeFilme},
    );

    final client = HttpClient();
    try {
      final request = await client.getUrl(uri);
      final response = await request.close();

      if (response.statusCode == HttpStatus.ok) {
        final body = await response.transform(utf8.decoder).join();
        final data = jsonDecode(body) as Map<String, dynamic>;
        final search = data['Search'] as List<dynamic>?;

        if (search != null) {
          for (final item in search) {
            final filme = item as Map<String, dynamic>;
            listaFilmes.add(Filme.fromJson(filme));
          }
        }
      }
    } finally {
      client.close();
    }

    return listaFilmes;
  }
}

