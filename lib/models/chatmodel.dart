class Chatmodel {
  final String message;
  final String id;
  Chatmodel({required this.message, required this.id});
  factory Chatmodel.fromJison(jsonData) {
    return Chatmodel(message: jsonData['message'], id: jsonData['id']);
  }
}
