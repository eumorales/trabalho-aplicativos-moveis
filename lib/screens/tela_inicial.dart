import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tarefa_provider.dart';
import '../widgets/card_tarefa.dart';
import 'tarefa_formulario.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TarefaProvider>(context);
    final tarefas = provider.tarefas;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TaskFlow',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        actions: [
          PopupMenuButton<FiltroTarefa>(
            icon: const Icon(Icons.filter_list),
            onSelected: (FiltroTarefa filtro) {
              provider.setFiltro(filtro);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<FiltroTarefa>>[
              const PopupMenuItem<FiltroTarefa>(
                value: FiltroTarefa.todas,
                child: Text('Todas as Tarefas'),
              ),
              const PopupMenuItem<FiltroTarefa>(
                value: FiltroTarefa.pendentes,
                child: Text('Apenas Pendentes'),
              ),
              const PopupMenuItem<FiltroTarefa>(
                value: FiltroTarefa.concluidas,
                child: Text('Apenas Concluídas'),
              ),
            ],
          ),
        ],
      ),
      body: tarefas.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment_turned_in_outlined,
                      size: 80, color: Colors.grey.shade700),
                  const SizedBox(height: 16),
                  Text(
                    'Nenhuma tarefa encontrada.',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: tarefas.length,
              padding: const EdgeInsets.only(bottom: 80, top: 8),
              itemBuilder: (context, index) {
                final tarefa = tarefas[index];
                return CardTarefa(
                  tarefa: tarefa,
                  onToggle: () => provider.alternarStatusTarefa(tarefa),
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TarefaFormulario(tarefa: tarefa),
                      ),
                    );
                  },
                  onDelete: () => provider.excluirTarefa(tarefa.id!),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TarefaFormulario(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}
