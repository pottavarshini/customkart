
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class ApiService {

static const String baseUrl = "http://10.0.2.2:5000";

// ===============================
// GET SELLER PRODUCTS
// ===============================
static Future<List<Map<String, dynamic>>> getSellerProducts() async {

try {

final response = await http.get(
Uri.parse("$baseUrl/products"),
);

if (response.statusCode == 200) {

List data = jsonDecode(response.body);

return data.map((e) => Map<String, dynamic>.from(e)).toList();
}

return [];

} catch (e) {

print("GET SELLER PRODUCTS ERROR: $e");
return [];
}
}

// ===============================
// GET ALL PRODUCTS
// ===============================
static Future<List<dynamic>> getAllProducts() async {

try {

final response = await http.get(
Uri.parse("$baseUrl/products"),
);

if (response.statusCode == 200) {
return jsonDecode(response.body);
}

return [];

} catch (e) {

print("GET PRODUCTS ERROR: $e");
return [];
}
}

// ===============================
// ADD PRODUCT WITH IMAGE
// ===============================
static Future<bool> addProductWithImage(
String name,
double price,
File imageFile,
String sellerId
) async {

try {

var request = http.MultipartRequest(
"POST",
Uri.parse("$baseUrl/add_product"),
);

request.fields["name"] = name;
request.fields["price"] = price.toString();

request.files.add(
await http.MultipartFile.fromPath(
"image",
imageFile.path,
),
);

var response = await request.send();

print("ADD PRODUCT STATUS: ${response.statusCode}");

return response.statusCode == 200;

} catch (e) {

print("ADD PRODUCT ERROR: $e");
return false;
}
}

// ===============================
// PLACE ORDER
// ===============================
static Future<bool> placeOrder(double price) async {

try {

final user = FirebaseAuth.instance.currentUser;

if (user == null) return false;

final response = await http.post(
Uri.parse("$baseUrl/place_order"),
headers: {"Content-Type": "application/json"},
body: jsonEncode({
"buyer_id": 1,
"total_amount": price
}),
);

print("PLACE ORDER STATUS: ${response.statusCode}");
print("RESPONSE: ${response.body}");

return response.statusCode == 200;

} catch (e) {

print("PLACE ORDER ERROR: $e");
return false;
}
}

// ===============================
// GET ALL ORDERS
// ===============================
static Future<List<dynamic>> getOrders() async {

try {

final response = await http.get(
Uri.parse("$baseUrl/orders"),
);

if (response.statusCode == 200) {
return jsonDecode(response.body);
}

return [];

} catch (e) {

print("GET ORDERS ERROR: $e");
return [];
}
}

}

