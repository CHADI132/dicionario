import 'dart:io';

void main() {
  // Lista para almacenar los libros (cada libro es un mapa)
  List<Map<String, dynamic>> libros = [];
  
  // Variable para controlar el bucle principal
  bool ejecutando = true;
  
  print('=== Sistema de Gestión de Biblioteca ===');
  
  // Bucle principal del programa
  while (ejecutando) {
    // Mostrar menú
    print('\nMenú Principal:');
    print('1. Agregar libro');
    print('2. Listar libros');
    print('3. Actualizar libro');
    print('4. Eliminar libro');
    print('5. Salir');
    print('Ingrese una opción: ');
    
    // Leer opción del usuario
    String? opcion = stdin.readLineSync();
    
    // Procesar opción con switch-case
    switch (opcion) {
      case '1': // Agregar libro
        agregarLibro(libros);
        break;
        
      case '2': // Listar libros
        listarLibros(libros);
        break;
        
      case '3': // Actualizar libro
        actualizarLibro(libros);
        break;
        
      case '4': // Eliminar libro
        eliminarLibro(libros);
        break;
        
      case '5': // Salir
        ejecutando = false;
        print('Saliendo del sistema... ¡Hasta pronto!');
        break;
        
      default:
        print('Opción no válida. Por favor, ingrese un número del 1 al 5.');
    }
  }
}

// Función para agregar un nuevo libro
void agregarLibro(List<Map<String, dynamic>> libros) {
  print('\n--- Agregar Libro ---');
  
  // Solicitar datos del libro
  String? titulo = solicitarDato('Título del libro: ', 'El título no puede estar vacío.');
  if (titulo == null) return;
  
  String? autor = solicitarDato('Autor: ', 'El autor no puede estar vacío.');
  if (autor == null) return;
  
  String? anioStr = solicitarDato('Año de publicación: ', 'El año no puede estar vacío.');
  if (anioStr == null) return;
  
  // Validar que el año sea un número
  int? anio = int.tryParse(anioStr);
  if (anio == null) {
    print('Error: El año debe ser un número válido.');
    return;
  }
  
  // Crear el mapa del libro y agregarlo a la lista
  Map<String, dynamic> libro = {
    'titulo': titulo,
    'autor': autor,
    'anio': anio,
  };
  
  libros.add(libro);
  print('Libro agregado exitosamente!');
}

// Función para listar todos los libros
void listarLibros(List<Map<String, dynamic>> libros) {
  print('\n--- Listado de Libros ---');
  
  if (libros.isEmpty) {
    print('No hay libros registrados.');
    return;
  }
  
  // Mostrar cada libro con su índice
  for (int i = 0; i < libros.length; i++) {
    print('Índice: $i');
    print('Título: ${libros[i]['titulo']}');
    print('Autor: ${libros[i]['autor']}');
    print('Año: ${libros[i]['anio']}');
    print('---------------------');
  }
}

// Función para actualizar un libro existente
void actualizarLibro(List<Map<String, dynamic>> libros) {
  print('\n--- Actualizar Libro ---');
  
  if (libros.isEmpty) {
    print('No hay libros registrados para actualizar.');
    return;
  }
  
  // Mostrar listado para que el usuario vea los índices
  listarLibrosSimplificado(libros);
  
  // Solicitar índice del libro a actualizar
  String? indiceStr = solicitarDato('Ingrese el índice del libro a actualizar: ', 'Debe ingresar un índice.');
  if (indiceStr == null) return;
  
  int? indice = int.tryParse(indiceStr);
  if (indice == null || indice < 0 || indice >= libros.length) {
    print('Error: Índice no válido. Debe ser un número entre 0 y ${libros.length - 1}.');
    return;
  }
  
  // Mostrar libro actual
  print('\nLibro seleccionado:');
  print('Título: ${libros[indice]['titulo']}');
  print('Autor: ${libros[indice]['autor']}');
  print('Año: ${libros[indice]['anio']}');
  
  // Solicitar nuevos datos
  print('\nIngrese los nuevos datos (deje en blanco para mantener el valor actual):');
  
  String? titulo = solicitarDatoOpcional('Nuevo título: ');
  String? autor = solicitarDatoOpcional('Nuevo autor: ');
  String? anioStr = solicitarDatoOpcional('Nuevo año: ');
  
  // Actualizar solo los campos que no estén en blanco
  if (titulo != null && titulo.isNotEmpty) {
    libros[indice]['titulo'] = titulo;
  }
  
  if (autor != null && autor.isNotEmpty) {
    libros[indice]['autor'] = autor;
  }
  
  if (anioStr != null && anioStr.isNotEmpty) {
    int? anio = int.tryParse(anioStr);
    if (anio == null) {
      print('Advertencia: El año no fue actualizado porque no es un número válido.');
    } else {
      libros[indice]['anio'] = anio;
    }
  }
  
  print('Libro actualizado exitosamente!');
}

// Función para eliminar un libro
void eliminarLibro(List<Map<String, dynamic>> libros) {
  print('\n--- Eliminar Libro ---');
  
  if (libros.isEmpty) {
    print('No hay libros registrados para eliminar.');
    return;
  }
  
  // Mostrar listado para que el usuario vea los índices
  listarLibrosSimplificado(libros);
  
  // Solicitar índice del libro a eliminar
  String? indiceStr = solicitarDato('Ingrese el índice del libro a eliminar: ', 'Debe ingresar un índice.');
  if (indiceStr == null) return;
  
  int? indice = int.tryParse(indiceStr);
  if (indice == null || indice < 0 || indice >= libros.length) {
    print('Error: Índice no válido. Debe ser un número entre 0 y ${libros.length - 1}.');
    return;
  }
  
  // Mostrar libro a eliminar
  print('\nLibro seleccionado para eliminar:');
  print('Título: ${libros[indice]['titulo']}');
  print('Autor: ${libros[indice]['autor']}');
  print('Año: ${libros[indice]['anio']}');
  
  // Confirmar eliminación
  String? confirmacion = solicitarDatoOpcional('¿Está seguro de eliminar este libro? (s/n): ');
  if (confirmacion?.toLowerCase() == 's') {
    libros.removeAt(indice);
    print('Libro eliminado exitosamente!');
  } else {
    print('Eliminación cancelada.');
  }
}

// Función auxiliar para solicitar datos con validación
String? solicitarDato(String mensaje, String mensajeError) {
  stdout.write(mensaje);
  String? dato = stdin.readLineSync()?.trim();
  
  if (dato == null || dato.isEmpty) {
    print(mensajeError);
    return null;
  }
  
  return dato;
}

// Función auxiliar para solicitar datos opcionales
String? solicitarDatoOpcional(String mensaje) {
  stdout.write(mensaje);
  return stdin.readLineSync()?.trim();
}

// Función auxiliar para mostrar un listado simplificado de libros
void listarLibrosSimplificado(List<Map<String, dynamic>> libros) {
  print('Libros disponibles:');
  for (int i = 0; i < libros.length; i++) {
    print('$i: ${libros[i]['titulo']} (${libros[i]['autor']}, ${libros[i]['anio']})');
  }
}