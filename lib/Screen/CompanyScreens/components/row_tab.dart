import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';
class RowTab extends StatefulWidget {
  final bool hasError;
  final Function(int)? onPressed;
  final int index;
  final int activeIndex;
  final String title;
  const RowTab({Key? key,this.hasError:false,this.onPressed, required this.index, required this.title, required this.activeIndex}) : super(key: key);

  @override
  State<RowTab> createState() => _RowTabState();
}

class _RowTabState extends State<RowTab> {
  final TextStyle errorTextStyle =
  TextStyle(color: Colors.red, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        widget.onPressed!(widget.index);
      },
      child: Container(
        decoration: BoxDecoration(
            border: isActive ? Border(
              bottom:  BorderSide(width: 2.5, color: MyColors.accentColor),
            ): null
        ),
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
        child: Text(widget.title, style: TextStyle(color: widget.hasError ? Colors.redAccent : Colors.white,fontWeight: isActive? FontWeight.bold : FontWeight.normal)),
      ),
    );
  }


  get isActive => widget.activeIndex == widget.index;
}
