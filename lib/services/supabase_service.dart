import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://ptpnkdaigzhtnuackhtt.supabase.co';
  static const String supabaseAnonKey =
      'sb_publishable_kHa7ozdNcVTluv4eMJ3Q9A_xRAu9Uyg';

  static Future<void> initialize() async {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
  }

  static SupabaseClient get client => Supabase.instance.client;

  static Future<List<Product>> fetchProducts() async {
    final response = await client
        .from('products')
        .select()
        .order('id', ascending: true);
    return (response as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<List<Product>> searchProducts(String query) async {
    final response = await client
        .from('products')
        .select()
        .ilike('name', '%$query%');
    return (response as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<List<Product>> fetchByCategory(String category) async {
    final response = await client
        .from('products')
        .select()
        .eq('category', category);
    return (response as List).map((e) => Product.fromJson(e)).toList();
  }
}
