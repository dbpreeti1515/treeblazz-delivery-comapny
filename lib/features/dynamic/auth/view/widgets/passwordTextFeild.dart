import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';

class PasswordTextFeild extends StatefulWidget {
  final TextEditingController controller;
  final String headingText;
  final String? hintText;
  final IconData? prefixIcon;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final Function(String)? onSubmit;
  final String? Function(String?)? validator;
  const PasswordTextFeild(
      {super.key,
      required this.controller,
      required this.headingText,
      this.hintText,
      this.validator,
      this.focusNode,
      this.onSubmit,
      this.onChanged,
      this.prefixIcon});

  @override
  State<PasswordTextFeild> createState() => _PasswordTextFeildState();
}

class _PasswordTextFeildState extends State<PasswordTextFeild> {
  bool _passVisibility = true;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    OutlineInputBorder lineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(width * 0.02),
      borderSide: BorderSide(
        width: width * 0.002,
        color: Colors.grey.withOpacity(0.4),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.03),
        // MyTextPoppines(
        //   text: widget.headingText,
        //   fontSize: width * 0.04,
        //   color: Colors.black.withOpacity(0.4),
        //   fontWeight: FontWeight.w600,
        // ),
        // SizedBox(height: height * 0.01),
        TextFormField(
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          controller: widget.controller,
          cursorColor: Colors.black,
          autofocus: false,
          obscureText: _passVisibility,
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.visiblePassword,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.025,
            ),
            //  floatingLabelBehavior: FloatingLabelBehavior.never,
            focusColor: Colors.black,
            labelText: widget.headingText,
            labelStyle: TextStyle(
              fontSize: width * 0.038,
              color: AppColor.black.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
            // hintStyle: TextStyle(
            //   fontSize: width * 0.038,
            //   fontWeight: FontWeight.w600,
            // ),
            fillColor: Colors.white,
            border: lineBorder,
            enabledBorder: lineBorder,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.02),
              borderSide: BorderSide(
                color: Colors.blue.shade100,
                width: width * 0.004,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.02),
              borderSide: BorderSide(
                color: Colors.red.shade500,
                width: width * 0.004,
              ),
            ),
            prefixIcon: Icon(
              widget.prefixIcon ?? Iconsax.password_check_copy,
              color: AppColor.black.withOpacity(0.6),
            ),
            suffixIcon: IconButton(
              icon: _passVisibility
                  ? Icon(
                      Iconsax.eye_copy,
                      color: AppColor.black.withOpacity(0.5),
                    )
                  : Icon(
                      Iconsax.eye_slash_copy,
                      color: AppColor.black.withOpacity(0.6),
                    ),
              onPressed: () {
                _passVisibility = !_passVisibility;
                setState(() {});
              },
            ),
          ),
          validator: widget.validator,
          focusNode: widget.focusNode,
          onFieldSubmitted: widget.onSubmit,
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
