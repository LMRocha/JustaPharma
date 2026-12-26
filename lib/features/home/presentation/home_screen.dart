import 'package:flutter/material.dart';

/// Tela inicial (Home) com saudação personalizada e botão "Ler código de barras".
class HomeScreen extends StatelessWidget {
  final String primeiroNome;

  const HomeScreen({super.key, required this.primeiroNome});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Início'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Saudação
              Icon(
                Icons.waving_hand,
                size: 64,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Bem-vindo, $primeiroNome!',
                key: const Key('home_greeting_text'),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Selecione uma opção abaixo para continuar',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 48),

              // Botão Ler código de barras
              ElevatedButton.icon(
                key: const Key('home_barcode_button'),
                icon: const Icon(Icons.qr_code_scanner, size: 28),
                label: const Text('Ler código de barras'),
                onPressed: () {
                  // Sem navegação implementada (futuro)
                  debugPrint('Botão "Ler código de barras" pressionado - funcionalidade futura');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}