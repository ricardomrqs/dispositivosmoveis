import 'package:flutter/material.dart';

class Task {
  String name;
  bool isCompleted;
  Task({required this.name, this.isCompleted = false});
}

class ToDoListPage extends StatefulWidget {
  final DateTime selectedDate;

  // Data do calendário

  ToDoListPage({Key? key, required this.selectedDate}) : super(key: key);

  @override
  _ToDoListPageState createState() => _ToDoListPageState();
}

class _ToDoListPageState extends State<ToDoListPage> {

  // Lista de tarefas

  List<Task> tasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo azul
      appBar: AppBar(
        title: Text('Tarefas: ${widget.selectedDate.day}/${widget.selectedDate.month}/${widget.selectedDate.year}'),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        foregroundColor: const Color.fromARGB(255, 0, 140, 255),
      ), 


      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(
                      tasks[index].name,
                      style: TextStyle(
                        decoration: tasks[index].isCompleted 
                            ? TextDecoration.lineThrough 
                            : TextDecoration.none,
                      ), ), 

                    // Icone
                    leading: Icon(
                      tasks[index].isCompleted 
                          ? Icons.check_circle 
                          : Icons.radio_button_unchecked,
                      color: tasks[index].isCompleted ? const Color.fromARGB(255, 76, 175, 80) : const Color.fromARGB(255, 244, 67, 54),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.check, color: const Color.fromARGB(255, 76, 175, 80)),
                          onPressed: () => _toggleTask(index),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: const Color.fromARGB(255, 0, 140, 255)),
                          onPressed: () => _removeTask(index),
                        ),],),),);},),), 
          
            // Botão
            Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

            // Adicionar   
          
                  ElevatedButton.icon(
                  onPressed: () => _showAddTaskDialog(context),
                  icon: Icon(Icons.add),
                  label: Text('Adicionar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    foregroundColor: const Color.fromARGB(255, 0, 140, 255),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),),

            //Remover

                ElevatedButton.icon(
                  onPressed: () => _showRemoveAllDialog(context),
                  icon: Icon(Icons.delete_sweep),
                  label: Text('Limpar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    foregroundColor: const Color.fromARGB(255, 0, 140, 255),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),),],),), 
                  ],  // children
                  ), ); }

  // Taefa completa
  void _toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  // Remover tarefa
  void _removeTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  // Adicionar tarefa
  void _showAddTaskDialog(BuildContext context) {
    String name = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nova Tarefa'),
        content: TextField(onChanged: (value) => name = value),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancelar')),
          TextButton(
            onPressed: () {
              if (name.isNotEmpty) {
                setState(() => tasks.add(Task(name: name)));
                Navigator.pop(context);
              } 
            },
            child: Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  // Remover todas
  void _showRemoveAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Atenção'),
        content: Text('Deseja apagar todas as tarefas deste dia?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Não')),
          TextButton(
            onPressed: () {
              setState(() => tasks.clear());
              Navigator.pop(context);
            },
            child: Text('Sim'),
          ),
        ],
      ),
    );
  }
}