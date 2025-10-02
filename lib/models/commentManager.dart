class CommentManager {
  static final Map<String, List<String>> productComments = {};

  static void addComment(String productId, String comment) {
    if (productComments[productId] == null) {
      productComments[productId] = [];
    }
    productComments[productId]!.insert(0, comment);
  }

  static List<String> getComments(String productId) {
    return productComments[productId] ?? [];
  }
}
