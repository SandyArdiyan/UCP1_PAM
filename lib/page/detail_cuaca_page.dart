import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statemanagement/main_layout.dart';
import 'package:statemanagement/bloc/cuaca/cuaca_bloc.dart';
import 'package:statemanagement/page/detail_cuaca_page.dart';
import 'package:ucp1_008/page/cuaca_page.dart';

class DetailCuacaPage extends StatefulWidget {
  const CuacaPage({super.key});

  @override
  State<CuacaPage> createState() => _CuacaPageState();
}

class _CuacaPageState extends State<CuacaPage> {
  final TextEditingController CuacaHariIniController = TextEditingController();
  final TextEditingController PrediksiPerJamController = TextEditingController();
  final TextEditingController GantiKotaController = TextEditingController();
  final TextEditingController JamBerapaController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    CuacaHariIniontroller.dispose();
    PrediksiPerJamController.dispose();
    GantiKotaController.dispose();
    JamBerapaController.dispose();
    super.dispose();
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required String errorMessage,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: MainLayout.labelColor),
        prefixIcon: Icon(icon, color: MainLayout.primaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MainLayout.inputBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: MainLayout.primaryColor,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: MainLayout.inputFillColor,
      ),
      validator: (v) => (v == null || v.isEmpty) ? errorMessage : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CuacarBloc, CuacaState>(
      listener: (context, state) {
        if (state is CuacaHariIni) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailcuacaPage(
                CuacaHariIni: state.CuacaHariIni,
                PrediksiPerJam: state.PrediksiPerJam,
                GantiKota: state.GantiKota.toString(),
                JamBerapa: state.JamBerapa,
              ),
            ),
          );
        } else if (state is cuacaError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      },
      child: MainLayout(
        title: 'cuaca Menu',
        showAppBar: true,
        child: Container(
        color: MainLayout.backgroundColor,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'What would you like to have?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: MainLayout.textTitleColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Fill in the details below to complete your order.',
                    style: TextStyle(
                      fontSize: 14,
                      color: MainLayout.textSubtitleColor,
                    ),
                  ),
                  const SizedBox(height: 32),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.fastfood_rounded,
                              color: MainLayout.accentOrange,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Food Details',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: MainLayout.textTitleColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          controller: CuacaHariIniController,
                          label: '19',
                          icon: Icons.Berawan,
                          errorMessage: 'Tidak Terhubung Internet',
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          controller: PrediksiPerJamController,
                          label: '20 (Cuaca)',
                          icon: Icons.Prediksi_cuaca_akan_datang,
                          keyboardType: TextInputType.number,
                          errorMessage: '',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.local_GantiKota_rounded, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              'GantiKota Details',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: MainLayout.textTitleColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          controller: JamBerapaController,
                          label: 'Kota Name',
                          icon: Icons.jogja_rounded,
                          errorMessage: '',
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          controller: JamBerapaController,
                          label: 'Quantity (Cuaca)',
                          icon: Icons.format_list_numbered_rounded,
                          keyboardType: TextInputType.number,
                          errorMessage: '',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),

                  BlocBuilder<cuacaBloc, cuacaState>(
                    builder: (context, state) {
                      final isLoading = state is CuacaLoading;
                      return ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<CuacaBloc>().add(
                                    CuacaSubmitted(
                                      CuacaHarIni: CuacaHariIniController.text,
                                      PrediksiPerJam: int.tryParse(PrediksiPerJamController.text) ?? 0,
                                      GantiKota: GantiKotaController.text,
                                      JamBerapa: int.tryParse(JamBerapaController.text) ?? 0,
                                    ),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: MainLayout.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shadowColor: MainLayout.primaryColor.withOpacity(0.5),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.receipt_long_rounded),
                                  SizedBox(width: 8),
                                  Text(
                                    'Place Cuaca',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      )
    );
  }
}