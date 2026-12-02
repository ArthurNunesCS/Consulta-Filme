import 'dart:convert';
import 'dart:io';
import '../models/filme.dart';

class OmdbServices {

  final String apiKey = 'd4ef1d3e';

  Future<List<Filme>> buscarfilmes(String nomeFilme) async {

    List<Filme> listaFilmes = [];

    final urlBusca = 'http://www.omdbapi.com/?s=$nomeFilme&apikey=$apiKey';

    final client = HttpClient();
    final responseBusca = await (await client.getUrl(Uri.parse(urlBusca))).close();

    final dadosBusca = jsonDecode(await utf8.decoder.bind(responseBusca).join());

    if (dadosBusca['Search'] != null) {

      for (var item in dadosBusca['Search']) {

        final imdbID = item['imdbID'];
        final urlDetalhes = 'http://www.omdbapi.com/?i=$imdbID&plot=short&apikey=$apiKey';
        final responseDetalhes = await (await client.getUrl(Uri.parse(urlDetalhes))).close();
        final dadosDetalhes = json.decode(await utf8.decoder.bind(responseDetalhes).join());
        final filme = Filme.fromJson(dadosDetalhes);
        listaFilmes.add(filme);
      }
    }

    return listaFilmes;
  }
}

