import 'package:flutter/material.dart';

void main() {
  runApp(const CefaleaMapApp());
}

class CefaleaMapApp extends StatelessWidget {
  const CefaleaMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CefaleaMap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF263238),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const CefaleaMapHome(),
    );
  }
}

class CefaleaMapHome extends StatefulWidget {
  const CefaleaMapHome({super.key});

  @override
  State<CefaleaMapHome> createState() => _CefaleaMapHomeState();
}

class _CefaleaMapHomeState extends State<CefaleaMapHome> {
  final TextEditingController edadController = TextEditingController();

  String sexo = 'No especificado';
  String zonaDolor = 'Frente';
  String tipoDolor = 'Presión';

  double intensidad = 5;

  bool nausea = false;
  bool sensibilidadLuz = false;
  bool sensibilidadRuido = false;
  bool estres = false;
  bool congestion = false;
  bool dolorCuello = false;

  bool dolorSubito = false;
  bool signosNeurologicos = false;
  bool fiebreAlta = false;
  bool golpeCabeza = false;

  String resultado = 'Pendiente de evaluación';
  String subtituloResultado =
      'Selecciona la zona del dolor, completa los síntomas y presiona evaluar.';
  Color colorResultado = const Color(0xFF455A64);
  IconData iconoResultado = Icons.info_outline;

  @override
  void dispose() {
    edadController.dispose();
    super.dispose();
  }

  void evaluarDolor() {
    final edad = int.tryParse(edadController.text) ?? 0;

    if (edad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa una edad válida para continuar.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    int puntosAlarma = 0;
    int puntosMigrana = 0;
    int puntosSinusal = 0;
    int puntosTensional = 0;
    int puntosCervical = 0;

    // Signos de alarma
    if (dolorSubito) puntosAlarma += 5;
    if (signosNeurologicos) puntosAlarma += 5;
    if (golpeCabeza) puntosAlarma += 4;
    if (fiebreAlta) puntosAlarma += 3;
    if (intensidad >= 9) puntosAlarma += 2;
    if (edad >= 60) puntosAlarma += 1;

    // Migraña
    if (zonaDolor == 'Sien izquierda' || zonaDolor == 'Sien derecha') {
      puntosMigrana += 2;
    }
    if (tipoDolor == 'Pulsátil') puntosMigrana += 2;
    if (nausea) puntosMigrana += 2;
    if (sensibilidadLuz) puntosMigrana += 2;
    if (sensibilidadRuido) puntosMigrana += 1;
    if (intensidad >= 6) puntosMigrana += 1;

    // Sinusal
    if (zonaDolor == 'Frente') puntosSinusal += 2;
    if (zonaDolor == 'Detrás de los ojos') puntosSinusal += 2;
    if (congestion) puntosSinusal += 3;
    if (tipoDolor == 'Presión') puntosSinusal += 1;

    // Tensional
    if (zonaDolor == 'Toda la cabeza') puntosTensional += 2;
    if (tipoDolor == 'Presión') puntosTensional += 2;
    if (estres) puntosTensional += 2;
    if (intensidad <= 6) puntosTensional += 1;

    // Cervical / occipital
    if (zonaDolor == 'Nuca') puntosCervical += 3;
    if (dolorCuello) puntosCervical += 2;
    if (estres) puntosCervical += 1;
    if (tipoDolor == 'Presión') puntosCervical += 1;

    setState(() {
      if (puntosAlarma >= 5) {
        resultado = 'Signos de alarma en dolor de cabeza';
        subtituloResultado =
            'Se recomienda buscar atención médica pronta, especialmente si el dolor fue súbito, muy intenso, apareció tras un golpe o se acompaña de alteraciones neurológicas.';
        colorResultado = Colors.red;
        iconoResultado = Icons.emergency;
      } else if (puntosMigrana >= puntosSinusal &&
          puntosMigrana >= puntosTensional &&
          puntosMigrana >= puntosCervical &&
          puntosMigrana >= 5) {
        resultado = 'Patrón compatible con migraña';
        subtituloResultado =
            'La localización y los síntomas acompañantes se parecen a un episodio de migraña. Se sugiere reposo, evitar luz intensa e hidratarse.';
        colorResultado = Colors.deepPurple;
        iconoResultado = Icons.bolt;
      } else if (puntosSinusal >= puntosMigrana &&
          puntosSinusal >= puntosTensional &&
          puntosSinusal >= puntosCervical &&
          puntosSinusal >= 4) {
        resultado = 'Posible dolor asociado a congestión sinusal';
        subtituloResultado =
            'La localización en frente/ojos y la congestión nasal sugieren un dolor relacionado con presión sinusal.';
        colorResultado = Colors.teal;
        iconoResultado = Icons.air;
      } else if (puntosCervical >= puntosMigrana &&
          puntosCervical >= puntosSinusal &&
          puntosCervical >= puntosTensional &&
          puntosCervical >= 4) {
        resultado = 'Posible dolor cervical u occipital';
        subtituloResultado =
            'La localización en nuca y la presencia de dolor de cuello orientan a una cefalea relacionada con tensión cervical o muscular.';
        colorResultado = Colors.orange;
        iconoResultado = Icons.accessibility_new;
      } else if (puntosTensional >= 4) {
        resultado = 'Patrón compatible con dolor tensional';
        subtituloResultado =
            'El patrón sugiere una cefalea tensional, frecuentemente relacionada con estrés, cansancio o tensión muscular.';
        colorResultado = Colors.blue;
        iconoResultado = Icons.self_improvement;
      } else {
        resultado = 'Patrón poco específico';
        subtituloResultado =
            'Los datos actuales no muestran una orientación clara. Se recomienda observar la evolución y buscar atención si empeora.';
        colorResultado = const Color(0xFF455A64);
        iconoResultado = Icons.info_outline;
      }
    });
  }

  void limpiarFormulario() {
    setState(() {
      edadController.clear();
      sexo = 'No especificado';
      zonaDolor = 'Frente';
      tipoDolor = 'Presión';
      intensidad = 5;

      nausea = false;
      sensibilidadLuz = false;
      sensibilidadRuido = false;
      estres = false;
      congestion = false;
      dolorCuello = false;

      dolorSubito = false;
      signosNeurologicos = false;
      fiebreAlta = false;
      golpeCabeza = false;

      resultado = 'Pendiente de evaluación';
      subtituloResultado =
          'Selecciona la zona del dolor, completa los síntomas y presiona evaluar.';
      colorResultado = const Color(0xFF455A64);
      iconoResultado = Icons.info_outline;
    });
  }

  Widget seccionTitulo(String titulo, IconData icono) {
    return Row(
      children: [
        Icon(icono, color: const Color(0xFF263238)),
        const SizedBox(width: 8),
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF263238),
          ),
        ),
      ],
    );
  }

  Widget tarjeta({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget hotspot({
    required String nombre,
    required double left,
    required double top,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: selected ? 44 : 34,
              height: selected ? 44 : 34,
              decoration: BoxDecoration(
                color: selected ? Colors.redAccent : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? Colors.redAccent : Colors.black26,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Icon(
                Icons.place,
                size: selected ? 24 : 20,
                color: selected ? Colors.white : Colors.black54,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.redAccent.withOpacity(0.12)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                nombre,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? Colors.redAccent : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mapaCabeza() {
    return SizedBox(
      width: double.infinity,
      height: 380,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 45,
            child: Column(
              children: [
                Container(
                  width: 190,
                  height: 240,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEFF1),
                    borderRadius: BorderRadius.circular(120),
                    border: Border.all(
                      color: const Color(0xFFB0BEC5),
                      width: 2,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 38,
                        top: 88,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Color(0xFF90A4AE),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 38,
                        top: 88,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Color(0xFF90A4AE),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 88,
                        top: 115,
                        child: Container(
                          width: 14,
                          height: 38,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCFD8DC),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -4),
                  child: Container(
                    width: 60,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),

          hotspot(
            nombre: 'Frente',
            left: 140,
            top: 20,
            selected: zonaDolor == 'Frente',
            onTap: () => setState(() => zonaDolor = 'Frente'),
          ),
          hotspot(
            nombre: 'Sien izquierda',
            left: 35,
            top: 120,
            selected: zonaDolor == 'Sien izquierda',
            onTap: () => setState(() => zonaDolor = 'Sien izquierda'),
          ),
          hotspot(
            nombre: 'Sien derecha',
            left: 225,
            top: 120,
            selected: zonaDolor == 'Sien derecha',
            onTap: () => setState(() => zonaDolor = 'Sien derecha'),
          ),
          hotspot(
            nombre: 'Detrás de los ojos',
            left: 118,
            top: 125,
            selected: zonaDolor == 'Detrás de los ojos',
            onTap: () => setState(() => zonaDolor = 'Detrás de los ojos'),
          ),
          hotspot(
            nombre: 'Nuca',
            left: 145,
            top: 290,
            selected: zonaDolor == 'Nuca',
            onTap: () => setState(() => zonaDolor = 'Nuca'),
          ),

          Positioned(
            bottom: 10,
            child: ChoiceChip(
              label: const Text('Toda la cabeza'),
              selected: zonaDolor == 'Toda la cabeza',
              onSelected: (_) => setState(() => zonaDolor = 'Toda la cabeza'),
              selectedColor: Colors.redAccent.withOpacity(0.16),
              checkmarkColor: Colors.redAccent,
              labelStyle: TextStyle(
                color: zonaDolor == 'Toda la cabeza'
                    ? Colors.redAccent
                    : Colors.black87,
                fontWeight: zonaDolor == 'Toda la cabeza'
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget interruptor({
    required String titulo,
    required bool valor,
    required ValueChanged<bool> onChanged,
    Color? color,
  }) {
    return SwitchListTile.adaptive(
      value: valor,
      onChanged: onChanged,
      activeColor: color ?? const Color(0xFF263238),
      title: Text(titulo),
      contentPadding: EdgeInsets.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CefaleaMap'),
        centerTitle: true,
        backgroundColor: const Color(0xFF263238),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF263238),
                        Color(0xFF455A64),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CefaleaMap',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Orientación educativa del dolor de cabeza basada en la localización anatómica del dolor y síntomas asociados.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo('Datos del paciente', Icons.person),
                      const SizedBox(height: 14),
                      TextField(
                        controller: edadController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Edad',
                          prefixIcon: const Icon(Icons.cake),
                          filled: true,
                          fillColor: const Color(0xFFF6F7F9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        value: sexo,
                        decoration: InputDecoration(
                          labelText: 'Sexo',
                          prefixIcon: const Icon(Icons.wc),
                          filled: true,
                          fillColor: const Color(0xFFF6F7F9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'No especificado',
                            child: Text('No especificado'),
                          ),
                          DropdownMenuItem(
                            value: 'Femenino',
                            child: Text('Femenino'),
                          ),
                          DropdownMenuItem(
                            value: 'Masculino',
                            child: Text('Masculino'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            sexo = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo('Mapa de dolor', Icons.map),
                      const SizedBox(height: 10),
                      const Text(
                        'Selecciona la zona principal donde se localiza el dolor de cabeza.',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 10),
                      mapaCabeza(),
                      const SizedBox(height: 8),
                      Text(
                        'Zona seleccionada: $zonaDolor',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo(
                          'Características del dolor', Icons.monitor_heart),
                      const SizedBox(height: 14),
                      Text(
                        'Intensidad: ${intensidad.round()}/10',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Slider(
                        value: intensidad,
                        min: 1,
                        max: 10,
                        divisions: 9,
                        label: '${intensidad.round()}',
                        activeColor: const Color(0xFF263238),
                        onChanged: (value) {
                          setState(() {
                            intensidad = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        value: tipoDolor,
                        decoration: InputDecoration(
                          labelText: 'Tipo de dolor',
                          prefixIcon: const Icon(Icons.flash_on),
                          filled: true,
                          fillColor: const Color(0xFFF6F7F9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Presión',
                            child: Text('Presión'),
                          ),
                          DropdownMenuItem(
                            value: 'Pulsátil',
                            child: Text('Pulsátil'),
                          ),
                          DropdownMenuItem(
                            value: 'Punzante',
                            child: Text('Punzante'),
                          ),
                          DropdownMenuItem(
                            value: 'Ardor',
                            child: Text('Ardor'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            tipoDolor = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo(
                          'Síntomas acompañantes', Icons.fact_check),
                      const SizedBox(height: 8),
                      interruptor(
                        titulo: 'Náusea',
                        valor: nausea,
                        onChanged: (v) => setState(() => nausea = v),
                      ),
                      interruptor(
                        titulo: 'Sensibilidad a la luz',
                        valor: sensibilidadLuz,
                        onChanged: (v) =>
                            setState(() => sensibilidadLuz = v),
                      ),
                      interruptor(
                        titulo: 'Sensibilidad al ruido',
                        valor: sensibilidadRuido,
                        onChanged: (v) =>
                            setState(() => sensibilidadRuido = v),
                      ),
                      interruptor(
                        titulo: 'Estrés o falta de sueño',
                        valor: estres,
                        onChanged: (v) => setState(() => estres = v),
                      ),
                      interruptor(
                        titulo: 'Congestión nasal',
                        valor: congestion,
                        onChanged: (v) => setState(() => congestion = v),
                      ),
                      interruptor(
                        titulo: 'Dolor de cuello',
                        valor: dolorCuello,
                        onChanged: (v) => setState(() => dolorCuello = v),
                      ),
                    ],
                  ),
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo(
                          'Signos de alarma', Icons.warning_amber_rounded),
                      const SizedBox(height: 8),
                      interruptor(
                        titulo: 'Dolor súbito muy intenso',
                        valor: dolorSubito,
                        color: Colors.red,
                        onChanged: (v) => setState(() => dolorSubito = v),
                      ),
                      interruptor(
                        titulo: 'Alteraciones neurológicas (debilidad, habla, confusión)',
                        valor: signosNeurologicos,
                        color: Colors.red,
                        onChanged: (v) =>
                            setState(() => signosNeurologicos = v),
                      ),
                      interruptor(
                        titulo: 'Fiebre alta',
                        valor: fiebreAlta,
                        color: Colors.red,
                        onChanged: (v) => setState(() => fiebreAlta = v),
                      ),
                      interruptor(
                        titulo: 'Dolor después de un golpe en la cabeza',
                        valor: golpeCabeza,
                        color: Colors.red,
                        onChanged: (v) => setState(() => golpeCabeza = v),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: evaluarDolor,
                        icon: const Icon(Icons.search),
                        label: const Text('Evaluar'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF263238),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: limpiarFormulario,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Limpiar'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF263238),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),

                tarjeta(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      seccionTitulo('Resultado orientativo', iconoResultado),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: colorResultado.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: colorResultado,
                            width: 1.4,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              resultado,
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: colorResultado,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              subtituloResultado,
                              style: const TextStyle(
                                fontSize: 15,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Aviso: Esta aplicación es únicamente educativa y no sustituye una consulta médica profesional.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}