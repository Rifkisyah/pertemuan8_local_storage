import 'package:flutter/material.dart';
import 'package:pertemuan8_local_storage/screens/settings.dart';
import 'package:provider/provider.dart';
import 'package:pertemuan8_local_storage/providers/username_provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    final usernameNotifier = Provider.of<UsernameProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Settings(),
                ),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selamat Datang Di Beranda', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
            Consumer<UsernameProvider>(
              builder: (context, provider, child) {
                return Text(
                  provider.username,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    String newUsername = "";
                    return AlertDialog(
                      title: const Text('Username Baru'),
                      content: TextField(
                        onChanged: (value) {
                          newUsername = value;
                        },
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          hintText: 'masukan username baru',
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('Batal'),
                        ),
                        TextButton(
                          onPressed: () {
                            if (newUsername.isNotEmpty) {
                              usernameNotifier.saveUsername(newUsername);
                            }
                            Navigator.of(context).pop();
                          },
                          child: const Text('Simpan'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text('Klik untuk mengganti username'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: (){usernameNotifier.resetUsername();}, child: Text('Reset Username'))
          ],
        ),
      ),
    );
  }
}
