import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
class SearchField extends StatefulWidget {
  final Function(dynamic)? onSearch;
  final String? hint;
  const SearchField({Key? key, this.onSearch, this.hint}) : super(key: key);

  @override
  _SearchFieldState createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        onChanged: (value){
          setState(() { });
        },
        onSubmitted:widget.onSearch != null ?  widget.onSearch! : (value){},
        textAlign: TextAlign.center,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          fillColor: MyColors.bgGreyAccent,
          filled: true,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: MyColors.accentColor),
            borderRadius: BorderRadius.circular(100),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MyColors.accentColor),
            borderRadius: BorderRadius.circular(100),
          ),
          hintText: widget.hint ?? '',
          hintStyle: TextStyle(fontSize: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(4.0),
            child: InkWell(
              onTap: (){},
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.search,color: MyColors.primaryColor),
              ),
            ),
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: InkWell(
                onTap: (){
                  setState(() {
                    _controller.text = '';
                  });
                },child: _controller.text != '' ? Icon(Icons.cancel):  SvgPicture.asset('assets/icons/filters.svg',height: 1)),
          )

        ),
      ),
    );
  }
}
