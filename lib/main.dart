import 'package:flutter/material.dart';

void main() => runApp(const MiAppTickets());

class MiAppTickets extends StatelessWidget {
  const MiAppTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HelpDesk Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const ListaScreen(),
    );
  }
}

// ---------------------------------------------------------
// MODELO DE DATOS
// ---------------------------------------------------------
class Ticket {
  final int id;
  final String titulo;
  final String descripcion;
  final String categoria;
  final IconData icono;
  final Color color;

  Ticket({
    required this.id, 
    required this.titulo, 
    required this.descripcion, 
    required this.categoria,
    required this.icono,
    required this.color,
  });
}

final List<Ticket> listaTickets = [
  Ticket(id: 1, titulo: 'Error Pasarela Pago', descripcion: 'Fallo crítico en cobros con tarjeta.', categoria: 'Crítico', icono: Icons.payments, color: Colors.red),
  Ticket(id: 2, titulo: 'Reset Password', descripcion: 'El enlace de recuperación no llega.', categoria: 'Seguridad', icono: Icons.lock_reset, color: Colors.orange),
  Ticket(id: 3, titulo: 'Base de Datos', descripcion: 'Mantenimiento preventivo servidores.', categoria: 'Soporte', icono: Icons.storage, color: Colors.blue),
  Ticket(id: 4, titulo: 'Lentitud Fotos', descripcion: 'Optimizar carga de assets en perfiles.', categoria: 'Rendimiento', icono: Icons.speed, color: Colors.amber),
  Ticket(id: 5, titulo: 'Typo en Home', descripcion: 'Corregir falta de ortografía en banner.', categoria: 'Diseño', icono: Icons.edit_note, color: Colors.purple),
  Ticket(id: 6, titulo: 'Google Maps API', descripcion: 'Revisar cuotas de uso mensuales.', categoria: 'API', icono: Icons.map, color: Colors.green),
  Ticket(id: 7, titulo: 'Modo Oscuro', descripcion: 'Solicitud para la versión desktop.', categoria: 'Mejora', icono: Icons.dark_mode, color: Colors.indigo),
  Ticket(id: 8, titulo: 'Export Excel', descripcion: 'Fallo al generar archivo .xlsx.', categoria: 'Reportes', icono: Icons.table_view, color: Colors.teal),
];

// ---------------------------------------------------------
// PANTALLA 1: LISTA (ESTILO MEJORADO)
// ---------------------------------------------------------
class ListaScreen extends StatelessWidget {
  const ListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tickets de Soporte'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AjustesScreen())),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: listaTickets.length,
        itemBuilder: (context, index) {
          final ticket = listaTickets[index];
          return Card(
            elevation: 4,
            shadowColor: ticket.color.withOpacity(0.3),
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: ticket.color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(ticket.icono, color: ticket.color),
              ),
              title: Text(ticket.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(ticket.categoria),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetalleScreen(ticket: ticket))),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------
// PANTALLA 2: DETALLE (CON GESTURE DETECTOR)
// ---------------------------------------------------------
class DetalleScreen extends StatefulWidget {
  final Ticket ticket;
  const DetalleScreen({super.key, required this.ticket});

  @override
  State<DetalleScreen> createState() => _DetalleScreenState();
}

class _DetalleScreenState extends State<DetalleScreen> {
  int horasEstimadas = 1;

  void _ajustarTiempo(int valor) {
    setState(() {
      horasEstimadas += valor;
      if (horasEstimadas < 1) horasEstimadas = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: FutureBuilder(
        future: Future.delayed(const Duration(seconds: 2), () => true),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.ticket.titulo, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(widget.ticket.descripcion, style: const TextStyle(fontSize: 16, height: 1.5)),
                const Divider(height: 60),

                const Text('Doble tap en el número para resetear:', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 20),

                // GESTURE DETECTOR PARA RESET
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton.filled(onPressed: () => _ajustarTiempo(-1), icon: const Icon(Icons.remove)),
                      const SizedBox(width: 20),
                      
                      GestureDetector(
                        onDoubleTap: () {
                          setState(() => horasEstimadas = 1);
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Contador reseteado')));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                          decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                          child: Text('$horasEstimadas h', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                        ),
                      ),

                      const SizedBox(width: 20),
                      IconButton.filled(onPressed: () => _ajustarTiempo(1), icon: const Icon(Icons.add)),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cambios guardados'))),
                    child: const Text('FINALIZAR'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------
// PANTALLA 3: AJUSTES (ESTILO LIMPIO)
// ---------------------------------------------------------
class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text('Perfil de Usuario'),
              subtitle: Text('Admin - Juan Pérez'),
              trailing: Icon(Icons.edit),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.notifications),
              title: Text('Notificaciones'),
              subtitle: Text('Activadas'),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.color_lens),
              title: Text('Tema de la App'),
              subtitle: Text('Modo Indigo (Claro)'),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 30),
          Center(
            child: Text('Versión 1.0.0', style: TextStyle(color: Colors.grey.shade500)),
          )
        ],
      ),
    );
  }
}