import 'package:flutter/material.dart';
import '/log/log_model.dart';
import '/log/log_list_model.dart';
import '../conexao/end_points.dart';

class LogUI extends StatefulWidget {
  const LogUI({super.key, required this.title});

  final String title;

  @override
  State<LogUI> createState() => _LogUI();
}

class _LogUI extends State<LogUI> {
  Future<LogListModel>? logListFuture;

  GlobalKey<RefreshIndicatorState> refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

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
      body: logListFuture == null
          ? const Center(child: Text("Carregando..."))
          : RefreshIndicator(
              key: refreshIndicatorKey,
              onRefresh: refreshData,
              child: FutureBuilder<LogListModel>(
                  future: logListFuture,
                  builder: (BuildContext context, AsyncSnapshot snapshot) {
                    print("LogUI FutureBuilder state: ${snapshot.connectionState}, hasData: ${snapshot.hasData}, hasError: ${snapshot.hasError}");
                    
                    switch (snapshot.connectionState) {
                      case ConnectionState.waiting:
                      case ConnectionState.active:
                        return loadingView(context);
                      case ConnectionState.done:
                        if (snapshot.hasError) {
                          print("Error in LogUI: ${snapshot.error}");
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                                const SizedBox(height: 16),
                                const Text(
                                  "Erro ao carregar logs",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "${snapshot.error}",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 14),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  "Verifique se o servidor PHP está rodando em\nhttp://192.168.0.112:80/tests/apiflutter/",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          );
                        }
                        if (snapshot.hasData) {
                          if (snapshot.data!.logList != null &&
                              snapshot.data!.logList!.length > 0) {
                            return ListView.builder(
                                itemCount: snapshot.data!.logList!.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: generateColum(
                                        snapshot.data!.logList![index]),
                                  );
                                });
                          } else {
                            return noDataView("Nenhum log encontrado");
                          }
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

  @override
  void initState() {
    super.initState();
    isConnected().then((internet) {
      if (internet) {
        setState(() {
          logListFuture = getLogListData();
        });
      }
    });
  }

  Future<void> refreshData() async {
    final internet = await isConnected();
    if (internet) {
      setState(() {
        logListFuture = getLogListData();
      });
    }
  }

  Widget generateColum(LogModel item) => Card(
        child: ListTile(
          title: Text(
            (item.dataHora != null ? "${item.dataHora!}: " : "") +
                (item.acao != null ? item.acao! : ""),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
              (item.idLivro != null ? "idLivro: ${item.idLivro!}\n" : "") +
                  (item.titulo != null ? "título: ${item.titulo!}" : ""),
              style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      );
}
