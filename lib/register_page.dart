import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Exercício Montagem GUI')),
      body: SingleChildScrollView(
        padding: const .all(16),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            Padding(
              padding: const .only(bottom: 16),
              child: Text(
                'TELA DE CADASTRO',
                style: TextStyle(fontWeight: .bold, fontSize: 18),
              ),
            ),
            _buildField(title: 'NOME:', hint: 'Digite o nome'),
            Padding(
              padding: const .symmetric(vertical: 28),
              child: _buildField(title: 'ENDEREÇO:', hint: 'Digite o endereço'),
            ),
            _buildField(title: 'EMAIL:', hint: 'Digite o email'),
            SizedBox(height: 14),
            Row(
              mainAxisAlignment: .end,
              children: [
                ElevatedButton(
                  onPressed: () =>
                      showDialogMessage('Cancelando...', context: context),
                  child: Text('CANCELAR'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () =>
                      showDialogMessage('Salvando...', context: context),
                  child: Text('SALVAR'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({required String title, required String hint}) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title, style: TextStyle(fontSize: 16)),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hint: Text(hint),
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  void showDialogMessage(String title, {required BuildContext context}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          icon: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.close, color: Colors.red),
          ),
        );
      },
    );
  }
}
