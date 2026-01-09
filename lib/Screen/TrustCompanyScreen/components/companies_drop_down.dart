import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';

class CompanyDropDown extends StatefulWidget {
  final String? label,hint;
  final Color? color;
  final String? error;
  final List<Company> items;
  final dynamic value;
  final Function(dynamic)? onChanged;
  const CompanyDropDown({Key? key, this.label, this.color, this.hint, required this.items, this.value, required this.onChanged, this.error}) : super(key: key);

  @override
  _CompanyDropDownState createState() => _CompanyDropDownState();
}

class _CompanyDropDownState extends State<CompanyDropDown> {
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${widget.label ?? ''}'),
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
                return DropdownMenuItem(value: e.id,child: Text(e.arName,style: TextStyle(color: Colors.black),));
              }).toList()),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 8.0),
          child: Text('${widget.error ?? ''}',style: TextStyle(color: Colors.red,fontSize: 11),),
        ),
      ],
    ));
  }
}
