
 
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  final List<Map<String, String>> livros = const [
    {'titulo': 'O Alquimista', 'autor': 'Paulo Coelho'},
    {'titulo': 'Diário de um Banana: A Gota Dágua', 'autor': 'Jeff Kinney'},
    {'titulo': 'Diário de um Banana: Dias de Cão', 'autor': 'Jeff Kinney'},
    {'titulo': 'O Pequeno Príncipe', 'autor': 'Antoine de Saint-Exupéry'},
    {'titulo': 'Diário de um Banana: O Resgate', 'autor': 'Jeff Kinney'},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Livros'),
        automaticallyImplyLeading: false,
        actions: [

          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Bem-vindo, João!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 0, 69, 126)),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Últimos 5 livros lidos:', style: TextStyle(color: Color.fromARGB(255, 0, 69, 126))),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: livros.length,
              itemBuilder: (context, index) {
                return Card(
                  color: const Color(0xFF1A1A1A),
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: const Icon(Icons.bookmark, color: Color.fromARGB(255, 0, 69, 126)),
                    title: Text(livros[index]['titulo']!, style: const TextStyle(color: Colors.white)),
                    subtitle: Text(livros[index]['autor']!, style: const TextStyle(color: Colors.grey)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
 