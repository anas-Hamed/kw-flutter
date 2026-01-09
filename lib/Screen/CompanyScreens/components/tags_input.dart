import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';
import 'package:textfield_tags/textfield_tags.dart';
import 'package:easy_localization/easy_localization.dart' as L;
class TagsInput extends StatefulWidget {
  final Function(dynamic) onTag;
  final Function(dynamic)? onDelete;
  final List<String> tags;
  const TagsInput({Key? key, required this.onTag, required this.tags, this.onDelete}) : super(key: key);

  @override
  _TagsInputState createState() => _TagsInputState();
}

class _TagsInputState extends State<TagsInput> {

  TextfieldTagsController<String> _controller = TextfieldTagsController<String>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('tags'.tr()),
        SizedBox(height: 8),
        TextFieldTags<String>(
          textfieldTagsController: _controller,
          initialTags: widget.tags,
            textSeparators: [',',' '],
             inputFieldBuilder: (context, textFieldTagValues) {
              return Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: textFieldTagValues.tags.map((tag) {
                  return InputChip(
                    label: Text(tag),
                    onDeleted: () {
                      if(widget.onDelete != null){
                        widget.onDelete!(tag);
                      }
                    },
                  );
                }).toList(),
              );
             },
            validator: (String tag) {
              if (tag.length > 15) {
                return "hey that is too much";
              } else if (tag.isEmpty) {
                return "enter something";
              }

              return null;
            })
      ],
    );
  }
}
