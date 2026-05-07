import 'package:flutter/material.dart';


class TwoPage extends StatelessWidget {
  const TwoPage({super.key, });

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(
        title: Text('second page'),
        centerTitle: true,
        backgroundColor: Colors.black,
        titleTextStyle: TextStyle(color: Colors.white),
        
      ),
      backgroundColor: Colors.blue.shade100,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop('retorno');
          },
          child: Text('Voltar a page anterior $args '),
        ),
      ),
    );
  }
}