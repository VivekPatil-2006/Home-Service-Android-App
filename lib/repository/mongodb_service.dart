import 'dart:convert';
import 'package:http/http.dart' as http;

class MongoDBService {
  static const String baseUrl = 'https://data.mongodb-api.com/app/data-opfxzlx/endpoint/data/v1/action';
  static const String projectId = '6806a82d07150b21ba74cf84';
  static const String clientId = 'mdb_sa_id_69f23022d61b6684161c39e6';
  static const String clientSecret = String.fromEnvironment(
    'MONGODB_CLIENT_SECRET',
    defaultValue: '',
  );

  static const String database = 'fixora_db';
  static const String dataSource = 'mongodb-atlas';

  static final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Access-Control-Request-Headers': '*',
    'api-key': clientSecret,
  };

  /// Insert a single document into a collection
  Future<Map<String, dynamic>> insertOne(
    String collection,
    Map<String, dynamic> document,
  ) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'document': document,
      });

      final response = await http.post(
        Uri.parse('$baseUrl/insertOne'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to insert document: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB insertOne error: $e');
    }
  }

  /// Insert multiple documents into a collection
  Future<Map<String, dynamic>> insertMany(
    String collection,
    List<Map<String, dynamic>> documents,
  ) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'documents': documents,
      });

      final response = await http.post(
        Uri.parse('$baseUrl/insertMany'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to insert documents: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB insertMany error: $e');
    }
  }

  /// Find documents by query filter
  Future<List<Map<String, dynamic>>> find(
    String collection, {
    Map<String, dynamic>? filter,
    int? limit,
  }) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'filter': filter ?? {},
        if (limit != null) 'limit': limit,
      });

      final response = await http.post(
        Uri.parse('$baseUrl/find'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        final documents = result['documents'] as List? ?? [];
        return List<Map<String, dynamic>>.from(documents);
      } else {
        throw Exception('Failed to find documents: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB find error: $e');
    }
  }

  /// Find one document by query filter
  Future<Map<String, dynamic>?> findOne(
    String collection, {
    Map<String, dynamic>? filter,
  }) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'filter': filter ?? {},
      });

      final response = await http.post(
        Uri.parse('$baseUrl/findOne'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        final document = result['document'];
        return document != null ? Map<String, dynamic>.from(document as Map) : null;
      } else {
        throw Exception('Failed to find document: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB findOne error: $e');
    }
  }

  /// Update a single document
  Future<Map<String, dynamic>> updateOne(
    String collection, {
    required Map<String, dynamic> filter,
    required Map<String, dynamic> update,
  }) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'filter': filter,
        'update': {'\$set': update},
      });

      final response = await http.post(
        Uri.parse('$baseUrl/updateOne'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to update document: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB updateOne error: $e');
    }
  }

  /// Delete a single document
  Future<Map<String, dynamic>> deleteOne(
    String collection, {
    required Map<String, dynamic> filter,
  }) async {
    try {
      final body = jsonEncode({
        'collection': collection,
        'database': database,
        'dataSource': dataSource,
        'filter': filter,
      });

      final response = await http.post(
        Uri.parse('$baseUrl/deleteOne'),
        headers: _headers,
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to delete document: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('MongoDB deleteOne error: $e');
    }
  }
}
