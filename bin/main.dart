import 'dart:io';
import 'dart:math';

void main() {
  stdout.writeln('Hola, ¿cuál es tu nombre?');
  String? nombre = stdin.readLineSync();
  if (nombre == null || nombre.trim().isEmpty) {
    nombre = 'Usuario';
  }
  stdout.writeln('Bienvenido, $nombre');
  while (true) {
    stdout.writeln('');
    stdout.writeln('Seleccione el ejercicio (1-15) o 0 para salir:');
    stdout.writeln('1. PositivePower');
    stdout.writeln('2. DoubleOrTriple');
    stdout.writeln('3. RootOrSquare');
    stdout.writeln('4. CirclePerimeter');
    stdout.writeln('5. DayOfWeek');
    stdout.writeln('6. TaxCalculator');
    stdout.writeln('7. RemainderFinder');
    stdout.writeln('8. SumOfEvens (2..50)');
    stdout.writeln('9. FractionDifference');
    stdout.writeln('10. StringLength');
    stdout.writeln('11. AverageOfFour');
    stdout.writeln('12. SmallestOfFive');
    stdout.writeln('13. VowelCounter');
    stdout.writeln('14. FactorialFinder');
    stdout.writeln('15. InRangeValidator');
    stdout.write('Opción: ');
    String? input = stdin.readLineSync();
    if (input == null) continue;
    input = input.trim();
    if (input == '0') {
      stdout.writeln('Saliendo... ¡Chao!');
      break;
    }
    switch (input) {
      case '1':
        positivePower();
        break;
      case '2':
        doubleOrTriple();
        break;
      case '3':
        rootOrSquare();
        break;
      case '4':
        circlePerimeter();
        break;
      case '5':
        dayOfWeek();
        break;
      case '6':
        taxCalculator();
        break;
      case '7':
        remainderFinder();
        break;
      case '8':
        sumOfEvens();
        break;
      case '9':
        fractionDifference();
        break;
      case '10':
        stringLength();
        break;
      case '11':
        averageOfFour();
        break;
      case '12':
        smallestOfFive();
        break;
      case '13':
        vowelCounter();
        break;
      case '14':
        factorialFinder();
        break;
      case '15':
        inRangeValidator();
        break;
      default:
        stdout.writeln('Opción inválida.');
    }
  }
}

int readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? s = stdin.readLineSync();
    if (s == null) continue;
    s = s.trim();
    try {
      return int.parse(s);
    } catch (e) {
      stdout.writeln('Por favor ingrese un entero válido.');
    }
  }
}

double readDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? s = stdin.readLineSync();
    if (s == null) continue;
    s = s.trim();
    try {
      return double.parse(s);
    } catch (e) {
      stdout.writeln('Por favor ingrese un número válido.');
    }
  }
}

void positivePower() {
  stdout.writeln('--- PositivePower ---');
  int base = readInt('Ingrese la base (entero): ');
  int exp = readInt('Ingrese el exponente (entero, positivo): ');
  if (exp < 0) {
    stdout.writeln('El exponente no es positivo.');
    return;
  }
  num result = pow(base, exp);
  stdout.writeln('Resultado: $result');
}

void doubleOrTriple() {
  stdout.writeln('--- DoubleOrTriple ---');
  int n = readInt('Ingrese un número entero: ');
  if (n % 2 == 0) {
    stdout.writeln('Es par. Doble: ${n * 2}');
  } else {
    stdout.writeln('Es impar. Triple: ${n * 3}');
  }
}

void rootOrSquare() {
  stdout.writeln('--- RootOrSquare ---');
  double x = readDouble('Ingrese un número: ');
  if (x >= 0) {
    stdout.writeln('Raíz cuadrada: ${sqrt(x)}');
  } else {
    stdout.writeln(
        'Número negativo, no tiene raíz real. Mostrar cuadrado: ${x * x}');
  }
  stdout.writeln('Cuadrado: ${x * x}');
}

void circlePerimeter() {
  stdout.writeln('--- CirclePerimeter ---');
  double r = readDouble('Ingrese el radio: ');
  double per = 2 * pi * r;
  double area = pi * r * r;
  stdout.writeln('Perímetro: $per');
  stdout.writeln('Área: $area');
}

void dayOfWeek() {
  stdout.writeln('--- DayOfWeek ---');
  int d = readInt('Ingrese un número (1=Lunes .. 7=Domingo): ');
  switch (d) {
    case 1:
      stdout.writeln('Lunes');
      break;
    case 2:
      stdout.writeln('Martes');
      break;
    case 3:
      stdout.writeln('Miércoles');
      break;
    case 4:
      stdout.writeln('Jueves');
      break;
    case 5:
      stdout.writeln('Viernes');
      break;
    case 6:
      stdout.writeln('Sábado');
      break;
    case 7:
      stdout.writeln('Domingo');
      break;
    default:
      stdout.writeln('Fuera del rango laboral papito.');
  }
}

void taxCalculator() {
  stdout.writeln('--- TaxCalculator ---');
  double salario = readDouble('Ingrese el salario: ');
  double tasa = salario > 1000 ? 0.12 : 0.08;
  double impuesto = salario * tasa;
  double neto = salario - impuesto;
  stdout.writeln('Impuesto: $impuesto');
  stdout.writeln('Salario neto: $neto');
}

void remainderFinder() {
  stdout.writeln('--- RemainderFinder ---');
  int a = readInt('Ingrese el dividendo: ');
  int b = readInt('Ingrese el divisor: ');
  if (b == 0) {
    stdout.writeln('Divisor no puede ser cero.');
    return;
  }
  stdout.writeln('Resto: ${a % b}');
}

void sumOfEvens() {
  stdout.writeln('--- SumOfEvens ---');
  int sum = 0;
  for (int i = 2; i <= 50; i += 2) sum += i;
  stdout.writeln('Suma de pares (2..50): $sum');
}

void fractionDifference() {
  stdout.writeln('--- FractionDifference ---');
  int n1 = readInt('Ingrese numerador de la primera fracción: ');
  int d1 = readInt('Ingrese denominador de la primera fracción: ');
  int n2 = readInt('Ingrese numerador de la segunda fracción: ');
  int d2 = readInt('Ingrese denominador de la segunda fracción: ');
  if (d1 == 0 || d2 == 0) {
    stdout.writeln('Denominador no puede ser cero.');
    return;
  }
  double res = n1 / d1 - n2 / d2;
  stdout.writeln('Diferencia: $res');
}

void stringLength() {
  stdout.writeln('--- StringLength ---');
  stdout.write('Ingrese una cadena: ');
  String? s = stdin.readLineSync();
  if (s == null) s = '';
  stdout.writeln('Longitud: ${s.length}');
}

void averageOfFour() {
  stdout.writeln('--- AverageOfFour ---');
  double a = readDouble('Ingrese nro 1: ');
  double b = readDouble('Ingrese nro 2: ');
  double c = readDouble('Ingrese nro 3: ');
  double d = readDouble('Ingrese nro 4: ');
  double avg = (a + b + c + d) / 4.0;
  stdout.writeln('Promedio: $avg');
}

void smallestOfFive() {
  stdout.writeln('--- SmallestOfFive ---');
  List<int> nums = [];
  for (int i = 1; i <= 5; i++) {
    nums.add(readInt('Ingrese entero #$i: '));
  }
  nums.sort();
  stdout.writeln('El menor es: ${nums.first}');
}

void vowelCounter() {
  stdout.writeln('--- VowelCounter ---');
  stdout.write('Ingrese una cadena: ');
  String? s = stdin.readLineSync();
  if (s == null) s = '';
  int count = 0;
  for (var ch in s.toLowerCase().runes) {
    String c = String.fromCharCode(ch);
    if ('aeiouáéíóú'.contains(c)) count++;
  }
  stdout.writeln('Cantidad de vocales: $count');
}

void factorialFinder() {
  stdout.writeln('--- FactorialFinder ---');
  int n = readInt('Ingrese un entero no negativo: ');
  if (n < 0) {
    stdout.writeln('No se puede calcular factorial de negativo.');
    return;
  }
  int fact = 1;
  for (int i = 1; i <= n; i++) fact *= i;
  stdout.writeln('Factorial de $n es $fact');
}

void inRangeValidator() {
  stdout.writeln('--- InRangeValidator ---');
  int n = readInt('Ingrese un número: ');
  if (n >= 10 && n <= 20)
    stdout.writeln('Está en el rango.');
  else
    stdout.writeln('Fuera del rango.');
}
