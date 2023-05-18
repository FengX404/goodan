import 'package:flutter/material.dart';

class InputBottomWidget extends StatelessWidget {

  final ValueChanged onEditingCompleteText;
  final TextEditingController controller = TextEditingController();

  InputBottomWidget({super.key, required this.onEditingCompleteText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: <Widget>[
          Expanded(
              child: GestureDetector(
                child: Container(
                  color: Colors.transparent,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              )
          ),
          Container(
              color: const Color(0xFFF4F4F4),
              padding: EdgeInsets.only(left: 16,top: 8,bottom: 8,right: 16),
              child:  Container(
                decoration: const BoxDecoration(
                    color: Colors.white
                ),

                child: TextField(
                  controller: controller,
                  autofocus: true,
                  style: const TextStyle(
                      fontSize: 14
                  ),
                  //设置键盘按钮为发送
                  textInputAction: TextInputAction.send,
                  keyboardType: TextInputType.multiline,
                  onEditingComplete: (){
                    //点击发送调用
                    print('onEditingComplete');
                    onEditingCompleteText(controller.text);
                    Navigator.pop(context);

                  },
                  decoration: const InputDecoration(
                    hintText: '请输入评论的内容',
                    isDense: true,
                    contentPadding: EdgeInsets.only(left: 10,top: 5,bottom: 5,right: 10),
                    border: OutlineInputBorder(
                      gapPadding: 0,
                      borderSide: BorderSide(
                        width: 0,
                        style: BorderStyle.none,
                      ),
                    ),

                  ),

                  minLines: 1,
                  maxLines: 5,
                ),
              )
          )
        ],
      ),
    );
  }
}
