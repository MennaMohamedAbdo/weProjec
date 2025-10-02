import 'package:flutter/material.dart';

import '../../localDatabase/GlowSafeAdminDB.dart';

class Comment extends StatefulWidget {
  final int productId;
  final String Text;

  const Comment({super.key, required this.productId,required this.Text});

  @override
  State<Comment> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<Comment> {


  final TextEditingController _text = TextEditingController();
  final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();
  List<Comment> comments = [];

  bool isLoading = true;
  String? errorMessage;
  @override
  void initState() {
    super.initState();
    initDB();
  }

  Future<void> initDB() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      await dbHelper.createTable();
      print("Database initialized successfully");
      await refreshComments();
    } catch (e) {
      print("Database initialization error: $e");
      setState(() {
        errorMessage = "خطأ في تهيئة قاعدة البيانات: $e";
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> refreshComments() async {
    try {
      List<Map<String, dynamic>> data = await dbHelper.showComment(id: widget.productId);

      List<Comment> commentList = data.map((e) {
        return Comment(
          Text: e['text'],
          productId: e['user_id'],
        );
      }).toList();

      setState(() {
        comments = commentList;

        errorMessage = null;
      });
      print("Products refreshed: ${comments.length} users found");
    } catch (e) {
      print("Error refreshing Product: $e");
      setState(() {
        errorMessage = "خطأ في تحديث قائمة المنتجات";
      });
    }
  }


  void _addComment() {
    if (_text.text.isNotEmpty) {
      setState(() {
        dbHelper.insertComment(comment: _text.text, UserId: widget.productId);

        _text.clear();
        refreshComments();
      });
    }
  }



  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "التعليقات",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6D4C41),
              fontFamily: "arabicFont",
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _text,
                  decoration: InputDecoration(
                    hintText: "اكتب تعليقك هنا...",
                    filled: true,
                    fillColor: const Color(0xFFF9E4DC),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD29CA3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  elevation: 3,
                ),
                onPressed: _addComment,
                child: const Text(
                  "إرسال",
                  style: TextStyle(
                    fontFamily: "arabicFont",
                    color: Color(0xFF3E2723),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 400,
            child: Scrollbar(
              child: ListView.separated(
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  Comment comment=comments[index];
                  return Card(
                    elevation: 2,
                    shadowColor: Colors.brown.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: const Color(0xFFF9E4DC),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        comment.Text,
                        style: const TextStyle(
                          fontFamily: "arabicFont",
                          color: Color(0xFF3E2723),
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }
}
