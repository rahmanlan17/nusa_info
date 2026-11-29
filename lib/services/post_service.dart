import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class PostService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
    'User-Agent': 'NusaInfoApp/1.0',
  };

  /// Mengambil daftar pengumuman (GET /posts)
  Future<List<Post>> fetchPosts() async {
    // 1. Buat alamat
    final url = Uri.parse('$_baseUrl/posts');

    // 2. Kirim request
    final response = await http.get(url, headers: _headers);

    // 3. Cek status code
    if (response.statusCode == 200) {
      // 4. Ubah JSON menjadi objek
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => Post.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
        'Gagal memuat pengumuman (Status Code: ${response.statusCode})',
      );
    }
  }

  /// Mengambil daftar komentar berdasarkan ID pengumuman (GET /posts/{id}/comments)
  Future<List<Comment>> fetchComments(int postId) async {
    // 1. Buat alamat
    final url = Uri.parse('$_baseUrl/posts/$postId/comments');

    // 2. Kirim request
    final response = await http.get(url, headers: _headers);

    // 3. Cek status code
    if (response.statusCode == 200) {
      // 4. Ubah JSON menjadi objek
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => Comment.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
        'Gagal memuat komentar (Status Code: ${response.statusCode})',
      );
    }
  }

  /// Mengirim pengumuman baru ke server (POST /posts)
  Future<Post> createPost(Post post) async {
    // 1. Buat alamat
    final url = Uri.parse('$_baseUrl/posts');

    // 2. Kirim request dengan body JSON
    final response = await http.post(
      url,
      headers: _headers,
      body: jsonEncode(post.toJson()),
    );

    // 3. Cek status code
    if (response.statusCode == 201 || response.statusCode == 200) {
      // 4. Ubah JSON menjadi objek
      final Map<String, dynamic> jsonMap =
          jsonDecode(response.body) as Map<String, dynamic>;
      return Post.fromJson(jsonMap);
    } else {
      throw Exception(
        'Gagal mengirim pengumuman (Status Code: ${response.statusCode})',
      );
    }
  }
}
