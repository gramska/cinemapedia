import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {

  const FullScreenLoader({super.key});

  Stream<String> getLoaingMessage(){

    final messages = <String>[
      'Cargando películar',
      'Comprando palomitas de maíz',
      'Cargando populares',
      'Terminando de cargar',
      'Esto está tardando más de lo esperado...'
    ];

    return Stream.periodic(const Duration(milliseconds: 1000), (step) {
      return messages[step];
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context) {    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Espera por favor...'),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 10),
          StreamBuilder(
            stream: getLoaingMessage(), 
            builder: (context, snapshot) {
              if(!snapshot.hasData) return const Text('Iniciando...');

              return Text(snapshot.data!);
            },
          )
        ],
      ),
    );
  }
}