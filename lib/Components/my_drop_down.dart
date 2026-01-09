import 'package:flutter/material.dart';

class MyDropDown extends StatefulWidget {
  final String? label,hint;
  final Color? color;
  final String? error;
  final List items;
  final bool? required ;
  final dynamic value;
  final Function(dynamic)? onChanged;
  const MyDropDown({Key? key, this.label, this.color, this.hint, required this.items, this.value, required this.onChanged, this.error, this.required}) : super(key: key);

  @override
  _MyDropDownState createState() => _MyDropDownState();
}

class _MyDropDownState extends State<MyDropDown> {
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("${widget.label}"),
            if(widget.required == true) Text('*',style: TextStyle(color: Colors.red),)
          ],
        ),
        SizedBox(height: 4,),
        Container(
          decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(4),
            border: widget.error != null ? Border.all(color: Colors.red) : null
          ),
          padding: EdgeInsets.all(4),

          width: double.infinity,
          child: DropdownButton(
              isExpanded: true,
              underline: Center(),
              style: TextStyle(),
              hint: Text('${widget.hint ?? ''}'),
              onChanged: widget.onChanged != null ?(value){
                widget.onChanged!(value);
              }:null,
              value: widget.value,

              items: widget.items.map((e) {
                return DropdownMenuItem(value: e.id,child: Text(e.name,style: TextStyle(color: Colors.black),));
              }).toList()),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4.0),
          child: Text('${widget.error ?? ''}',style: TextStyle(color: Colors.red,fontSize: 11),),
        ),
      ],
    ));
  }
}
