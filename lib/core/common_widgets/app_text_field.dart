import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimen.dart';
import '../constants/app_styles.dart';

class TextInputField extends StatefulWidget {
  String? hintText;
  TextEditingController? textEditingController;
  Icon? prefixIcon = null;
  Widget? suffixIcon = null;

  bool? isObsecureText = false;
  bool? isNumber = false;
  int? maxLines;
  int? minLines;
  Color? borderColor;
  Color? backgroundColor;
  bool? floatingBehaviour=false;
  bool? showHint=false;
  int? numberLimit = 0;
  TextCapitalization? textCapitalizated;


  TextInputField({super.key,
    this.hintText,
    required this.textEditingController,
    this.borderColor,
    this.floatingBehaviour,
    this.numberLimit,
    this.backgroundColor,
    this.showHint=false,
    this.textCapitalizated,
    this.suffixIcon,
    this.prefixIcon,this.isObsecureText,this.isNumber,this.maxLines=1,this.minLines});

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  @override
  Widget build(BuildContext context) {
    return TextField(

      maxLines: widget.maxLines,
      minLines: widget.minLines,
      style: AppStyles.body,



      controller: widget.textEditingController,

      obscureText: widget.isObsecureText ?? false,keyboardType: widget.isNumber==true ? TextInputType.phone : TextInputType.text,
      inputFormatters:widget.numberLimit==null ?[]: [
        LengthLimitingTextInputFormatter(widget.numberLimit),
      ],
      textCapitalization: widget.textCapitalizated ?? TextCapitalization.none ,

      decoration: InputDecoration(
          suffixIcon: widget.suffixIcon,

          fillColor: widget.backgroundColor ?? Colors.white,
          filled: true,
          floatingLabelBehavior:  FloatingLabelBehavior.never,

          hintText:  widget.hintText ?? null ,
          hintStyle: AppStyles.body,
          contentPadding: const EdgeInsets.all(AppDimen.textInputFieldPadding),
          // labelText: widget.hintText ?? null,
          alignLabelWithHint: true,

          labelStyle: AppStyles.body,
          enabledBorder:
          OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimen.textInputFieldCornerRadius),borderSide:  BorderSide(color:widget.borderColor ?? AppColors.buttonBorderColor)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),borderSide:  BorderSide(color: widget.borderColor ?? AppColors.buttonBorderColor)),
          prefixIcon: widget.prefixIcon),
    );
  }
}