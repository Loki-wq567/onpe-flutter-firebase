import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

/// Clase para gestionar servicios de Firebase
class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  // Instancias de Firebase
  late final FirebaseAuth _auth = FirebaseAuth.instance;
  late final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late final FirebaseStorage _storage = FirebaseStorage.instance;

  // Getters para acceder a las instancias
  FirebaseAuth get auth => _auth;
  FirebaseFirestore get firestore => _firestore;
  FirebaseStorage get storage => _storage;

  // Método para verificar si Firebase está inicializado
  bool get isInitialized {
    try {
      _firestore;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Obtener usuario actual
  User? get currentUser => _auth.currentUser;

  /// Verificar si hay usuario autenticado
  bool get isAuthenticated => currentUser != null;
}
