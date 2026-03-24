import 'dart:io';
import '../entities/entities.dart';
import 'utils.dart';

abstract class Navegacion {
  static String inicio = "principal";

  static String principal() {
    String opcion;
    do {
      stdout.writeln("""Hola, elija una de estas opciones: 
 1. Inicia Sesión
 2. Registrate
 3. Salir""");

      opcion = stdin.readLineSync() ?? "Error";
      if (opcion != '1' && opcion != '2' && opcion != "3") {
        stdout.writeln("Opcion no valida");
      }
    } while (opcion != '1' && opcion != '2' && opcion != "3");
    if (opcion == "1") {
      return "login";
    } else if (opcion == "2") {
      return "registro";
    } else {
      return "salir";
    }
  }

  static Future<String> registro() async {
    String nombre;
    String nick;
    String password;

    Map<String, String> datos = {};
    do {
      stdout.writeln("""Registro:
Introduce tu nombre""");
      nombre = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu nick");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? "Error";

      if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningun campo puede estar vacío");
      }
      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while (nombre.isEmpty || //IsEmpty es por si esta vacio el campo.
        nick.isEmpty ||
        password.isEmpty ||
        password.length <
            6); //Length es la longitus de la variable, los caracteres que hay.

    datos = {"nombre": nombre, "nick": nick, "password": password};

    bool registrado = await Usuario.registro(datos);
    if (registrado) {
      print("Te has registrado correctamente");
      return "principal";
    } else {
      print("El usuario ya existe, vuelve a intentarlo");
      return "registro";
    }
  }

  static Future<String> login() async {
    String nick;
    String password;

    do {
      stdout.writeln("Introduce tu nick");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? "Error";

      if (nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningun campo puede estar vacío");
      }
      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while ( //IsEmpty es por si esta vacio el campo.
    nick.isEmpty ||
        password.isEmpty ||
        password.length <
            6); //Length es la longitus de la variable, los caracteres que hay.

    bool logeado = await Sesion.login(nick, password);
    if (logeado) {
      print("Bienvenido ${Sesion.usuario!.nombre}");
      return "home";
    } else {
      print("Tu nick o contraseña son incorrectos, adios");
      return "home";
    }
  }

  static String home() {
    String opcion;
    do {
      stdout.writeln("""Hola, elija una de estas opciones: 
 1. Buscar y comprar pokemon
 2. Quiz pokemon
 3. Compra aleatoria
 4. Mi equipo
 5. Salir""");

      opcion = stdin.readLineSync() ?? "Error";
      if (_opcionInvalida(opcion, 4)) {
        stdout.writeln("Opcion no valida");
      }
    } while (_opcionInvalida(opcion, 4));

    switch (opcion) {
      case "1":
        return "Buscar";
      case "2":
        print("Esta opcion aun no esta disponible");
        return "home";
      case "3":
        print("Esta opcion aun no esta disponible");
        return "home";
      case "4":
        print("Esta opcion aun no esta disponible");
        return "home";
      default:
        return "principal";
    }
  }

static bool _opcionInvalida(String opcion, int numero){

  return (int.tryParse(opcion) ?? 0) > numero || (int.tryParse(opcion) ?? 0) < 1;
  }
}
