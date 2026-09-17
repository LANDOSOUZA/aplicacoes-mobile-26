import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'home.dart';
import 'cadastro.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  String mensagem = '';

  Future<void> fazerLogin() async {
    final respUsuario = await http.get(
      Uri.parse('http://localhost:3000/usuario'),
    );
    final respCadastro = await http.get(
      Uri.parse('http://localhost:3000/cadastro-usuario'),
    );

    if (respUsuario.statusCode == 200 && respCadastro.statusCode == 200) {
      List usuarios = jsonDecode(respUsuario.body);
      List cadastrados = jsonDecode(respCadastro.body);

      List todos = [...usuarios, ...cadastrados];

      bool encontrou = todos.any((u) =>
          u['email'] == emailController.text &&
          u['senha'] == senhaController.text);

      if (encontrou) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Home()),
        );
      } else {
        setState(() {
          mensagem = 'Email ou senha incorretos';
        });
      }
    } else {
      setState(() {
        mensagem = 'Erro ao conectar com o servidor';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('S&M Hotel - Login')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ), // TextField
            TextField(
              controller: senhaController,
              decoration: const InputDecoration(labelText: 'Senha'),
              obscureText: true,
            ), // TextField
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: fazerLogin,
              child: const Text('Entrar'),
            ), // ElevatedButton
            Text(
              mensagem,
              style: const TextStyle(color: Colors.red),
            ), // Text
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Cadastro()),
                );
              },
              child: const Text('Não tem conta? Cadastre-se'),
            ), // TextButton
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}