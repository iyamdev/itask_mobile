import 'package:flutter/material.dart';
import 'package:tugasku/widgets/spacer/form_spacer.dart';
import 'package:tugasku/widgets/text/label_widget.dart';

class TextFormWidget extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final FocusNode? node;
  final FocusNode? nextNode;
  final String? Function(String? value)? validator;
  final bool isRequired;
  final bool boldLabel;
  final bool smallLabel;
  final bool isArea;
  final bool enabled;
  final bool hideText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  const TextFormWidget({
    Key? key,
    this.label,
    this.hint,
    required this.controller,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.node,
    this.nextNode,
    this.validator,
    this.isRequired = false,
    this.boldLabel = false,
    this.smallLabel = false,
    this.isArea = false,
    this.enabled = true,
    this.hideText = false,
    this.suffixIcon,
    this.prefixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          LabelWidget(
            label: label!,
            isRequired: isRequired,
            smallLabel: smallLabel,
            bold: boldLabel,
          ),
          FormSpacer.label,
        ],
        if (!isArea)
          TextFormField(
            controller: controller,
            readOnly: !enabled,
            enabled: enabled,
            focusNode: node,
            keyboardType: keyboardType,
            validator: isRequired ? validator : null,
            obscureText: hideText,
            textInputAction:
                nextNode == null ? TextInputAction.done : textInputAction,
            decoration: InputDecoration(
              hintText: hint ?? (label != null ? 'Masukkan $label' : ''),
              filled: true,
              fillColor: enabled ? Colors.white : const Color(0xFFEBEBEB),
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
            ),
            onFieldSubmitted: (value) {
              FocusScope.of(context).requestFocus(nextNode ?? FocusNode());
            },
          )
        else
          TextFormField(
            minLines: 5,
            maxLines: 30,
            controller: controller,
            keyboardType: TextInputType.multiline,
            validator: isRequired ? validator : null,
            readOnly: !enabled,
            enabled: enabled,
            obscureText: hideText,
            focusNode: node,
            textInputAction: textInputAction,
            decoration: InputDecoration(
              hintText: hint ?? (label != null ? 'Masukkan $label' : ''),
              filled: true,
              fillColor: enabled ? Colors.white : const Color(0xFFEBEBEB),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 12,
              ),
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
            ),
            onFieldSubmitted: (value) {
              FocusScope.of(context).requestFocus(nextNode ?? FocusNode());
            },
          ),
        FormSpacer.normal,
      ],
    );
  }
}
