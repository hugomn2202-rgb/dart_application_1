import 'package:mysql1/mysql1.dart';

import '../entities/usuario.dart';
import 'utils.dart';


abstract class Sesion {
  static Usuario? usuario;
  static Future<bool> login(String nick, String password) async{
    MySqlConnection conn = await  DataBase.obtenerConexion();
    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?', [nick]);
    bool noExiste = respuesta.isEmpty;
    if(noExiste||respuesta.first[3] != password){
    //como el usuario no existe o la contraseña nocoincide, devolvemos false.
      await conn.close();
      return false;
    }
    //como el usuario existe y la contraseña coincide, creo el usuario de la sesion y devuelvo true.
    await conn.close();
    usuario = Usuario(
      respuesta.first[0],
      respuesta.first[1], 
      respuesta.first[2], 
      respuesta.first[3]);
    return true;
  }
} 
