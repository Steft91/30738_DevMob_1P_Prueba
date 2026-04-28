// Diseñe un algoritmo al cual se le ingresen 10 valores y al
// final muestre por pantalla la suma de los valores, la suma de los cuadrados de ellos, el promedio,
// el máximo y el mínimo de los mismos.
import 'package:prueba1p_diaz_stefany/model/resultados_model.dart';

class ValoresModel {
  static ResultadosValores calcular(List<double> valores) {
    double suma = 0;
    double sumaCuadrados = 0;

    double maximo = valores[0];
    double minimo = valores[0];

    for (int i = 0; i < valores.length; i++) {
      suma += valores[i];

      sumaCuadrados += valores[i] * valores[i];

      if (valores[i] > maximo) {
        maximo = valores[i];
      }

      if (valores[i] < minimo) {
        minimo = valores[i];
      }
    }

    double promedio = suma / valores.length;

    return ResultadosValores(
      suma: suma,
      sumaCuadrados: sumaCuadrados,
      promedio: promedio,
      maximo: maximo,
      minimo: minimo,
    );
  }
}
