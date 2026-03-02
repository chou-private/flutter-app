import 'package:flutter/material.dart';
import 'package:intl/intl.dart';    // 日付フォーマット用パッケージ
import '../models/todo.dart';


import 'package:intl/date_symbol_data_local.dart';


class TodoCard extends StatelessWidget {
  final Todo todo;                // 表示する Todo データ
  final VoidCallback? onToggle;   // 完了トグル用コールバック（任意）
  const TodoCard({
    super.key,
    required this.todo,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: SizedBox(
        width: double.infinity, // コンポーネントの領域をスマホの横幅に合わせて横幅いっぱいに取る
        height: 150,
        child: Row(
          // ❗️ Rowクラスを使用してみましょう
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── 左端：チェックアイコン（タップでトグル）
            IconButton(
              iconSize: 32,
              icon: Icon(
                
                todo.isCompleted
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: Colors.white,
              ),
              color:Colors.white,
              onPressed: onToggle,
              // ❗️ IconButtonクラスを使用してみましょう
            ),
            const SizedBox(width: 8),
            // ── テキスト群
            Expanded( // ↓Expandedを利用し、利用できる水平領域をすべて埋めるようにする
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize:MainAxisSize.min,
                children:[
                  Text(todo.title,
                      style: TextStyle(
                      fontSize: 24.0, // Set the font size in logical pixels
                      color: Colors.white,

                      ),
                  ),
                 
                  Text(
                    todo.detail,
                    style: TextStyle(
                      color: Colors.white,
                    ),

                  ),
                
                  Text(
                    DateFormat('M月d日(E)', 'ja').format(todo.dueDate),
                    style: TextStyle(
                      color: Colors.white,
                    ),
                    ),
                ],
                // ❗️ Columnクラスを使用してみましょう
              ),
            ),
          ],
        ),
      ),
    );
  }
}