import 'package:flutter/material.dart';

// El nombre de la CLASE es RegistroScreen
// El nombre del ARCHIVO es registro.dart
// ¡Está perfecto así!

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  // Llave para el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores para los TextField
  final _controlController = TextEditingController();
  final _cedulaController = TextEditingController();
  final _nombresController = TextEditingController();
  final _paternoController = TextEditingController();
  final _maternoController = TextEditingController();
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();

  // Variables para el estado de los RadioListTile y DropdownButton
  String? _selectedGender;
  String? _selectedDay;
  String? _selectedMonth;
  String? _selectedYear;
  String? _selectedProvince;

  // Listas de opciones para los Dropdown
  final List<String> _days = List<String>.generate(
    31,
    (i) => (i + 1).toString(),
  );
  final List<String> _months = [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre',
  ];
  final List<String> _years = List<String>.generate(
    DateTime.now().year - 1949,
    (i) => (1950 + i).toString(),
  ).reversed.toList();

  // Provincias de Ecuador
  final List<String> _provincias = [
    'Azuay',
    'Bolívar',
    'Cañar',
    'Carchi',
    'Chimborazo',
    'Cotopaxi',
    'El Oro',
    'Esmeraldas',
    'Galápagos',
    'Guayas',
    'Imbabura',
    'Loja',
    'Los Ríos',
    'Manabí',
    'Morona Santiago',
    'Napo',
    'Orellana',
    'Pastaza',
    'Pichincha',
    'Santa Elena',
    'Santo Domingo de los Tsáchilas',
    'Sucumbíos',
    'Tungurahua',
    'Zamora Chinchipe',
  ];

  @override
  void dispose() {
    // Limpia los controladores cuando el widget se destruye
    _controlController.dispose();
    _cedulaController.dispose();
    _nombresController.dispose();
    _paternoController.dispose();
    _maternoController.dispose();
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Usuario'),
        backgroundColor: const Color.fromARGB(255, 99, 43, 195),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- COLUMNA IZQUIERDA ---
                    Expanded(
                      child: Column(
                        children: [
                          _buildTextFieldWithLabel(
                            _controlController,
                            ' Control',
                          ),
                          const SizedBox(height: 12),
                          _buildTextFieldWithLabel(
                            _nombresController,
                            'Nombre(s)',
                          ),
                          const SizedBox(height: 12),
                          _buildTextFieldWithLabel(
                            _paternoController,
                            'Primer Apellido',
                          ),
                          const SizedBox(height: 12),
                          _buildTextFieldWithLabel(
                            _maternoController,
                            'Segundo Apellido',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),

                    // --- COLUMNA DERECHA ---
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Cédula'),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _cedulaController,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 8),
                              TextButton(
                                onPressed: () {
                                  // Lógica para validar cédula
                                },
                                child: const Text('Validar'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildTextFieldWithLabel(
                            _usuarioController,
                            'Usuario',
                          ),
                          const SizedBox(height: 12),
                          _buildTextFieldWithLabel(
                            _passwordController,
                            'Password',
                            obscure: true,
                          ),
                          const SizedBox(height: 12),
                          const Text('Género:'),
                          RadioListTile<String>(
                            title: const Text('Femenino'),
                            value: 'femenino',
                            groupValue: _selectedGender,
                            onChanged: (value) {
                              setState(() {
                                _selectedGender = value;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                          RadioListTile<String>(
                            title: const Text('Masculino'),
                            value: 'masculino',
                            groupValue: _selectedGender,
                            onChanged: (value) {
                              setState(() {
                                _selectedGender = value;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Fecha:'),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: _buildDropdown(
                        _days,
                        _selectedDay,
                        'Día',
                        (val) => setState(() => _selectedDay = val),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildDropdown(
                        _months,
                        _selectedMonth,
                        'Mes',
                        (val) => setState(() => _selectedMonth = val),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildDropdown(
                        _years,
                        _selectedYear,
                        'Año',
                        (val) => setState(() => _selectedYear = val),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Provincia:'),
                const SizedBox(height: 4),
                _buildDropdown(
                  _provincias,
                  _selectedProvince,
                  'Seleccione Provincia...',
                  (val) => setState(() => _selectedProvince = val),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Lógica para guardar
                        }
                      },
                      child: const Text('Guardar'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Salir'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGETS DE AYUDA ---

  Widget _buildTextFieldWithLabel(
    TextEditingController controller,
    String label, {
    bool obscure = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          decoration: const InputDecoration(),
        ),
      ],
    );
  }

  Widget _buildDropdown(
    List<String> items,
    String? value,
    String hint,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value,
      hint: Text(hint),
      isExpanded: true,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item, overflow: TextOverflow.ellipsis),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
