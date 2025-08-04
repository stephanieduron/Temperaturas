import 'dart:io';

void main() {
  print('Conversor de Temperaturas');
  print('1. Celsius a Fahrenheit');
  print('2. Fahrenheit a Celsius');
  print('Seleccione el tipo de conversión (1 o 2):');

  String? opcion = stdin.readLineSync();

  print('Ingrese el valor a convertir:');
  String? valorInput = stdin.readLineSync();
  double valor = double.tryParse(valorInput ?? '') ?? 0.0;

  double resultado;
  String tipoConversion;

  switch (opcion) {
    case '1':
      resultado = celsiusToFahrenheit(valor);
      tipoConversion = '°C a °F';
      break;
    case '2':
      resultado = fahrenheitToCelsius(valor);
      tipoConversion = '°F a °C';
      break;
    default:
      print('Opción no válida. Saliendo del programa.');
      return;
  }

  print('Resultado de la conversión ($tipoConversion): $resultado');
}

double celsiusToFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}

double fahrenheitToCelsius(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9;
}
