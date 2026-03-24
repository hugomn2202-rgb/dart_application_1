import 'utils/utils.dart';

void main() async {
  await DataBase.instalacion();
  String menu = Navegacion.inicio;
  while (true) {
    switch (menu) {
      case "principal":
        menu = Navegacion.principal();
        break;

      case "registro":
        menu = await Navegacion.registro();
        break;

      case "login":
        menu = await Navegacion.login();
        break;
      case "home":
      menu = Navegacion.home();
        break;
      case "buscar":
      print("Estamos trabajando en esta opción");
      menu = Navegacion.home();
      break;
    }
    if (menu == "salir") {
      print("Has elegido salir");
      break;
    }
  }
}
