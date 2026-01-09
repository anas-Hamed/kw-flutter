import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';

class MyTextField extends StatefulWidget {
  final String? error, label,hint;
  final String? placeholder,initialValue;
  final IconData? icon;
  final TextEditingController? controller;
  final TextDirection? textDirection;
  final bool? password ;
  final bool? required ;
  final int? maxLines,minLines ;
  final double? distance;
  final TextInputType? type;
  final Function(String)? onChange;

  const MyTextField(
      {Key? key, this.error, this.controller, this.label, this.distance, this.hint, this.icon,this.textDirection,this.password,this.maxLines,this.minLines, this.type, this.placeholder, this.required, this.onChange, this.initialValue})
      : super(key: key);

  @override
  _MyTextFieldState createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          children: [
            Text("${widget.label}"),
           if(widget.required == true) Text('*',style: TextStyle(color: Colors.red),)
          ],
        ),
        SizedBox(height: 4),
        TextFormField(
          initialValue: widget.initialValue,
          onChanged: (value){
            if(widget.onChange != null){
              widget.onChange!(value);
            }
          },
          style: TextStyle(fontSize: 14),
          minLines: widget.minLines ?? 1 ,
          maxLines: widget.maxLines ??1,
          obscureText: widget.password ?? false,
          keyboardType: widget.type,
          textDirection: widget.textDirection,
          decoration: InputDecoration(
              hintText: '${widget.hint ?? widget.label ?? ''}' ,
              hintStyle: TextStyle(fontSize: 13),
              border: OutlineInputBorder(borderSide: widget.error != null ? BorderSide(color: Colors.red):BorderSide.none),
              contentPadding: EdgeInsets.all(8),
              fillColor: MyColors.bgGreyAccent,
              filled: true,
            errorText: widget.error,
            prefixIcon: widget.icon != null ? Icon(
              widget.icon,
              color: Colors.black,
            ) : null,

          ),
          controller: widget.controller,
        ),
        if(widget.placeholder != null)Text('${widget.placeholder}'),
        SizedBox(height: widget.distance ?? 16),
      ],
    );
  }
}
