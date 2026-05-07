import 'package:flutter/material.dart';

class OnePage extends StatelessWidget {
  const OnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            // Cabeçalho
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue.shade100),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            // Item 1
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // Item 2
            ListTile(
              leading: Icon(Icons.airline_seat_legroom_extra_outlined),
              title: Text('page 2'),
              onTap: () {
                Navigator.of(context)
                    .pushNamed('/twoPage', arguments: 'testar')
                    .then((value) => print('value'));
              },
            ),

            // Item 3
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Sair'),
              onTap: () {},
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if(index == 1) {
            Navigator.of(context).pushNamed('/twoPage', arguments: 'testar')
            .then((value) => print(value));
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.integration_instructions_outlined),
            label: 'Corrida',

          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.integration_instructions_outlined),
            label: 'nataçao'
            
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.integration_instructions_outlined),
            label: 'futebol'
          ),
        ],
      ),

      appBar: AppBar(
        title: Text('first page'),
        backgroundColor: Colors.black,
        centerTitle: true,
        titleTextStyle: TextStyle(color: Colors.white),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            //Rotas NAO nomeadas
            //Navigator.of(context).push(
            //MaterialPageRoute(builder: (context) => const TwoPage()),

            Navigator.of(context)
                .pushNamed('/twoPage', arguments: 'testar')
                .then((value) => print('value'));
          },
          child: Text('Ir para segunda page'),
        ),
      ),
    );
  }
}
