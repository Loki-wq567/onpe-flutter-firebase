import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_service.dart';

/// Ejemplo de uso de Firestore con el FirebaseService
class FirestoreExample {
  final firebaseService = FirebaseService();

  /// Agregar documento a una colección
  Future<void> addDocument(String collection, Map<String, dynamic> data) async {
    try {
      await firebaseService.firestore
          .collection(collection)
          .add({...data, 'createdAt': FieldValue.serverTimestamp()});
    } catch (e) {
      print('Error al agregar documento: $e');
    }
  }

  /// Obtener documentos de una colección
  Future<List<DocumentSnapshot>> getDocuments(String collection) async {
    try {
      final snapshot =
          await firebaseService.firestore.collection(collection).get();
      return snapshot.docs;
    } catch (e) {
      print('Error al obtener documentos: $e');
      return [];
    }
  }

  /// Escuchar cambios en tiempo real
  Stream<QuerySnapshot> listenToCollection(String collection) {
    return firebaseService.firestore.collection(collection).snapshots();
  }

  /// Actualizar documento
  Future<void> updateDocument(
      String collection, String docId, Map<String, dynamic> data) async {
    try {
      await firebaseService.firestore
          .collection(collection)
          .doc(docId)
          .update({...data, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      print('Error al actualizar documento: $e');
    }
  }

  /// Eliminar documento
  Future<void> deleteDocument(String collection, String docId) async {
    try {
      await firebaseService.firestore
          .collection(collection)
          .doc(docId)
          .delete();
    } catch (e) {
      print('Error al eliminar documento: $e');
    }
  }
}
