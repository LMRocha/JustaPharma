import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/router.dart';
import 'core/theme/app_theme.dart';
import 'package:flutter_probe_agent/flutter_probe_agent.dart';

const probeEnabled = bool.fromEnvironment(
  'PROBE_AGENT',
  defaultValue: false,
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (probeEnabled) {
    await ProbeAgent.start();
  }
  runApp(const ProviderScope(child: JustaPharmaApp()));
}

// Aplicação principal JustaPharma.
// Configura ProviderScope, tema e roteamento.
class JustaPharmaApp extends StatelessWidget {
  const JustaPharmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'JustaPharma',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: AppRouter.router,
    );
  }
}
