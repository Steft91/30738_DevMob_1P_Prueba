import 'package:prueba1p_diaz_stefany/model/valores_model.dart';
import 'package:prueba1p_diaz_stefany/model/resultados_model.dart';

class ValoresController {
  String procesar(String ingreso) {
    if (ingreso.trim().isEmpty) {
      return "Ingrese los 10 valores";
    }

    List<String> partes = ingreso.split(",");

    if (partes.length != 10) {
      return "Debe ingresar exactamente 10 valores";
    }

    List<double> valores = [];

    for (int i = 0; i < partes.length; i++) {
      double? numero = double.tryParse(partes[i].trim());

      if (numero == null) {
        return "Todos los valores deben ser numéricos";
      }

      valores.add(numero);
    }

    ResultadosValores r = ValoresModel.calcular(valores);

    return '''
Suma: ${r.suma}
Suma de cuadrados: ${r.sumaCuadrados}
Promedio: ${r.promedio}
Máximo: ${r.maximo}
Mínimo: ${r.minimo}
''';
  }
}
