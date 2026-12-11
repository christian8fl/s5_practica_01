import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tarjeta de Perfil Estática',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3A5F)),
        useMaterial3: true,
      ),
      home: const StaticProfileScreen(),
    );
  }
}

class StaticProfileScreen extends StatelessWidget {
  const StaticProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF1E3A5F);
    const teal = Color(0xFF1A7A74);
    const bgLight = Color(0xFFF3F6F9);

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text(
          'Tarjeta de Perfil',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 14),
            child: Icon(Icons.badge_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Encabezado superpuesto con Stack
            SizedBox(
              height: 150,
              child: Stack(
                children: [
                  Container(
                    height: 106,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: navy,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3ECF5),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/imagen/perfil.jpeg',
                          width: 88,
                          height: 88,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              size: 46,
                              color: navy,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Identidad y resumen en Column
            const Text(
              'Cristian Andrés Flores Espín',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A202C),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Estudiante de Desarrollo de Software',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: teal,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                'Interesado en el desarrollo de aplicaciones y arquitectura limpia, cuidando la distribución visual y el control de restricciones en cada pantalla.',
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.35,
                  color: Color(0xFF4A5568),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Fila de indicadores con Row + Expanded
            const Row(
              children: [
                Expanded(
                  child: _IndicatorBox(
                    icon: Icons.layers_outlined,
                    label: '14 Módulos',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _IndicatorBox(
                    icon: Icons.star_border,
                    label: '9.4 Prom.',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _IndicatorBox(
                    icon: Icons.timer_outlined,
                    label: '160 Horas',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Centrado y control de restricciones explícitas
            Center(
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(
                  minHeight: 46,
                  maxWidth: 420,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD9E2EC)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_outlined, size: 18, color: navy),
                    SizedBox(width: 6),
                    Text(
                      'Sede Imbabura • Cotacachi',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IndicatorBox extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IndicatorBox({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD9E2EC)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: const Color(0xFF1E3A5F)),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A202C),
            ),
          ),
        ],
      ),
    );
  }
}