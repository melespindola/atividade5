import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do Minimalist',


      // identidade visual OK
      theme: ThemeData(
        useMaterial3: true,

        // esquema de cores OK
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF00BFA5),
          brightness: Brightness.light,
        ),

        appBarTheme: const AppBarTheme(
          centerTitle: false,
           elevation: 0,
            backgroundColor: Color(0xFF00BFA5),
            foregroundColor: Colors.white,
          
          titleTextStyle: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
          ),
        ),
      ),

      home: const TarefaScreen(),
    );
  }
}

// POO - Programação Orientada a Objetos
class Tarefa {
  final String id;
  String titulo;
  bool concluida;

  Tarefa({required this.id, required this.titulo, this.concluida = false});
}

class TarefaScreen extends StatefulWidget {
  const TarefaScreen({super.key});

  @override
  State<TarefaScreen> createState() => _TarefaScreen();
}

class _TarefaScreen extends State<TarefaScreen> {
  final List<Tarefa> _tarefas = [
    Tarefa(id: '1', titulo: 'Comprar pão, leite e ovo'),
    Tarefa(id: '2', titulo: 'Responder e-mails do trabalho', concluida: true),
    Tarefa(id: '3', titulo: 'Acadêmia às 18h'),
  ];

  final TextEditingController _controller = TextEditingController();

  // ============================================================
  // método: abre um painel por cima da tela principal
  // ============================================================
  void _abrirBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
             mainAxisSize: MainAxisSize.min,
             crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Center(
                child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              Text(
                'Nova tarefa',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2D2D),
                ),
              ),

              SizedBox(height: 16),

              TextField(
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'O que precisa ser feito?',
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFF00BFA5),
                    width: 2,
                  ),
                  ),
                ),
                onSubmitted: (_) => _adicionarTarefa(),
              ),

               SizedBox(height: 16),

              ElevatedButton(
                onPressed: _adicionarTarefa,
                style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00BFA5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                 'Adiconar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // método: adiciona a tarefa na lista
  // ============================================================
  void _adicionarTarefa() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;

    setState(() {
      _tarefas.add(
        Tarefa(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          titulo: texto,
        ),
      );
    });
   _controller.clear();
    Navigator.pop(context);
  }

  // ============================================================
  // método: alterna o status da tarefa pelo ID
  // ============================================================
  void _alternarStatus(String id) {
    setState(() {
      final tarefa = _tarefas.firstWhere((t) => t.id == id);
      tarefa.concluida = !tarefa.concluida;
    });
  }

  // ============================================================
  // método: deleta a tarefa pelo ID
  // ============================================================
  void _deletarTarefa(String id) {
    final index = _tarefas.indexWhere((t) => t.id == id);
    final tarefaRemovida = _tarefas[index];

    setState(() {
     _tarefas.removeAt(index);
    });
  }

  // ============================================================
  // Widget build — estrutura visual da página
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      

      appBar: AppBar(
        title: const Text('2Do MinimaList'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_tarefas.where((t) => !t.concluida).length} pendentes',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 80, top: 12),
        itemCount: _tarefas.length,
        itemBuilder: (context, index) {
          final tarefa = _tarefas[index];
          return Dismissible(
            key: Key(tarefa.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _deletarTarefa(tarefa.id),

            child: Card(
              child: GestureDetector(
                onLongPress: () {},

                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                  ),

                  leading: Checkbox(
                    value: tarefa.concluida,
                    activeColor: const Color(0xFF00BFA5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (_) => _alternarStatus(tarefa.id),
                  ),

                  title: Text(
                    tarefa.titulo,
                    style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    decoration: tarefa.concluida
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                    color: tarefa.concluida
                    ? Colors.grey
                    : const Color(0xFF2D2D2D),
                      ),
                      ),

                  subtitle: Text(
                    tarefa.concluida ? 'Concluída' : 'Pendente',
                    style: TextStyle(
                      fontSize: 12,
                      color: tarefa.concluida
                      ? const Color(0xFF00BFA5)
                      : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
      onPressed: _abrirBottomSheet,
      backgroundColor: const Color(0xFF00BFA5),
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add),
      label: const Text('Nova tarefa'),
      ),
    );
  }
}