import 'package:flutter/material.dart';

import '../conexao/end_points.dart';
import 'book_model.dart';

class BookUI extends StatefulWidget {
  const BookUI({super.key, required this.title, required this.selectedBookId});

  final String title;
  final String selectedBookId;

  @override
  State<BookUI> createState() => _BookUI();
}

class _BookUI extends State<BookUI> {
  Future<BookModel>? selectedBook;

  @override
  void initState() {
    super.initState();
    isConnected().then((internet) {
      if (internet) {
        setState(() {
          selectedBook = getBookData(widget.selectedBookId);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: selectedBook == null
            ? loadingView(context)
            : FutureBuilder<BookModel>(
                future: selectedBook,
                builder:
                    (BuildContext context, AsyncSnapshot<BookModel> snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.waiting:
                    case ConnectionState.active:
                      return loadingView(context);
                    case ConnectionState.done:
                      if (snapshot.hasError) {
                        print(snapshot.stackTrace);
                        return noDataView("Erro: ${snapshot.error}");
                      }
                      if (snapshot.hasData && snapshot.data!.id != null) {
                        return ListView(
                          children: [
                            Card(
                              child: Column(
                                children: [
                                  ListTile(
                                    title: Text(
                                      snapshot.data!.volumeInfo?.title != null
                                          ? "Título: ${snapshot.data!.volumeInfo!.title!}"
                                          : "Sem título",
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                      textAlign: TextAlign.justify,
                                    ),
                                    subtitle: Text(
                                      (snapshot.data!.id != null
                                              ? "ID: ${snapshot.data!.id!}\n"
                                              : "") +
                                          (snapshot.data!.volumeInfo?.authors !=
                                                  null
                                              ? "Autores: ${snapshot.data!.volumeInfo!.authors.toString()}\n"
                                              : "") +
                                          (snapshot.data!.volumeInfo
                                                      ?.publisher !=
                                                  null
                                              ? "Editora: ${snapshot.data!.volumeInfo!.publisher}\n"
                                              : "") +
                                          (snapshot.data!.volumeInfo
                                                      ?.publishedDate !=
                                                  null
                                              ? "Data de publicação: ${snapshot.data!.volumeInfo!.publishedDate!}\n"
                                              : "") +
                                          (snapshot.data!.volumeInfo
                                                      ?.description !=
                                                  null
                                              ? "Descrição: ${snapshot.data!.volumeInfo!.description!}"
                                              : ""),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600),
                                      textAlign: TextAlign.justify,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  snapshot.data!.volumeInfo?.imageLinks
                                              ?.thumbnail !=
                                          null
                                      ? Image.network(
                                          snapshot.data!.volumeInfo!.imageLinks!
                                              .thumbnail!
                                              .replaceFirst(
                                                  'http://', 'https://'),
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Image.asset(
                                                "assets/null.png");
                                          },
                                        )
                                      : Image.asset("assets/null.png"),
                                  const SizedBox(height: 15),
                                ],
                              ),
                            ),
                          ],
                        );
                      } else {
                        return noDataView("Nenhum dado encontrado");
                      }
                    case ConnectionState.none:
                      return loadingView(context);
                  }
                }),
      ),
    );
  }
}
